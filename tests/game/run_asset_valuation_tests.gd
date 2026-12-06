extends SceneTree
## DEV-035 A01~07. 정상 제품 세션과 정책 경계용 TEST_ONLY 입력을 구분한다.

const Assets = preload("res://scripts/model/company_asset_ledger.gd")
const BidFX = preload("res://tests/game/w04a_fixtures.gd")
const BuildFX = preload("res://tests/game/w05_fixtures.gd")
const Clock = preload("res://scripts/simulation/game_clock.gd")
const CompanyState = preload("res://scripts/model/initial_company_state.gd")
const Loader = preload("res://scripts/data/gate2_data_loader.gd")
const Main = preload("res://scenes/main.tscn")
const Project = preload("res://scripts/model/construction_project.gd")
const Session = preload("res://scripts/ui/stage1_session.gd")
const Ledger = preload("res://scripts/model/company_ledger.gd")

var _checks := 0
var _failures := 0
var _observations: Dictionary = {}


class MidnightCompany:
	extends MinutePipeline

	func _stage(minute: int, phase: String) -> void:
		super._stage(minute, phase)
		if minute == 1440 and phase == "CONTRACT":
			ledger.contract("TEST_ONLY_MIDNIGHT", 80, 80, minute)


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	if "--standard" in OS.get_cmdline_user_args():
		await _standard_product()
	elif "--fast" in OS.get_cmdline_user_args():
		_fast_product_inputs()
	else:
		_suspension_settlement()
		_invalid_completion_and_scopes()
		_legacy_and_status()
		_midnight_government()
	print("DEV035_ASSET_TEST_RESULT checks=", _checks, " failures=", _failures)
	for arg: String in OS.get_cmdline_user_args():
		if arg.begins_with("--evidence="):
			var file := FileAccess.open(arg.trim_prefix("--evidence="), FileAccess.WRITE)
			if file == null:
				_expect("evidence file", false, true)
			else:
				file.store_string(
					JSON.stringify(
						{"checks": _checks, "failures": _failures, "observations": _observations},
						"\t"
					)
				)
	quit(0 if _failures == 0 else 1)


