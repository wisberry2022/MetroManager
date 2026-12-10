extends RefCounted
## DEV-026 소비 경계. 값을 계산/보정하지 않고 영역별로 확인한다.

const REVISION := "DEV026-S01-EX-v0.1"
const Profile = preload("res://scripts/simulation/proposal_demand_profile.gd")
const StationNames = preload("res://scripts/data/station_display_name_loader.gd")
const FUNDS := ["cash", "restricted", "free_cash", "reserved", "available_cash", "unpaid"]
const DAILY := ["operating_cost", "payment", "debt_payment", "cash_payment"]


static func dictionary(value: Variant) -> Dictionary:
	return value if value is Dictionary else {}


static func integers(value: Dictionary, keys: Array, minimum: int = 0) -> bool:
	for key: String in keys:
		if not value.get(key) is int or value[key] < minimum:
			return false
	return true


static func strings(value: Variant) -> bool:
	if not value is Array:
		return false
	for item: Variant in value:
		if not item is String:
			return false
	return true


static func root_valid(state: Variant) -> bool:
	return (
		state is Dictionary
		and text_equal(state.get("ui_contract_revision"), REVISION)
		and text_equal(state.get("data_version"), "1.3")
		and state.get("run_scope") is String
		and not state.run_scope.is_empty()
		and integers(state, ["view_revision"])
	)


static func inspect(state: Variant, scope: String, floor_revision: int) -> Dictionary:
	var value := dictionary(state)
	var discard: bool = (
		(value.get("run_scope") is String and value.run_scope != scope)
		or (integers(value, ["view_revision"]) and value.view_revision < floor_revision)
	)
	var valid: bool = root_valid(state) and value.run_scope == scope and not scope.is_empty()
	var regions := {}
	var names := [
		"clock",
		"plan",
		"map",
		"funds",
		"daily",
		"prediction",
		"previous",
		"report",
		"command",
		"tender_ui",
		"construction_ui",
		"operations_ui",
		"finance_ui",
		"next_business_ui",
		"proposal_ui"
	]
	for name: String in names:
		regions[name] = false
	if valid:
		var clock := dictionary(value.get("clock"))
		var plan := dictionary(value.get("plan"))
		var current := dictionary(value.get("current"))
		var prediction := dictionary(value.get("prediction"))
		regions.clock = clock_valid(clock)
		regions.plan = _plan_valid(plan)
		regions.map = _map_valid(value)
		regions.funds = _current_valid(current, clock) and enabled(value.get("coherent"))
		regions.funds = regions.funds and integers(dictionary(current.get("funds")), FUNDS)
		regions.daily = _daily_valid(value, current, clock)
		regions.prediction = _prediction_valid(prediction, plan)
		regions.previous = _prediction_result(dictionary(prediction.get("previous")))
		regions.report = (
			regions.clock
			and report_valid(dictionary(value.get("report")), scope, clock.get("day_id", 0) - 1)
		)
		regions.command = _command_valid(value.get("command_result"))
		regions.proposal_ui = proposal_region(value, scope).available
		for key: String in ["tender_ui", "construction_ui"]:
			regions[key] = value.get(key) is Dictionary and not value[key].is_empty()
		for key: String in ["operations_ui", "finance_ui", "next_business_ui"]:
			regions[key] = not envelope(value, key).is_empty()
	return {
		"discard_observation": discard,
		"global_current_valid": valid,
		"regions": regions,
		"diagnostic": "STALE_OR_FOREIGN" if discard else ("READY" if valid else "ROOT_UNCONFIRMED")
	}


static func station_names_region(state: Dictionary, accepted: Dictionary) -> Dictionary:
	if not state.has("station_names_ui"):
		return StationNames.empty_names("UNAVAILABLE", "STATION_NAMES_MISSING")
	var packet := dictionary(state.station_names_ui)
	var failed := StationNames.empty_names("FAILED", "STATION_NAMES_INVALID")
	if (
		not root_valid(state)
		or not text_equal(packet.get("run_scope"), state.run_scope)
		or not integers(packet, ["view_revision"])
		or packet.view_revision != state.view_revision
		or not packet.get("by_id") is Dictionary
		or not packet.get("status") is String
		or not packet.get("reason_code") is String
	):
		return failed
	var status: String = packet.status
	if status == "UNAVAILABLE" and packet.by_id.is_empty() and not packet.reason_code.is_empty():
		return StationNames.empty_names("UNAVAILABLE", packet.reason_code)
	if (
		status != "READY"
		or not packet.reason_code.is_empty()
		or not StationNames.has_identity(packet)
		or not state.get("stations") is Array
		or not StationNames.valid_mapping(packet.by_id, state.stations)
	):
		return failed
	var identity := JSON.stringify([packet.schema_version, packet.content_version, packet.locale])
	if accepted.has(identity) and accepted[identity] != packet.by_id:
		return failed
	return {"status": "READY", "reason_code": "", "by_id": packet.by_id, "identity": identity}


