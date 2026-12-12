extends VBoxContainer
## P07 현재 재무/고정 보고를 분리하며 조회는 확인 사본만 전달한다.

signal report_requested(day: int)
signal query_requested(confirmed: Dictionary)
signal refresh_requested
signal exit_requested
signal focus_region_requested(region: Control)

const Format = preload("res://scripts/ui/operations_view.gd")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
const Assets = preload("res://scripts/model/company_asset_ledger.gd")
const FUND_NAMES = {
	"cash": "총현금",
	"restricted": "제한현금",
	"free_cash": "자유현금",
	"reserved": "예약금",
	"available_cash": "신규약정 가용금",
	"unpaid": "미지급 운영비"
}
const FLOW_NAMES = {
	"operating_cost": "운영비 발생",
	"payment": "운영비 즉시 지급",
	"debt_payment": "미지급 운영비 후정산",
	"fare": "도착 운임",
	"government": "정부금",
	"construction_cost": "공사비 발생",
	"construction_payment": "공사 기성 지급"
}

var controls: Dictionary = {}
var labels: Dictionary = {}
var shown: Dictionary = {}
var first_operations_only := false
var displayed_report: Dictionary = {}
var _days: OptionButton
var _range_last: int = -1
var _confirmed: Dictionary = {}
var _first_day: int = -1
var _binding: RefCounted
var _scope: String = ""
var _floor_revision: int = -1
var _report_key: String = ""
var _detail: Button
var _metrics: GridContainer
var _selection: BoxContainer
var _metric_rows: Array[BoxContainer]
var _current_detail: Button
var _current_rows: VBoxContainer
var _actions: PanelContainer
var _day_menu_current: bool = false


func bind_session(value: RefCounted) -> void:
	if _binding == null:
		_binding = value
		_scope = value.observation_scope()


func _ready() -> void:
	var summary := PanelContainer.new()
	summary.theme_type_variation = &"ClosingSummary"
	add_child(summary)
	var summary_rows := VBoxContainer.new()
	summary.add_child(summary_rows)
	Format.add_text(summary_rows, labels, "title", "마감 요약")
	labels.title.focus_mode = Control.FOCUS_ALL
	labels.title.theme_type_variation = &"ClosingHeading"
	Format.add_text(summary_rows, labels, "report_context", "")
	labels.report_context.theme_type_variation = &"CompactReadingText"
	Format.add_text(summary_rows, labels, "closing_amounts", "")
	labels.closing_amounts.theme_type_variation = &"ClosingText"
	_metrics = GridContainer.new()
	_metrics.add_theme_constant_override("h_separation", 6)
	_metrics.add_theme_constant_override("v_separation", 4)
	add_child(_metrics)
	_metric_rows = [
		Format.add_metric(_metrics, labels, "fare", "도착 운임"),
		Format.add_metric(_metrics, labels, "cost", "운영비"),
		Format.add_metric(_metrics, labels, "closing_cash", "마감 총현금")
	]
	labels.cost.theme_type_variation = &"ClosingText"
	_selection = BoxContainer.new()
	_selection.add_theme_constant_override("separation", 4)
	add_child(_selection)
	Format.add_text(_selection, labels, "selection", "마감 보고일 선택")
	labels.selection.theme_type_variation = &"CompactReadingText"
	labels.selection.autowrap_mode = TextServer.AUTOWRAP_OFF
	labels.selection.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	labels.selection.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	var day_actions := HFlowContainer.new()
	day_actions.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_selection.add_child(day_actions)
	_days = OptionButton.new()
	_days.custom_minimum_size = Vector2(32, 32)
	_days.name = "ReportDay"
	_days.get_popup().about_to_popup.connect(func() -> void: _day_menu_current = not _days.disabled)
	_days.item_selected.connect(_select_day)
	day_actions.add_child(_days)
	controls["day"] = _days
	Format.add_action(day_actions, controls, "first", "첫 실적 보고 보기", _select_first)
	controls.first.custom_minimum_size = Vector2(32, 32)
	for item: Control in [labels.selection, _days, controls.first]:
		item.visible = not first_operations_only
	_selection.visible = not first_operations_only
	resized.connect(_resize_summary)
	_resize_summary()
	_detail = Format.add_disclosure(self, controls, "detail", "마감 보고 상세")
	_detail.toggled.connect(_show_detail)
	Format.add_text(self, labels, "report", "")
	Format.add_text(self, labels, "closed_asset", "마감 총 자산 — · 자산 평가 자료 미공급")
	_current_detail = Format.add_disclosure(self, controls, "current_detail", "현재 누계 · 미마감")
	_current_rows = VBoxContainer.new()
	add_child(_current_rows)
	_current_rows.hide()
	_current_detail.toggled.connect(func(open: bool) -> void: _current_rows.visible = open)
	Format.add_text(_current_rows, labels, "activity", "")
	Format.add_text(_current_rows, labels, "current", "")
	Format.add_text(_current_rows, labels, "current_asset", "현재 총 자산 — · 자산 평가 자료 미공급")
	for asset: Label in [labels.current_asset, labels.closed_asset]:
		asset.theme_type_variation = &"StatusText"
	if first_operations_only:
		_add_refresh(_current_rows)
	_build_actions()
	for button: Control in controls.values():
		button.focus_entered.connect(func() -> void: focus_region_requested.emit(button))
	for id: String in labels:
		labels[id].name = "P07_" + id
	for id: String in controls:
		controls[id].name = "P07_" + id
	visibility_changed.connect(_sync_visibility)


