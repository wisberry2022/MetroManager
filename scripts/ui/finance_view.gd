extends VBoxContainer
## P07 현재 재무/고정 보고를 분리하며 조회는 확인 사본만 전달한다.

signal report_requested(day: int)
signal query_requested(confirmed: Dictionary)
signal refresh_requested
signal exit_requested
signal focus_region_requested(region: Control)

const Format = preload("res://scripts/ui/operations_view.gd")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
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
var _days: OptionButton
var _range_last: int = -1
var _confirmed: Dictionary = {}
var _first_day: int = -1
var _binding: RefCounted
var _scope: String = ""
var _floor_revision: int = -1
var _report_key: String = ""
var _detail: Button
var _columns: GridContainer
var _day_menu_current: bool = false


func bind_session(value: RefCounted) -> void:
	if _binding == null:
		_binding = value
		_scope = value.observation_scope()


func _ready() -> void:
	Format.add_text(self, labels, "title", "재무·보고 · P07")
	labels.title.focus_mode = Control.FOCUS_ALL
	labels.title.theme_type_variation = &"WindowTitle"
	_columns = GridContainer.new()
	add_child(_columns)
	var current := _column()
	var closed := _column()
	Format.add_text(current, labels, "current", "")
	Format.add_text(current, labels, "activity", "")
	Format.add_text(current, labels, "current_asset", "현재 총 자산 — · 자산 평가 자료 미공급")
	Format.add_text(closed, labels, "selection", "마감 보고일 선택")
	resized.connect(_resize_columns)
	_days = OptionButton.new()
	_days.name = "ReportDay"
	_days.get_popup().about_to_popup.connect(func() -> void: _day_menu_current = not _days.disabled)
	_days.item_selected.connect(_select_day)
	closed.add_child(_days)
	controls["day"] = _days
	Format.add_action(closed, controls, "first", "첫 실적 보고 보기", _select_first)
	_detail = Button.new()
	_detail.text = "마감 보고 상세"
	_detail.toggle_mode = true
	_detail.set_pressed_no_signal(true)
	_detail.toggled.connect(_show_detail)
	closed.add_child(_detail)
	controls["detail"] = _detail
	Format.add_text(closed, labels, "report", "")
	Format.add_text(closed, labels, "closed_asset", "마감 총 자산 — · 자산 평가 자료 미공급")
	for asset: Label in [labels.current_asset, labels.closed_asset]:
		asset.theme_type_variation = &"StatusText"
	Format.add_text(self, labels, "query", "")
	Format.add_text(self, labels, "feedback", "")
	Format.add_action(self, controls, "query", "공고 조회", _query)
	controls.query.theme_type_variation = &"PrimaryAction"
	Format.add_action(
		self, controls, "refresh", "자료 다시 확인", func() -> void: refresh_requested.emit()
	)
	Format.add_action(self, controls, "back", "뒤로", func() -> void: exit_requested.emit())
	for button: Control in controls.values():
		button.focus_entered.connect(func() -> void: focus_region_requested.emit(button))
	for id: String in labels:
		labels[id].name = "P07_" + id
	for id: String in controls:
		controls[id].name = "P07_" + id
	visibility_changed.connect(_close_day_menu_if_hidden)


func _column() -> VBoxContainer:
	var column := VBoxContainer.new()
	column.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_columns.add_child(column)
	return column


func _resize_columns() -> void:
	_columns.columns = 2 if size.x >= 620 else 1


func _close_day_menu_if_hidden() -> void:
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
	return {"key": _report_key, "expanded": _detail.button_pressed}


func restore_context(context: Dictionary) -> bool:
	if _report_key.is_empty() or _report_key != context.get("key"):
		return false
	_detail.button_pressed = context.get("expanded", true)
	return true


func _show_detail(open: bool) -> void:
	labels.report.visible = _report_key.is_empty() or open


func present(state: Variant) -> bool:
	var check := Contract.inspect(state, _scope, _floor_revision)
	if check.discard_observation or (check.global_current_valid and Format.is_older(state, shown)):
		return false
	state = state if check.global_current_valid and _binding != null else {}
	if not state.is_empty():
		_floor_revision = maxi(_floor_revision, state.view_revision)
	shown = state.duplicate(true)
	var outer := Format.packet(state, "finance_ui")
	var report := Contract.finance_report(
		state, _scope, _binding.finance_report_day() if _binding != null else -1
	)
	labels.current.text = Format.failure("재무", outer)
	labels.activity.text = ""
	if not outer.is_empty():
		labels.current.text = (
			"현재 재무 · 게임일 %d / 게임분 %d\n%s"
			% [
				outer.observation.day_id,
				outer.observation.simulation_minute,
				funds_text(Format.dictionary(outer.get("current_funds")))
			]
		)
		labels.activity.text = (
			"당일 누계 · 미마감\n" + activity_text(Format.dictionary(outer.get("current_activity")))
		)
		if (
			not Format.numbers(Format.dictionary(outer.get("current_activity")), ["day_id"])
			or outer.current_activity.day_id != outer.observation.day_id
		):
			labels.activity.text = "당일 재무 자료의 관측 시점을 확인 중입니다"
	labels.report.text = report_text(report)
	var key: String = report.get("display_key", "") if report.get("available") == true else ""
	if key != _report_key:
		_report_key = key
		_detail.set_pressed_no_signal(true)
	_detail.visible = not _report_key.is_empty()
	_show_detail(_detail.button_pressed)
	_update_days(outer, report)
	_update_query(Format.packet(state, "next_business_ui"), report)
	controls.refresh.disabled = not check.global_current_valid
	return check.global_current_valid and _binding != null


func show_result(result: Dictionary) -> void:
	labels.feedback.text = (
		""
		if result.get("accepted") == true
		else Format.reasons([result.get("reason", "UNKNOWN")], "공고")
	)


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
	labels.query.text = Format.reasons(outer.get("reason_codes", []), "공고")
	if outer.get("available") != true or outer.get("status") != "READY":
		return
	labels.query.text = "첫 실적 보고(마감일 %d)를 먼저 표시해 주세요" % _first_day
	var value := Format.dictionary(report.get("value"))
	var operations := Format.dictionary(value.get("operations"))
	if (
		report.get("available") != true
		or report.get("status") != "READY"
		or report.get("display_key", "") != outer.get("report_key")
		or report.get("day_id") != _first_day
		or value.get("day_id") != _first_day
		or operations.get("completed") != first.get("completed")
		or operations.get("service_minutes") != first.get("service_minutes")
		or value.get("fare") != first.get("fare")
		or not Contract.enabled(allowed.get("query"))
	):
		return
	_confirmed = {"report_key": outer.report_key, "first_valid_report": first.duplicate(true)}
	controls.query.disabled = false
	labels.query.text = "표시한 첫 실적 보고를 근거로 공고 조회 가능 · 실제 응찰 조건은 공고에서 확인"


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
		and not Contract.finance_report(shown, _scope, _binding.finance_report_day()).is_empty()
	)


static func amount_text(value: int) -> String:
	var negative := value < 0
	var amount := str(value)
	if negative:
		amount = "−" + amount.substr(1)
	var first_digit := 1 if negative else 0
	for index: int in range(amount.length() - 3, first_digit, -3):
		amount = amount.insert(index, ",")
	return amount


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
	if value.payment <= 9223372036854775807 - value.debt_payment:
		rows.append("운영비 지급 합계 " + amount_text(value.payment + value.debt_payment))
	return "게임 통화 단위\n" + "\n".join(rows)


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