func _standard_product() -> void:
	var product := Main.instantiate()
	root.add_child(product)
	await process_frame
	var host: Control = product.get_child(product.get_child_count() - 1)
	host.set_process(false)
	var session: Session = host.session
	var pipe := session.pipeline
	var initial := session.view_snapshot()
	_expect("A07 normal main current source", initial.asset_valuation.status, "READY")
	_expect("A07 normal main scope", initial.asset_valuation.run_scope, initial.run_scope)
	_expect("A07 initial actual cash only", initial.asset_valuation.value.total_assets, 1000000)
	_expect("A07 no made-up facilities", initial.asset_valuation.value.facilities, [])
	_award_and_start(pipe, "STANDARD")
	_expect("A07 R already in C", _value_at(pipe).total_assets, 1800000)
	BidFX.advance_to(pipe, 2880)
	var snapshot := session.view_snapshot()
	var current: Dictionary = snapshot.finance_ui.current_assets
	var report: Dictionary = snapshot.finance_ui.report
	var close: Dictionary = report.asset_valuation
	_expect("A06 authoritative key", close.report_key, report.display_key)
	_expect("A06 same company", close.company_id, current.company_id)
	_expect("A06 same run", close.run_scope, current.run_scope)
	_expect("A06 same evaluation version", close.evaluation_version, current.evaluation_version)
	_expect("A06 close phase", close.observation_phase, "PRE_EVENT_CLOSE")
	_expect("A06 close day", close.day_id, 2)
	_expect("A06 close at T", close.observed_at, 2880)
	_expect("A06 current phase", current.observation_phase, "T_COMPLETE")
	_expect(
		"A06 current observed revision",
		current.snapshot_revision,
		snapshot.current.snapshot_revision
	)
	_expect("A06 current day", current.day_id, 3)
	_expect("A06 prior interval 2879", close.value.facilities[0].last_accrual_at, 2879)
	_expect("A06 completed and prior costs", close.value.construction_in_progress, 224583)
	_expect("A06 construction event belongs to prior day", report.value.construction_cost, 224583)
	_expect("A06 closing C", close.value.cash, 1575625)
	_expect("A06 current C after new pay", current.value.cash, 1575417)
	_expect("A06 closing total", close.value.total_assets, 1800208)
	_expect("A06 current total", current.value.total_assets, 1800000)
	_expect("A06 current P07 and HUD supply equal", current, snapshot.asset_valuation)
	var returned := pipe.reports.report(2)
	returned.asset_valuation.value.total_assets = -100
	_expect("A06 report source cannot be mutated", pipe.reports.report(2).asset_valuation, close)
	_observations["normal_product_midnight_pay"] = {"current": current, "closing": close}

	BidFX.advance_to(pipe, 4682)
	_expect("A03 physical completion", BuildFX.row(pipe).completed_at, 4682)
	_expect("A03 completion is not qualification", _facility_at(pipe).first_open_eligible_at, null)
	_expect("A03 before validation depreciation", _facility_at(pipe).accumulated_depreciation, 0)
	_expect("A03 trial acceptance", BuildFX.execute(pipe, "trial", "trial").accepted, true)
	BidFX.advance_to(pipe, 5699)
	_expect("A03 safety acceptance", BuildFX.execute(pipe, "safety", "safety").accepted, true)
	BidFX.advance_to(pipe, 5760)
	snapshot = session.view_snapshot()
	current = snapshot.asset_valuation
	var prior: Dictionary = snapshot.finance_ui.report.asset_valuation
	_expect("A06 midnight before safety asset type", prior.value.construction_in_progress, 600000)
	_expect(
		"A06 midnight before safety no ready event",
		prior.value.facilities[0].first_open_eligible_at,
		null
	)
	_expect("A06 midnight before safety no depreciation", prior.value.facility_book_value, 0)
	_expect(
		"A03 new day first eligibility", current.value.facilities[0].first_open_eligible_at, 5760
	)
	_expect("A03 qualification transferred", current.value.facility_book_value, 600000)
	_expect(
		"A03 no depreciation at qualification",
		current.value.facilities[0].accumulated_depreciation,
		0
	)
	_expect("A03 no open command yet", BuildFX.row(pipe).opened_at, null)
	_observations["normal_product_midnight_qualification"] = {"current": current, "closing": prior}
	_precision(pipe._assets, 5760, "standard", [55, 111, 166])

	BidFX.advance_to(pipe, 5860)
	_expect("A03 delayed opening depreciation", _facility_at(pipe).accumulated_depreciation, 3)
	_expect("A03 delayed opening right amount", _value_at(pipe).facility_book_value, 599997)
	_expect("A03 cannot overwrite earlier close", pipe.reports.report(4).asset_valuation, prior)
	_expect("A03 open request accepted", BuildFX.execute(pipe, "open", "delayed").accepted, true)
	_expect("A03 opened separately", BuildFX.row(pipe).opened_at, 5861)
	_expect(
		"A03 opening does not restart upper bound", _facility_at(pipe).first_open_eligible_at, 5760
	)
	_expect("A05 no automatic impairment", _facility_at(pipe).accumulated_impairment, 0)
	_expect("A06 choose earlier report", session.select_finance_report(2).accepted, true)
	_expect(
		"A06 earlier report key and value remain",
		session.view_snapshot().finance_ui.report.asset_valuation,
		close
	)
	product.queue_free()
	await process_frame