static func station_title(id: String, names: Dictionary) -> String:
	return "%s · %s" % [names[id], id] if names.has(id) else id


static func clock_valid(value: Dictionary) -> bool:
	return (
		integers(value, ["simulation_minute", "day_id", "remainder"])
		and value.day_id == value.simulation_minute / 1440 + 1
		and value.get("paused") is bool
		and value.get("speed") is int
		and value.speed in [1, 2, 4]
	)


static func _plan_valid(plan: Dictionary) -> bool:
	var validation := dictionary(plan.get("validation"))
	return (
		strings(plan.get("station_ids"))
		and integers(plan, ["plan_revision"])
		and plan.get("locked") is bool
		and validation.get("valid") is bool
		and strings(validation.get("reason_codes"))
	)


static func _map_valid(state: Dictionary) -> bool:
	var stations: Variant = state.get("stations")
	var parents: Variant = state.get("administration")
	var edges: Variant = state.get("edges")
	if not stations is Array or not parents is Dictionary or not edges is Array:
		return false
	var ids := {}
	for row: Variant in stations:
		if not row is Dictionary or not row.get("id") is String:
			return false
		if row.id.is_empty() or ids.has(row.id) or not row.get("neighborhood_id") is String:
			return false
		for axis: String in ["x_km", "y_km"]:
			if not (row.get(axis) is int or row.get(axis) is float):
				return false
			if not is_finite(float(row[axis])):
				return false
		ids[row.id] = true
		if not parents.has(row.neighborhood_id):
			return false
	for key: Variant in parents:
		if not key is String or key.is_empty():
			return false
		var cursor: String = key
		var visited := {}
		while not cursor.is_empty():
			if visited.has(cursor) or not parents.get(cursor) is Dictionary:
				return false
			visited[cursor] = true
			var parent: Variant = parents[cursor].get("parent_id")
			if not parent is String:
				return false
			cursor = parent
	for edge: Variant in edges:
		if not edge is Array or edge.size() != 2:
			return false
		if not edge[0] is String or not edge[1] is String:
			return false
		if not ids.has(edge[0]) or not ids.has(edge[1]):
			return false
	var stops: Variant = dictionary(state.get("plan")).get("station_ids", [])
	if strings(stops):
		for id: String in stops:
			if not ids.has(id):
				return false
	return true


static func _current_valid(value: Dictionary, clock: Dictionary) -> bool:
	return (
		clock_valid(clock)
		and integers(value, ["day_id", "simulation_minute", "snapshot_revision"])
		and text_equal(value.get("data_version"), "1.3")
		and text_equal(value.get("observation_phase"), "T_COMPLETE")
		and value.day_id == clock.day_id
		and value.simulation_minute == clock.simulation_minute
	)


static func _daily_valid(state: Dictionary, current: Dictionary, clock: Dictionary) -> bool:
	var daily := dictionary(state.get("daily_activity"))
	if not _current_valid(current, clock) or not enabled(state.get("coherent")):
		return false
	if not integers(daily, DAILY + ["day_id", "simulation_minute", "snapshot_revision"]):
		return false
	for key: String in ["day_id", "simulation_minute", "snapshot_revision"]:
		if daily[key] != current[key]:
			return false
	return true


static func _prediction_valid(prediction: Dictionary, plan: Dictionary) -> bool:
	if not integers(prediction, ["plan_revision", "prediction_input_revision", "input_minute"]):
		return false
	var status: Variant = prediction.get("prediction_status")
	if not status is String or status not in ["NOT_CALCULATED", "CALCULATING", "READY", "FAILED"]:
		return false
	if not prediction.get("available") is bool or not prediction.get("reason") is String:
		return false
	if prediction.available != (status == "READY"):
		return false
	if status != "READY":
		return true
	var current := dictionary(prediction.get("current"))
	return (
		_plan_valid(plan)
		and prediction.plan_revision == plan.plan_revision
		and _prediction_result(current)
		and current.input_revision == prediction.prediction_input_revision
	)