## 동일 창의 하단에 행동을 배치하고 본문 스크롤과 분리한다.
func mount_actions(footer: HBoxContainer) -> void:
	_actions.reparent(footer, false)
	footer.move_child(_actions, 0)


func _build_actions() -> void:
	_actions = PanelContainer.new()
	_actions.name = "FinanceActions"
	_actions.theme_type_variation = &"FinanceActions"
	_actions.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_child(_actions)
	var stack := VBoxContainer.new()
	_actions.add_child(stack)
	for id: String in ["query", "feedback"]:
		Format.add_text(stack, labels, id, "")
		labels[id].theme_type_variation = &"FinanceActionMessage"
		labels[id].autowrap_mode = TextServer.AUTOWRAP_WORD
		labels[id].hide()
	var actions := HFlowContainer.new()
	actions.add_theme_constant_override("h_separation", 8)
	actions.add_theme_constant_override("v_separation", 8)
	stack.add_child(actions)
	var exit_text := "영업 현황으로 돌아가기" if first_operations_only else "돌아가기"
	if first_operations_only:
		Format.add_action(
			actions, controls, "back", exit_text, func() -> void: exit_requested.emit()
		)
	Format.add_action(actions, controls, "query", "공고 조회", _query)
	controls.query.theme_type_variation = &"PrimaryAction"
	if not first_operations_only:
		_add_refresh(actions)
		Format.add_action(
			actions, controls, "back", exit_text, func() -> void: exit_requested.emit()
		)
	for button: Button in [controls.query, controls.back]:
		button.custom_minimum_size = Vector2(32, 32)


func _add_refresh(parent: Control) -> void:
	Format.add_action(
		parent, controls, "refresh", "자료 다시 확인", func() -> void: refresh_requested.emit()
	)
	controls.refresh.custom_minimum_size = Vector2(32, 32)


func _resize_summary() -> void:
	var compact := size.x < 400.0
	_selection.vertical = compact
	_metrics.columns = 1 if compact else 3
	for rows: BoxContainer in _metric_rows:
		rows.vertical = not compact
	for id: String in ["fare", "cost", "closing_cash"]:
		labels[id].horizontal_alignment = (
			HORIZONTAL_ALIGNMENT_RIGHT if compact else HORIZONTAL_ALIGNMENT_LEFT
		)


func _sync_visibility() -> void:
	_actions.visible = visible
	if not is_visible_in_tree():
		cancel_day_menu()