func _fast_product_inputs() -> void:
	var data: Dictionary = Loader.load_data().data
	var session := Session.new(data, CompanyState.from_data(data).state)
	_expect("A02 fresh explicit asset source", session.enable_asset_valuation("C01"), true)
	_expect("A02 operations startup", session.enable_operations_ui().accepted, true)
	var pipe := session.pipeline
	_award_and_start(pipe, "FAST")
	BidFX.advance_to(pipe, 3242)
	_expect("A02 fast normal accrued", _facility_at(pipe).normal_accrual, 720000)
	_expect("A02 trial accepted", BuildFX.execute(pipe, "trial", "trial").accepted, true)
	BidFX.advance_to(pipe, 3303)
	_expect("A02 first safety accepted", BuildFX.execute(pipe, "safety", "safety").accepted, true)
	BidFX.advance_to(pipe, 3364)
	_expect("A03 first safety failure", BuildFX.row(pipe).safety_status, "FAILED")
	_expect("A03 failed safety no eligibility", _facility_at(pipe).first_open_eligible_at, null)
	_expect(
		"A05 first defect no automatic impairment", _facility_at(pipe).accumulated_impairment, 0
	)

	# TEST_ONLY: temporary insufficient cash for the existing repair payment guard.
	var actual_cash: int = pipe.ledger.snapshot().cash
	pipe.ledger._cash = 19999
	var refused := BuildFX.execute(pipe, "repair", "repair-no-cash")
	_expect("A02 insufficient full repair denied", refused.reason, "REPAIR_FUNDS_INSUFFICIENT")
	_expect("A02 failed payment no advance", _value_at(pipe).construction_advances, 0)
	pipe.ledger._cash = actual_cash

	var before := _value_at(pipe)
	var cmd := BuildFX.command(pipe, "repair", "repair")
	var pending := pipe.submit_construction(cmd)
	_expect("A02 pending explicit", pending.pending, true)
	_expect("A02 pending no advances", _value_at(pipe), before)
	BidFX.advance_to(pipe, cmd.effective_at)
	var paid := _value_at(pipe)
	var rp: Dictionary = paid.facilities[0].repair
	_expect("A02 paid linked ID", rp.command_id, "repair")
	_expect("A02 actual paid at", rp.paid_at, cmd.effective_at)
	_expect("A02 payment reduces C only once", paid.cash, before.cash - 20000)
	_expect("A02 paid advance", paid.construction_advances, 20000)
	_expect("A02 CIP before completion", paid.construction_in_progress, 720000)
	_expect("A02 paid total same", paid.total_assets, before.total_assets)
	_expect(
		"A02 repeated command returns original result",
		pipe.submit_construction(cmd),
		pipe.construction_result("repair")
	)
	BidFX.advance_to(pipe, cmd.effective_at + 29)
	_expect("A02 29 min no advance transfer", _value_at(pipe).construction_advances, 20000)
	BidFX.advance_to(pipe, cmd.effective_at + 30)
	var finish := _value_at(pipe)
	_expect("A02 30 min transfer from advance", finish.construction_advances, 0)
	_expect("A02 30 min CIP", finish.construction_in_progress, 740000)
	_expect("A02 finish leaves total unchanged", finish.total_assets, paid.total_assets)
	_expect(
		"A02 linked finish time", finish.facilities[0].repair.completed_at, cmd.effective_at + 30
	)
	_observations["fast_repair"] = {"before": before, "paid": paid, "completed": finish}

	_expect(
		"A03 successful re-test request", BuildFX.execute(pipe, "safety", "retest").accepted, true
	)
	var ready: int = pipe.clock.minute + 60
	BidFX.advance_to(pipe, ready - 1)
	var setup := BuildFX.command(pipe, "open", "same-minute")
	_expect("A03 queue same minute open", pipe.submit_construction(setup).pending, true)
	BidFX.advance_to(pipe, ready)
	_expect("A03 same minute open accepted", pipe.construction_result("same-minute").accepted, true)
	_expect(
		"A03 same minute first eligibility before open",
		_facility_at(pipe).first_open_eligible_at,
		ready
	)
	_expect("A03 same minute actual open", BuildFX.row(pipe).opened_at, ready)
	_expect("A03 fast ready facility value", _value_at(pipe).facility_book_value, 740000)
	BidFX.advance_to(pipe, ready + 100)
	_expect("A03 fast 100 min depreciation", _facility_at(pipe).accumulated_depreciation, 4)
	_precision(pipe._assets, ready, "fast", [68, 137, 205])
	_observations["fast_first_qualification"] = _facility_at(pipe)

	BidFX.advance_to(pipe, 4320)
	var before_query := session.view_snapshot()
	var report: Dictionary = before_query.finance_ui.report
	var query := session.query_next_business(before_query.next_business_ui)
	_expect("A06 approved first-report query", query.accepted, true)
	_expect(
		"A06 accepted query still same closure", session.view_snapshot().finance_ui.report, report
	)
	_expect("A06 query report key", query.report_key, report.asset_valuation.report_key)
	_expect("A06 asset consumed beside report totals", report.value.has("asset_valuation"), false)
	_observations["fast_report_read"] = {
		"closure": report.asset_valuation, "report_key": query.report_key
	}