static func _prediction_result(result: Dictionary) -> bool:
	var value := dictionary(result.get("value"))
	return (
		integers(result, ["input_revision", "generated_minute"])
		and integers(value, ["period_start", "period_end", "distance_km", "end_to_end_minutes"])
		and value.period_end > value.period_start
		and integers(
			dictionary(value.get("totals")),
			["requested", "boarded", "completed", "predicted_fare", "operating_cost"]
		)
	)


static func report_valid(report: Dictionary, scope: String, day: int) -> bool:
	if day < 0 or not integers(report, ["day_id"]) or report.day_id != day:
		return false
	var status: Variant = report.get("status")
	if not status is String or status not in ["UNAVAILABLE", "FAILED", "READY"]:
		return false
	if not report.get("available") is bool or report.available != (status == "READY"):
		return false
	if not report.get("display_key") is String or not report.get("value") is Dictionary:
		return false
	if status != "READY":
		return report.value.is_empty()
	var value: Dictionary = report.value
	return (
		day > 0
		and report.display_key == "%s/day-%d" % [scope, day]
		and integers(value, ["day_id", "operating_cost", "payment", "fare"])
		and value.day_id == day
		and integers(dictionary(value.get("closing_funds")), ["cash"])
	)


static func _command_valid(result: Variant) -> bool:
	if not result is Dictionary:
		return false
	if result.is_empty():
		return true
	return (
		result.get("command_id") is String
		and result.get("action") is String
		and result.get("reason", "") is String
		and result.get("accepted") is bool
		and integers(result, ["effective_at", "result_revision", "plan_revision"])
	)


## 자식 봉투는 자신의 관측과 유효 시계로 검사한다. current 자금의 누락에 종속시키지 않는다.
static func envelope(state: Dictionary, key: String) -> Dictionary:
	if not root_valid(state):
		return {}
	var value := dictionary(state.get(key))
	var observation := dictionary(value.get("observation"))
	var clock := dictionary(state.get("clock"))
	if not clock_valid(clock) or not _current_valid(observation, clock):
		return {}
	if not text_equal(value.get("ui_contract_revision"), "DEV023-UI-1"):
		return {}
	if not value.get("view_revision") is int or value.view_revision != state.view_revision:
		return {}
	if (
		not value.get("available") is bool
		or not value.get("status") is String
		or value.get("status") not in ["READY", "FAILED", "UNAVAILABLE"]
	):
		return {}
	return value


static func finance_report(
	state: Dictionary, scope: String, expected_day: int, first_operations: bool = false
) -> Dictionary:
	var outer := envelope(state, "finance_ui")
	var key := "first_operations_report" if first_operations else "report"
	var report := dictionary(outer.get(key))
	var days := dictionary(outer.get("report_day_range"))
	if not integers(days, ["first", "last"]) or days.first != 1:
		return {}
	if days.last != dictionary(state.get("clock")).get("day_id", 0) - 1:
		return {}
	if expected_day < 0 or expected_day > days.last:
		return {}
	if (
		not outer.get("report_selection") is String
		or outer.report_selection not in ["LATEST_CLOSED", "FIXED_DAY"]
	):
		return {}
	if (
		not first_operations
		and outer.report_selection == "LATEST_CLOSED"
		and expected_day != days.last
	):
		return {}
	if enabled(report.get("available")):
		var value := dictionary(report.get("value"))
		if not integers(
			value,
			[
				"operating_cost",
				"payment",
				"debt_payment",
				"fare",
				"government",
				"construction_cost",
				"construction_payment"
			]
		):
			return {}
		if not integers(dictionary(value.get("closing_funds")), FUNDS):
			return {}
		var operations: Variant = value.get("operations", {})
		if not operations is Dictionary:
			return {}
		if not operations.is_empty() and not operations.get("satisfaction_available") is bool:
			return {}
	return report if report_valid(report, scope, expected_day) else {}