func cancel_day_menu() -> void:
	_day_menu_current = false
	_days.get_popup().hide()


func _select_day(index: int) -> void:
	if not _day_menu_current or index < 0 or index >= _days.item_count:
		return
	_day_menu_current = false
	var day := _days.get_item_id(index)
	if day_allowed(day):
		report_requested.emit(day)


func reading_context() -> Dictionary:
	return {
		"key": _report_key,
		"day": displayed_report.get("day_id", 0),
		"expanded": _detail.button_pressed,
		"current_expanded": _current_detail.button_pressed
	}


func restore_context(context: Dictionary) -> bool:
	if _report_key.is_empty() or _report_key != context.get("key"):
		return false
	_detail.button_pressed = context.get("expanded", false)
	_current_detail.button_pressed = context.get("current_expanded", false)
	return true


func _show_detail(open: bool) -> void:
	labels.report.visible = not _report_key.is_empty() and open
	labels.closed_asset.visible = labels.report.visible


func present(state: Variant) -> bool:
	var check := Contract.inspect(state, _scope, _floor_revision)
	if check.discard_observation or (check.global_current_valid and Format.is_older(state, shown)):
		return false
	state = state if check.global_current_valid and _binding != null else {}
	if not state.is_empty():
		_floor_revision = maxi(_floor_revision, state.view_revision)
	shown = state.duplicate(true)
	var outer := Format.packet(state, "finance_ui")
	var report := _report_for(state)
	displayed_report = report
	var company: String = _binding.asset_company_id() if _binding != null else ""
	var current := current_assets(
		state,
		outer.get("current_assets"),
		company,
		Contract.dictionary(outer.get("observation")),
		Contract.dictionary(outer.get("current_funds")).get("cash")
	)
	labels.current_asset.text = asset_text("현재 총 자산", current)
	labels.closed_asset.text = asset_text("마감 총 자산", closing_assets(report, _scope, company))
	labels.current.text = Format.failure("재무", outer)
	labels.activity.text = ""
	_current_detail.text = "현재 누계 · 미마감"
	if not outer.is_empty():
		_current_detail.text += " · T%d" % outer.observation.simulation_minute
		labels.current.text = (
			"현재 재무 · 게임일 %d / 게임분 %d\n%s"
			% [
				outer.observation.day_id,
				outer.observation.simulation_minute,
				funds_text(Format.dictionary(outer.get("current_funds")))
			]
		)
		var activity := Format.dictionary(outer.get("current_activity"))
		var same_day := Format.numbers(activity, ["day_id"])
		labels.activity.text = (
			"현재 누계 · 미마감 · 게임일 %d / 게임분 %d\n%s"
			% [
				outer.observation.day_id,
				outer.observation.simulation_minute,
				(
					activity_text(activity)
					if same_day and activity.day_id == outer.observation.day_id
					else "당일 재무 자료의 관측 시점을 확인 중입니다"
				)
			]
		)
	_present_closing_summary(report)
	labels.report.text = report_text(report)
	var key: String = report.get("display_key", "") if report.get("available") == true else ""
	if key != _report_key:
		_report_key = key
		_detail.set_pressed_no_signal(false)
		labels.feedback.text = ""
	_detail.visible = not _report_key.is_empty()
	_show_detail(_detail.button_pressed)
	if not first_operations_only:
		_update_days(outer, report)
	_update_query(Format.packet(state, "next_business_ui"), report)
	_update_action_message()
	controls.refresh.disabled = not check.global_current_valid
	return check.global_current_valid and _binding != null


func _report_for(state: Dictionary) -> Dictionary:
	if _binding == null:
		return {}
	if first_operations_only:
		return Contract.first_operations_report(state)
	return Contract.finance_report(state, _scope, _binding.finance_report_day())