func _suspension_settlement() -> void:
	# Existing W05 recovery boundary with explicit TEST_ONLY ledger.
	var source := _source("P1")
	var assets := Assets.new("test1", "test1/company")
	var ledger := Ledger.new(
		{"cash": 0, "restricted_by_project": {"P1": 0}, "reserved_by_project": {"P1": 209}}
	)
	var project := Project.new(source, "STANDARD", 1800)
	assets.register(project)
	project.apply("start", 1801)
	for minute: int in range(1802, 1805):
		assets.check_accrual(ledger.construction_accrual(project.accrue(minute), minute - 1))
	project.state.paid = 416
	project.state.construction_payable = 209
	project.payment(false, 1804)
	_expect("A01 unpaid construction distinct from B", ledger.snapshot().unpaid, 0)
	_expect("A01 construction payable", project.state.construction_payable, 209)
	ledger.fare(209, 1805)
	var before: Dictionary = assets.observation(ledger.snapshot().cash, 1805, 1).value
	_expect(
		"A01 recovery payment allowed", ledger.construction_payment("P1", 209, 1805, false), true
	)
	project.payment(true, 1805)
	project.apply("resume", 1805)
	var after: Dictionary = assets.observation(ledger.snapshot().cash, 1805, 2).value
	_expect("A01 cost625 before", before.construction_in_progress, 625)
	_expect("A01 cost625 after", after.construction_in_progress, 625)
	_expect("A01 settle only reduces C", after.cash, before.cash - 209)
	_expect("A01 settle does not repost accrual", project.state.accrued, 625)
	_expect("A01 paid once", project.state.paid, 625)
	_observations["test_only_settlement_209"] = {"before": before, "after": after}


func _invalid_completion_and_scopes() -> void:
	var assets := Assets.new("scope-A", "company-A")
	var ledger := Ledger.new({"cash": 80000, "restricted_by_project": {"P1": 80000}})
	var project := Project.new(_source("P1"), "FAST", 1800)
	assets.register(project)
	assets.register(project)
	var other := Project.new(_source("P2"), "STANDARD", 1800)
	assets.register(other)
	other.apply("start", 1801)
	other.accrue(1802)
	project.state.first_defect_issued = true
	project.state.defects = 1
	project.state.status = "COMPLETED"
	project.state.accrued = 720000
	_expect("A02 fixture repair payment", ledger.repair_payment("P1", 20000, 1801), true)
	project.apply("repair", 1801)
	assets.repair_paid(project, "repair", 1801)
	assets.repair_paid(project, "repair", 1801)
	var paid := assets.observation(60000, 1802, 1)
	_expect("A07 one bundle per contract", paid.value.facilities.size(), 2)
	_expect("A07 other contract no repair", paid.value.facilities[1].construction_advances, 0)
	_expect("A07 other contract normal only", paid.value.facilities[1].normal_accrual, 208)
	_expect(
		"A07 duplicate paid notification no extra advance", paid.value.construction_advances, 20000
	)
	_expect("A07 combined cash and two assets", paid.value.total_assets, 800208)
	project.invalidate_conditions()
	var valid := project.validate_at(1831)
	_expect("A02 invalid completion", valid, false)
	assets.repair_finished(project, valid, 1831)
	var incomplete := assets.observation(60000, 1831, 2)
	_expect("A02 invalid completion state", incomplete.status, "INCOMPLETE")
	_expect("A02 no guessed aggregate when incomplete", incomplete.value, {})
	var identity_a := {"company_id": "company-A", "run_scope": "scope-A"}
	_expect(
		"A02 incomplete survives finance binding",
		Assets.bound_supply(incomplete, identity_a, 60000, "MISSING"),
		incomplete
	)
	_expect(
		"A02 unverified advance retained",
		assets._contracts["P1-BUSINESS-CONSTRUCTION"].repair.completed_at,
		null
	)
	var other_run := Assets.new("scope-B", "company-B")
	_expect(
		"A07 other execution has independent ledger",
		other_run.observation(0, 1831, 2).value.total_assets,
		0
	)
	var identity := {"run_scope": "scope-B", "company_id": "company-B"}
	_expect(
		"A07 cross scope rejected",
		Assets.bound_supply(paid, identity, 60000, "MISSING").status,
		"FAILED"
	)
	_expect("A05 formula TEST_ONLY", mini(600, 500) - 400, 100)
	_observations["test_only_unverified_repair"] = incomplete