## 운영의 첫 실적과 불변 보고 원값은 공고 봉투와 독립적으로 대조한다.
static func first_operations_report(state: Dictionary) -> Dictionary:
	var outer := envelope(state, "operations_ui")
	if outer.get("status") != "READY" or not enabled(outer.get("available")):
		return {}
	var snapshot := dictionary(outer.get("snapshot"))
	var first := dictionary(snapshot.get("first_valid_report"))
	if not integers(first, ["day_id", "service_minutes", "completed", "fare"]):
		return {}
	if first.day_id < 1 or first.service_minutes < 1 or first.completed < 1:
		return {}
	if first.fare % 100 != 0 or first.fare / 100 != first.completed:
		return {}
	if not enabled(snapshot.get("service_ready")):
		return {}
	for key: String in ["simulation_minute", "day_id", "snapshot_revision"]:
		if not is_same(snapshot.get(key), outer.observation[key]):
			return {}
	var report := finance_report(state, state.run_scope, first.day_id, true)
	return report if matches_first_report(report, first) else {}


static func matches_first_report(report: Dictionary, first: Dictionary) -> bool:
	if report.get("status") != "READY" or not enabled(report.get("available")):
		return false
	var value := dictionary(report.get("value"))
	var operations := dictionary(value.get("operations"))
	return (
		is_same(report.get("day_id"), first.get("day_id"))
		and is_same(value.get("day_id"), first.get("day_id"))
		and is_same(operations.get("completed"), first.get("completed"))
		and is_same(operations.get("service_minutes"), first.get("service_minutes"))
		and is_same(value.get("fare"), first.get("fare"))
	)


static func action_allowed(state: Dictionary, regions: Dictionary, action: String) -> bool:
	var actions := dictionary(state.get("allowed_actions"))
	var plan := dictionary(state.get("plan"))
	var edit := dictionary(plan.get("allowed_actions"))
	match action:
		"pause", "resume":
			return regions.get("clock", false) and enabled(actions.get(action))
		"speed":
			return regions.get("clock", false) and _speeds_valid(actions.get("speed"))
		"select", "remove", "reorder":
			return (
				regions.get("plan", false)
				and regions.get("map", false)
				and enabled(edit.get("edit"))
			)
		"undo":
			return regions.get("plan", false) and enabled(edit.get("undo"))
		"predict":
			return (
				regions.get("plan", false)
				and regions.get("prediction", false)
				and enabled(actions.get("predict"))
			)
	return false


static func focus_valid(target: Variant) -> bool:
	return (
		is_instance_valid(target)
		and target is Control
		and target.is_visible_in_tree()
		and target.focus_mode != Control.FOCUS_NONE
		and (not target is ItemList or target.item_count > 0)
		and (not target is BaseButton or not target.disabled)
	)


static func text_equal(value: Variant, expected: String) -> bool:
	return value is String and value == expected


static func enabled(value: Variant) -> bool:
	return value is bool and value


static func _speeds_valid(value: Variant) -> bool:
	if not value is Array:
		return false
	for item: Variant in value:
		if not item is int or item not in [1, 2, 4]:
			return false
	return true


static func focus_fallback(panel: Node, candidates: Array) -> Control:
	for target: Variant in candidates:
		if focus_valid(target) and (panel == target or panel.is_ancestor_of(target)):
			return target
	return null