func _present_closing_summary(report: Dictionary) -> void:
	var available: bool = report.get("available") == true
	labels.title.text = "마감 요약"
	labels.report_context.hide()
	labels.closing_amounts.visible = not available
	_metrics.visible = available
	if not available:
		labels.closing_amounts.text = report_text(report)
		return
	labels.title.text = "마감일 %d · 확정" % report.day_id
	if first_operations_only:
		labels.title.text += " · 첫 영업 실적"
	var value: Dictionary = report.value
	var operations := Format.dictionary(value.get("operations"))
	labels.report_context.text = "게임 통화 단위"
	if Format.numbers(operations, ["service_minutes", "completed"]):
		labels.report_context.text += (
			" · 서비스 %s게임분 · 완료 %s통행"
			% [amount_text(operations.service_minutes), amount_text(operations.completed)]
		)
	labels.report_context.show()
	var paid: Variant = _operating_payment(value)
	labels.fare.text = amount_text(value.fare)
	labels.cost.text = (
		"발생 %s\n지급 %s"
		% [amount_text(value.operating_cost), "확인 불가" if paid == null else amount_text(paid)]
	)
	labels.closing_cash.text = amount_text(value.closing_funds.cash)


func show_result(result: Dictionary) -> void:
	labels.feedback.text = (
		""
		if result.get("accepted") == true
		else Format.reasons([result.get("reason", "UNKNOWN")], "공고", false)
	)
	_update_action_message()


func _update_action_message() -> void:
	labels.query.visible = not labels.query.text.is_empty()
	labels.feedback.visible = not labels.query.visible and not labels.feedback.text.is_empty()


func _update_days(outer: Dictionary, report: Dictionary) -> void:
	var range_value := Format.dictionary(outer.get("report_day_range"))
	var last: Variant = range_value.get("last", 0)
	if (
		not Contract.integers(range_value, ["first", "last"])
		or range_value.first != 1
		or last != Contract.dictionary(shown.get("clock")).get("day_id", 0) - 1
	):
		last = 0
	if not last is int or last < 0:
		last = 0
	if last != _range_last:
		cancel_day_menu()
		_range_last = last
		_days.clear()
		for day: int in range(1, last + 1):
			_days.add_item("마감일 %d" % day, day)
	_days.disabled = last == 0
	_days.select(-1)
	for index: int in _days.item_count:
		if _days.get_item_id(index) == report.get("day_id"):
			_days.select(index)


func _update_query(outer: Dictionary, report: Dictionary) -> void:
	_confirmed = {}
	_first_day = -1
	var first := Format.dictionary(outer.get("first_valid_report"))
	var allowed := Format.dictionary(outer.get("allowed_actions"))
	if (
		Contract.enabled(allowed.get("query"))
		and Format.numbers(first, ["day_id", "completed", "service_minutes", "fare"])
	):
		_first_day = first.day_id
	controls.first.disabled = _first_day < 1
	controls.query.disabled = true
	labels.query.text = Format.reasons(outer.get("reason_codes", []), "공고", false)
	if outer.get("available") != true or outer.get("status") != "READY" or _first_day < 1:
		return
	if report.get("status") == "FAILED":
		labels.query.text = Format.reasons(report.get("reason_codes", []), "보고", false)
		return
	labels.query.text = (
		"첫 실적 보고가 필요합니다.\n마감일 %d 보고를 먼저 열어 주세요." % _first_day
		if report.get("available") == true and report.get("day_id") != _first_day
		else "공고 조회에 필요한\n첫 실적 보고를 확인할 수 없습니다."
	)
	if (
		report.get("display_key", "") != outer.get("report_key")
		or not Contract.matches_first_report(report, first)
	):
		return
	_confirmed = {"report_key": outer.report_key, "first_valid_report": first.duplicate(true)}
	controls.query.disabled = false
	labels.query.text = ""


func _select_first() -> void:
	if day_allowed(_first_day):
		report_requested.emit(_first_day)


func _query() -> void:
	if confirmation_current(_confirmed):
		query_requested.emit(_confirmed.duplicate(true))


func day_allowed(day: int) -> bool:
	return (
		_binding != null
		and is_visible_in_tree()
		and not _days.disabled
		and day > 0
		and day <= _range_last
		and Contract.root_valid(shown)
		and shown.run_scope == _scope
	)