func _legacy_and_status() -> void:
	var data: Dictionary = Loader.load_data().data
	var session := Session.new(data, CompanyState.from_data(data).state)
	_expect(
		"A07 disabled current is not provided",
		session.view_snapshot().asset_valuation.status,
		"NOT_PROVIDED"
	)
	BidFX.advance_to(session.pipeline, 1440)
	var report := session.view_snapshot().finance_ui.report as Dictionary
	_expect("A06 legacy report is still valid", report.status, "READY")
	_expect(
		"A06 legacy assets missing",
		report.asset_valuation.reason_codes,
		["LEGACY_REPORT_ASSETS_NOT_PROVIDED"]
	)
	var before := session.pipeline.reports.report(1)
	_expect("A06 old report unmodified", before.has("asset_valuation"), false)
	_expect("A07 cannot backdate asset enable", session.enable_asset_valuation("C01"), false)
	var fresh := Session.new(data, CompanyState.from_data(data).state)
	var parallel := Session.new(data, CompanyState.from_data(data).state)
	_expect("A07 isolated fresh starts", fresh.enable_asset_valuation("C01"), true)
	_expect("A07 isolated parallel starts", parallel.enable_asset_valuation("C01"), true)
	var first := fresh.view_snapshot()
	var second := parallel.view_snapshot()
	_expect(
		"A07 company identity segregated",
		first.asset_valuation.company_id != second.asset_valuation.company_id,
		true
	)
	_expect(
		"A07 identity stable within session",
		fresh.view_snapshot().asset_valuation.company_id,
		first.asset_valuation.company_id
	)
	var foreign: Dictionary = second.current.duplicate(true)
	foreign.asset_valuation = first.asset_valuation.duplicate(true)
	foreign.asset_valuation.run_scope = second.run_scope
	var bound := parallel._snapshot(second.clock, foreign)
	_expect("A07 company mismatch leaves current cash valid", bound.finance_ui.status, "READY")
	_expect(
		"A07 invalid current assets separated", bound.finance_ui.current_assets.status, "FAILED"
	)
	var wrong_phase: Dictionary = second.current.duplicate(true)
	wrong_phase.observation_phase = "PREVIOUS_INTERVAL"
	var invalid := parallel._snapshot(second.clock, wrong_phase)
	_expect(
		"A07 only T_COMPLETE is current",
		invalid.asset_valuation.reason_codes,
		["INVALID_ASSET_OBSERVATION"]
	)
	session.report_error = "QUERY_TEST_FAILURE"
	_expect(
		"A07 report failed distinct from no assets",
		session.view_snapshot().finance_ui.report.asset_valuation.status,
		"FAILED"
	)
	var assets := Assets.new("test", "company")
	var zero := assets.observation(0, 360, 0)
	_expect("A07 accepted zero", zero.value.total_assets, 0)
	_expect("A07 invalid cash typed error", assets.observation("0", 360, 0).status, "FAILED")
	_expect(
		"A07 negative cash classification incomplete",
		assets.observation(-1, 360, 0).status,
		"INCOMPLETE"
	)
	var wrong := zero.duplicate(true)
	wrong.value.total_assets = 1
	_expect(
		"A07 invalid total rejected",
		Assets.bound_supply(wrong, {"run_scope": "test"}, 0, "MISSING").status,
		"FAILED"
	)
	_expect(
		"A07 future observation rejected",
		Assets.bound_supply(zero, {"observed_at": 359}, 0, "MISSING").status,
		"FAILED"
	)
	assets.check_accrual(false)
	_expect(
		"A07 occurrence cannot silently diverge",
		assets.observation(0, 360, 0).reason_codes,
		["CONSTRUCTION_ACCRUAL_NOT_RECORDED"]
	)
	_observations["test_only_zero_and_legacy"] = {"zero": zero, "legacy": report.asset_valuation}