## P3-A 선택적 지역. 이전 봉투는 실제 소비자가 보관하며 같은판 상충을 거부한다.
static func proposal_region(state: Variant, scope: String, previous: Dictionary = {}) -> Dictionary:
	var invalid := {"available": false, "reason": "PROPOSAL_UNCONFIRMED"}
	if not root_valid(state) or not text_equal(state.get("run_scope"), scope):
		return invalid
	var packet := dictionary(state.get("proposal_ui"))
	if (
		not text_equal(packet.get("ui_contract_revision"), "DEV027-W04B-UI-1")
		or not text_equal(packet.get("run_scope"), scope)
		or not integers(packet, ["view_revision"])
		or packet.view_revision != state.view_revision
		or not text_equal(packet.get("status"), "READY")
		or not enabled(packet.get("available"))
		or not strings(packet.get("reason_codes"))
		or not packet.reason_codes.is_empty()
		or not packet.get("requests") is Array
	):
		return invalid
	var observed := dictionary(packet.get("observation"))
	var current := dictionary(state.get("current"))
	if not _current_valid(current, dictionary(state.get("clock"))):
		return invalid
	for key: String in [
		"data_version", "simulation_minute", "day_id", "snapshot_revision", "observation_phase"
	]:
		if (
			typeof(observed.get(key)) != typeof(current.get(key))
			or observed.get(key) != current.get(key)
		):
			return invalid
	if not previous.is_empty() and text_equal(previous.get("run_scope"), scope):
		if (
			not integers(previous, ["view_revision"])
			or packet.view_revision < previous.view_revision
		):
			return {"available": false, "reason": "STALE_PROPOSAL_OBSERVATION"}
		if packet.view_revision == previous.view_revision and packet != previous:
			return {"available": false, "reason": "CONFLICTING_PROPOSAL_OBSERVATION"}
	var model := dictionary(packet.get("snapshot"))
	if (
		not enabled(model.get("available"))
		or not text_equal(model.get("data_version"), "1.4")
		or not text_equal(model.get("run_scope"), scope)
		or not integers(model, ["snapshot_revision", "simulation_minute"])
		or model.simulation_minute != current.simulation_minute
		or not model.get("proposals") is Array
		or not model.get("commands") is Array
	):
		return invalid
	var facts := dictionary(model.get("fact_supply"))
	if not _fact_supply_valid(facts, scope, model.simulation_minute):
		return invalid
	var seen := {}
	for row: Variant in model.proposals:
		if not _proposal_row_valid(row) or not _proposal_fact_links(row, facts):
			return invalid
		var id: String = row.identity.slot_id
		if (
			row.identity.proposal_id != scope + ":proposal:" + id
			or row.identity.business_identity_id != scope + ":business:" + id
		):
			return invalid
		if seen.has(id):
			return invalid
		seen[id] = true
	if seen.size() != 2 or not seen.has("P-A") or not seen.has("P-B"):
		return invalid
	for record: Variant in packet.requests:
		if (
			not record is Dictionary
			or not record.get("command") is Dictionary
			or not record.get("result") is Dictionary
		):
			return invalid
		if (
			not integers(record, ["requested_at"])
			or not text_equal(record.command.get("run_scope"), scope)
		):
			return invalid
	return {"available": true, "reason": ""}


static func _fact_supply_valid(supply: Dictionary, scope: String, minute: int) -> bool:
	if (
		not enabled(supply.get("available"))
		or not text_equal(supply.get("status"), "READY")
		or not supply.get("scheduled") is Array
		or not supply.get("facts") is Array
	):
		return false
	var seen := {}
	for fact: Variant in supply.scheduled + supply.facts:
		if not _fact_valid(fact, scope, minute):
			return false
		if seen.has(fact.fact_id) or (fact.occurred_at == null) != (fact in supply.scheduled):
			return false
		seen[fact.fact_id] = true
	return true


static func _fact_valid(fact: Variant, scope: String, minute: int) -> bool:
	if not fact is Dictionary or not integers(fact, ["failed_at", "scheduled_at"]):
		return false
	if (
		not text_equal(fact.get("kind"), "E01")
		or fact.get("slot_id") not in ["P-A", "P-B"]
		or not text_equal(fact.get("business_identity_id"), scope + ":business:" + fact.slot_id)
		or not fact.get("decision_id") is String
		or not fact.decision_id.begins_with(scope + ":review:")
		or not text_equal(fact.get("fact_id"), fact.decision_id + ":E01")
		or not strings(fact.get("basis_station_ids"))
		or not integers(fact, ["basis_plan_revision"])
		or not Profile.valid_targets(fact.get("origin_districts"))
		or not strings(fact.get("target_od_ids"))
		or fact.scheduled_at != fact.failed_at + 1440
		or fact.failed_at > minute
		or not fact.get("used") is bool
		or not fact.get("consumed_by") is String
	):
		return false
	var districts: Array[String] = []
	districts.assign(fact.origin_districts)
	if fact.target_od_ids != Profile.od_ids(districts):
		return false
	if fact.scheduled_at > minute:
		if fact.get("occurred_at") != null or fact.get("effect_at") != null or fact.used:
			return false
	elif not (
		is_same(fact.get("occurred_at"), fact.scheduled_at)
		and is_same(fact.get("effect_at"), fact.scheduled_at)
	):
		return false
	if fact.used:
		return (
			fact.get("consumed_at") is int
			and fact.consumed_at > fact.scheduled_at
			and fact.consumed_at <= minute
			and not fact.consumed_by.is_empty()
		)
	return fact.get("consumed_at") == null and fact.consumed_by.is_empty()