func confirmation_current(value: Dictionary) -> bool:
	return (
		_binding != null
		and is_visible_in_tree()
		and not controls.query.disabled
		and not value.is_empty()
		and value == _confirmed
		and Contract.root_valid(shown)
		and shown.run_scope == _scope
		and _report_for(shown) == displayed_report
	)


static func current_assets(
	state: Dictionary, source: Variant, company: String, observation: Dictionary, cash: Variant
) -> Dictionary:
	return _asset_supply(
		source,
		{
			"company_id": company,
			"run_scope": state.get("run_scope"),
			"day_id": observation.get("day_id"),
			"observed_at": observation.get("simulation_minute"),
			"snapshot_revision": observation.get("snapshot_revision"),
			"observation_phase": "T_COMPLETE",
			"report_key": ""
		},
		cash
	)


static func closing_assets(report: Dictionary, scope: String, company: String) -> Dictionary:
	if report.get("available") != true:
		if report.get("status") == "FAILED":
			return Assets.status_packet("FAILED", "INVALID_REPORT_SUPPLY")
		return {}
	var funds := Contract.dictionary(Contract.dictionary(report.get("value")).get("closing_funds"))
	return _asset_supply(
		report.get("asset_valuation"),
		{
			"company_id": company,
			"run_scope": scope,
			"day_id": report.day_id,
			"observed_at": report.day_id * 1440,
			"observation_phase": "PRE_EVENT_CLOSE",
			"report_key": report.display_key
		},
		funds.get("cash")
	)


static func _asset_supply(source: Variant, identity: Dictionary, cash: Variant) -> Dictionary:
	if source is Dictionary and source.get("status") == "NOT_PROVIDED":
		if (
			source.get("evaluation_version") != Assets.VERSION
			or not is_same(source.get("available"), false)
			or not source.get("value") is Dictionary
			or not source.value.is_empty()
		):
			return Assets.status_packet("FAILED", "INVALID_ASSET_SUPPLY")
		for key: String in identity:
			if source.has(key) and not is_same(source[key], identity[key]):
				return Assets.status_packet("FAILED", "INVALID_ASSET_SUPPLY")
		return source
	return Assets.bound_supply(source, identity, cash, "ASSET_LEDGER_NOT_PROVIDED")


static func asset_value(packet: Dictionary) -> String:
	if packet.get("status") == "READY" and Contract.enabled(packet.get("available")):
		return amount_text(packet.value.total_assets)
	return "—"


static func asset_status(packet: Dictionary) -> String:
	match packet.get("status"):
		"READY":
			return "관측 게임분 %d · 게임 통화 단위" % packet.observed_at
		"INCOMPLETE":
			return "자산 평가 미완료"
		"FAILED":
			return "자산 평가 자료 오류"
		_:
			return "자산 평가 자료 미공급"


static func asset_text(label: String, packet: Dictionary) -> String:
	return "%s %s · %s" % [label, asset_value(packet), asset_status(packet)]


static func amount_text(value: int) -> String:
	return Format.amount_text(value)


static func funds_text(value: Dictionary) -> String:
	if not Format.numbers(value, FUND_NAMES.keys()):
		return "재무 자료를 확인할 수 없습니다"
	var rows: Array[String] = []
	for key: String in FUND_NAMES:
		rows.append("%s %s" % [FUND_NAMES[key], amount_text(value[key])])
	for key: String in ["restricted_by_project", "reserved_by_project"]:
		var buckets := Format.dictionary(value.get(key))
		for id: Variant in buckets:
			if not id is String or not Format.numbers(buckets, [id]):
				rows.append("사업별 금액 자료를 확인할 수 없습니다")
				continue
			rows.append(
				(
					"%s · %s %s"
					% [
						"사업별 제한현금" if key == "restricted_by_project" else "사업별 예약금",
						id,
						amount_text(buckets[id])
					]
				)
			)
	return "게임 통화 단위\n" + "\n".join(rows)