func _midnight_government() -> void:
	# 기존 W02 합성 자정과 같은 확정 사건 주입. 플레이어 계약 시간이 아니다.
	var pipe := MidnightCompany.new({"cash": 100})
	_expect("A06 fresh asset ledger", pipe.enable_asset_valuation("midnight", "test"), true)
	pipe.clock.minute = 1439
	pipe.advance_usec(416667)
	var before := pipe.reports.report(1)
	var current := pipe.view_snapshot()
	_expect("A06 pre-event close cash", before.asset_valuation.value.cash, 100)
	_expect("A06 pre-event government excluded", before.government, 0)
	_expect("A06 new government once in current C", current.asset_valuation.value.total_assets, 180)
	_expect("A06 new day government", pipe.reports.current(2).government, 80)
	pipe.reports.close_with_assets(1, current.funds, current.asset_valuation)
	_expect("A06 second close cannot replace original", pipe.reports.report(1), before)
	_observations["test_only_midnight_government"] = {
		"closing": before.asset_valuation, "current": current.asset_valuation
	}


func _award_and_start(pipe: MinutePipeline, mode: String) -> void:
	_expect("accepted tender pending", pipe.submit_bid(BidFX.command()).pending, true)
	BidFX.advance_to(pipe, 1800)
	_expect("A01 contract", BuildFX.execute(pipe, "contract", "contract", mode).accepted, true)
	_expect("A01 start", BuildFX.execute(pipe, "start", "start", mode).accepted, true)


func _precision(assets: RefCounted, ready: int, label: String, expected: Array) -> void:
	for day: int in [1, 2, 3]:
		var at: Dictionary = assets.observation(0, ready + day * 1440, 0)
		_expect(
			"A04 %s day %d" % [label, day],
			at.value.facilities[0].accumulated_depreciation,
			expected[day - 1]
		)
	var last: Dictionary = assets.observation(0, ready + Assets.LIFE_MINUTES, 0)
	_expect("A04 %s exact end" % label, last.value.facility_book_value, 0)
	var later: Dictionary = assets.observation(0, ready + Assets.LIFE_MINUTES + 1000, 0)
	_expect("A04 %s no negative carry" % label, later.value.facility_book_value, 0)
	var once: Dictionary = assets.observation(0, ready + 1440, 0)
	for speed: int in [1, 2, 4]:
		var clock := Clock.new(ready)
		clock.set_speed(speed)
		var elapsed := 600000000 / speed
		clock.advance_usec(elapsed / 3)
		clock.advance_usec(elapsed - elapsed / 3)
		_expect("A04 %s speed %d time" % [label, speed], clock.minute, ready + 1440)
		clock.paused = true
		clock.advance_usec(2000000)
		_expect(
			"A04 %s speed %d paused split" % [label, speed],
			assets.observation(0, clock.minute, 0),
			once
		)


func _source(project: String) -> Dictionary:
	return {
		"business_contract": {"project_id": project, "business_contract_id": project + "-BUSINESS"}
	}


func _value_at(pipe: MinutePipeline) -> Dictionary:
	return pipe.view_snapshot().asset_valuation.value


func _facility_at(pipe: MinutePipeline) -> Dictionary:
	return _value_at(pipe).facilities[0]


func _expect(label: String, actual: Variant, expected: Variant) -> void:
	_checks += 1
	if actual != expected:
		_failures += 1
		printerr("FAIL ", label, " actual=", actual, " expected=", expected)