static func _proposal_fact_links(row: Dictionary, supply: Dictionary) -> bool:
	var profile: Variant = row.draft.get("demand_profile")
	if not profile is Dictionary or not Profile.valid(profile):
		return false
	var retry: Dictionary = row.government_retry_state
	var active: bool = profile.is_empty()
	var related: bool = retry.fact_id.is_empty()
	for fact: Dictionary in supply.scheduled + supply.facts:
		if not profile.is_empty() and fact.fact_id == profile.fact_id:
			active = (
				profile.business_identity_id == row.identity.business_identity_id
				and fact.effect_at == profile.effective_at
				and fact.origin_districts == profile.origin_districts
			)
		if fact.fact_id == retry.fact_id:
			related = (
				retry.applicable
				and fact.decision_id == retry.failure_decision_id
				and (not retry.allowed or (fact.occurred_at != null and not fact.used))
			)
	return active and related


static func _proposal_row_valid(row: Variant) -> bool:
	if not row is Dictionary:
		return false
	for key: String in [
		"identity", "binding", "draft", "review", "business_contract", "action_states"
	]:
		if not row.get(key) is Dictionary:
			return false
	for key: String in ["slot_id", "proposal_id", "business_identity_id"]:
		if not row.identity.get(key) is String or row.identity[key].is_empty():
			return false
	var plan := dictionary(row.draft.get("plan"))
	if (
		not _plan_valid(plan)
		or not _prediction_valid(dictionary(row.draft.get("prediction")), plan)
	):
		return false
	if (
		not integers(row.binding, ["plan_revision", "prediction_input_revision"])
		or not text_equal(row.binding.get("proposal_id"), row.identity.proposal_id)
		or row.binding.plan_revision != plan.plan_revision
		or row.binding.prediction_input_revision != row.draft.prediction.prediction_input_revision
		or not row.get("decisions") is Array
	):
		return false
	if not row.review.is_empty() and not _proposal_review(row.review, false):
		return false
	for decision: Variant in row.decisions:
		if not _proposal_review(decision, true):
			return false
	var business: Dictionary = row.business_contract
	if (
		not business.is_empty()
		and (
			not text_equal(business.get("status"), "EFFECTIVE")
			or not text_equal(business.get("source_kind"), "COMPANY_PROPOSAL")
			or not text_equal(business.get("source_id"), row.identity.proposal_id)
			or not text_equal(business.get("project_id"), row.identity.business_identity_id)
			or not business.get("permitted_plan") is Dictionary
			or not business.get("government_payment") is Dictionary
		)
	):
		return false
	for key: String in ["edit_state", "predict_state"]:
		if not _proposal_action(row.get(key)):
			return false
	var retry := dictionary(row.get("government_retry_state"))
	if (
		not _proposal_action(retry)
		or not retry.get("applicable") is bool
		or not retry.get("failure_decision_id") is String
		or not retry.get("fact_id") is String
		or (retry.allowed and (not retry.applicable or retry.fact_id.is_empty()))
	):
		return false
	for key: String in [
		"submit_city_review",
		"submit_government_review",
		"submit_persuasion",
		"sign_proposal_contract"
	]:
		if not _proposal_action(row.action_states.get(key)):
			return false
	return true


static func _proposal_action(value: Variant) -> bool:
	return (
		value is Dictionary
		and value.get("allowed") is bool
		and strings(value.get("reason_codes"))
		and value.allowed == value.reason_codes.is_empty()
	)


static func _proposal_review(value: Variant, completed: bool) -> bool:
	if not value is Dictionary:
		return false
	if not integers(value, ["requested_at", "registered_at", "admitted_at", "completes_at"]):
		return false
	if (
		value.get("kind") not in ["CITY", "GOVERNMENT", "PERSUASION"]
		or not value.get("review_id") is String
	):
		return false
	var submission := dictionary(value.get("submission"))
	var plan := dictionary(submission.get("plan"))
	if (
		not _plan_valid(plan)
		or not _prediction_valid(dictionary(submission.get("prediction")), plan)
	):
		return false
	if value.requested_at > value.registered_at or value.registered_at > value.admitted_at:
		return false
	if value.completes_at != value.admitted_at + (60 if value.kind == "GOVERNMENT" else 30):
		return false
	return (
		not completed
		or (
			integers(value, ["completed_at", "authorized_government"])
			and value.completed_at == value.completes_at
			and value.get("decision_id") is String
			and value.get("outcome") in ["APPROVED", "HELD", "REJECTED"]
		)
	)