static func activity_text(value: Dictionary) -> String:
	if not Format.numbers(value, FLOW_NAMES.keys()):
		return "재무 자료를 확인할 수 없습니다"
	var rows: Array[String] = []
	for key: String in FLOW_NAMES:
		rows.append("%s %s" % [FLOW_NAMES[key], amount_text(value[key])])
	var paid: Variant = _operating_payment(value)
	if paid != null:
		rows.append("운영비 지급 합계 " + amount_text(paid))
	return "게임 통화 단위\n" + "\n".join(rows)


static func _operating_payment(value: Dictionary) -> Variant:
	var later: int = value.debt_payment
	if later > 0 and value.payment > 9223372036854775807 - later:
		return null
	if later < 0 and value.payment < -9223372036854775807 - 1 - later:
		return null
	return value.payment + later


static func report_text(report: Dictionary) -> String:
	if report.get("status") == "UNAVAILABLE":
		return "마감 보고서 없음"
	if report.get("status") != "READY" or report.get("available") != true:
		return Format.failure("보고", report)
	var value := Format.dictionary(report.get("value"))
	var operations := Format.dictionary(value.get("operations"))
	var text := (
		"고정 과거 보고 · 마감일 %s\n보고 식별 %s\n%s\n마감 자금\n%s"
		% [
			str(report.get("day_id")),
			str(report.get("display_key")),
			activity_text(value),
			funds_text(Format.dictionary(value.get("closing_funds")))
		]
	)
	if not operations.is_empty():
		text += "\n" + Format.daily_text(operations, true)
		text += (
			"\n만족도 전 %s → 마감 %s"
			% [
				Format.fraction(operations.get("satisfaction_before")),
				Format.fraction(
					operations.get("satisfaction_after"),
					operations.get("satisfaction_available", false)
				)
			]
		)
	return text


static func summary_text(state: Dictionary, region: Dictionary) -> Dictionary:
	var labels := {}
	labels.funds = "현재 자금의 기준 시각을 확인 중입니다 · 자료 없음"
	if region.funds:
		var funds: Dictionary = state.current.funds
		labels.funds = (
			"현재 자금 · 게임분 %d · 게임 통화 단위\nC 총현금 %d / R 제한 %d / F 자유 %d / K 예약 %d / A 신규약정 가용 %d / B 미지급 %d"
			% [
				state.current.simulation_minute,
				funds.cash,
				funds.restricted,
				funds.free_cash,
				funds.reserved,
				funds.available_cash,
				funds.unpaid
			]
		)
	labels.report = "보고의 조회 대상을 확인 중입니다 · 자료 없음"
	if region.report:
		var report: Dictionary = state.report
		if report.available:
			var value: Dictionary = report.value
			labels.report = (
				"확정 과거 보고 · 마감일 %d · %s\n운영비 %d / 지급 %d / 운임 %d / 마감 현금 %d"
				% [
					report.day_id,
					report.display_key,
					value.operating_cost,
					value.payment,
					value.fare,
					value.closing_funds.cash
				]
			)
		elif report.status == "FAILED":
			labels.report = ("과거 보고 조회 실패 · " + Format.reason_text(str(report.get("reason", ""))))
		else:
			labels.report = "확정 보고 자료 없음"
			if state.clock.day_id == 1 and report.day_id == 0:
				labels.report += " (첫 마감 전)"
	labels.activity = _summary_activity(state, region.daily)
	return labels


static func _summary_activity(state: Dictionary, same_time: bool) -> String:
	var daily := Contract.dictionary(state.get("daily_activity"))
	if not Contract.integers(daily, Contract.DAILY):
		return "당일 운영비 확인 실패: 자료 없음/오류"
	if not same_time:
		return "당일 운영비 확인 중: 관측 시점 불일치"
	return (
		"당일 운영비(미마감) · 게임일 %d / 게임분 %d · 게임 통화 정수 단위\n발생 누계 %d / 현금 지급 누계 %d"
		% [daily.day_id, daily.simulation_minute, daily.operating_cost, daily.cash_payment]
	)
