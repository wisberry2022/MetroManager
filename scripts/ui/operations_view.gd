extends VBoxContainer
## P06 읽기 전용 소비. 바깥 봉투 실패 시 내부 허용값을 현재 상태로 사용하지 않는다.

signal finance_requested
signal first_report_requested
signal exit_requested
signal focus_region_requested(region: Control)

const Contract = preload("res://scripts/ui/s01_observation_contract.gd")

var controls: Dictionary = {}
var labels: Dictionary = {}
var shown: Dictionary = {}
var _metrics: GridContainer
var _details: VBoxContainer
var _actions: VBoxContainer
var _binding: RefCounted
var _scope: String = ""
var _floor_revision: int = -1


func bind_session(value: RefCounted) -> void:
	if _binding == null:
		_binding = value
		_scope = value.observation_scope()


func _ready() -> void:
	var summary_card := _card(self)
	add_text(summary_card, labels, "title", "영업 현황 · P06")
	labels.title.theme_type_variation = &"ClosingHeading"
	labels.title.focus_mode = Control.FOCUS_ALL
	add_text(summary_card, labels, "status", "")
	add_text(summary_card, labels, "observation", "")
	labels.observation.theme_type_variation = &"CompactReadingText"
	_metrics = GridContainer.new()
	_metrics.columns = 3
	_metrics.add_theme_constant_override("h_separation", 6)
	_metrics.add_theme_constant_override("v_separation", 4)
	add_child(_metrics)
	add_metric(_metrics, labels, "completed", "완료 통행")
	add_metric(_metrics, labels, "fare", "도착 운임")
	add_metric(_metrics, labels, "cost", "운영비 발생")
	var detail := add_disclosure(self, controls, "detail", "영업 상세 · 통행·관측 근거")
	_details = _card(self)
	detail.toggled.connect(func(open: bool) -> void: _details.visible = open)
	_details.hide()
	add_text(_details, labels, "totals", "")
	add_text(_details, labels, "satisfaction", "")
	add_text(_details, labels, "source", "")
	add_text(_details, labels, "prediction", "")
	add_text(_details, labels, "notice", "운행 흐름은 대표 표시이며 실제 열차·시민 수와 같지 않습니다.")
	_actions = VBoxContainer.new()
	_actions.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_child(_actions)
	add_text(_actions, labels, "first_report", "")
	labels.first_report.theme_type_variation = &"FinanceActionMessage"
	var buttons := HFlowContainer.new()
	_actions.add_child(buttons)
	add_action(buttons, controls, "back", "개통 결과로 돌아가기", func() -> void: exit_requested.emit())
	add_action(buttons, controls, "finance", "독립 재무·보고", func() -> void: finance_requested.emit())
	add_action(
		buttons,
		controls,
		"first_report",
		"첫 실적 보고 보기",
		func() -> void: first_report_requested.emit()
	)
	controls.first_report.theme_type_variation = &"PrimaryAction"
	for button: Button in controls.values():
		button.custom_minimum_size = Vector2(32, 32)
	visibility_changed.connect(func() -> void: _actions.visible = visible)
	for button: Button in controls.values():
		button.focus_entered.connect(func() -> void: focus_region_requested.emit(button))
	for id: String in labels:
		labels[id].name = "P06_" + id
	for id: String in controls:
		controls[id].name = "P06_" + id


func mount_actions(footer: HBoxContainer) -> void:
	_actions.reparent(footer, false)
	_actions.visible = visible


static func _card(parent: Control) -> VBoxContainer:
	var panel := PanelContainer.new()
	panel.theme_type_variation = &"ClosingSummary"
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(panel)
	var rows := VBoxContainer.new()
	panel.add_child(rows)
	return rows


func set_compact(compact: bool) -> void:
	for id: String in ["completed", "fare", "cost"]:
		labels[id].add_theme_font_size_override("font_size", 16 if compact else 18)


func present(state: Variant) -> bool:
	var check := Contract.inspect(state, _scope, _floor_revision)
	if check.discard_observation or (check.global_current_valid and is_older(state, shown)):
		return false
	state = state if check.global_current_valid and _binding != null else {}
	if not state.is_empty():
		_floor_revision = maxi(_floor_revision, state.view_revision)
	shown = state.duplicate(true)
	var value := operation(state)
	labels.status.text = summary(state, true)
	labels.observation.text = ""
	labels.observation.hide()
	_metrics.visible = not value.is_empty()
	controls.detail.visible = not value.is_empty()
	_details.visible = controls.detail.visible and controls.detail.button_pressed
	labels.source.text = ""
	labels.totals.text = ""
	labels.satisfaction.text = ""
	if not value.is_empty():
		labels.observation.text = (
			"현재 미마감 · 게임일 %d / 게임분 %d · 게임 통화 단위" % [value.day_id, value.simulation_minute]
		)
		labels.observation.show()
		labels.completed.text = amount_text(value.daily.completed) + " 통행"
		labels.fare.text = "자료 없음"
		labels.cost.text = "자료 없음"
		var source: Dictionary = value.source
		labels.source.text = (
			"현재 관측 · 게임일 %d / 게임분 %d\n사업 %s · 공사 %s · 개통 %s"
			% [
				value.day_id,
				value.simulation_minute,
				source.get("project_id", "없음"),
				source.get("construction_contract_id", "없음"),
				str(source.get("opened_at", "없음"))
			]
		)
		var boarding: Dictionary = value.boarding
		if not boarding.boarding_allowed:
			labels.source.text += "\n" + reasons(boarding.get("reason_codes", []), "운행")
		labels.totals.text = daily_text(value.daily) + "\n현재 이동 중 %d통행" % value.in_transit
		var finance := packet(state, "finance_ui")
		var activity := dictionary(finance.get("current_activity"))
		if (
			numbers(activity, ["fare", "operating_cost", "day_id"])
			and activity.day_id == finance.observation.day_id
		):
			labels.fare.text = amount_text(activity.fare)
			labels.cost.text = amount_text(activity.operating_cost)
		labels.satisfaction.text = (
			"현재 만족도 %s\n당일 마감 만족도 %s"
			% [
				fraction(value.satisfaction, value.daily.satisfaction_available).trim_prefix(
					"만족도 "
				),
				(
					fraction(value.daily.satisfaction_after, value.daily.satisfaction_available)
					. trim_prefix("만족도 ")
				)
			]
		)
	labels.prediction.text = prediction_text(
		Contract.dictionary(state.get("prediction")) if check.regions.prediction else {}
	)
	var first := Contract.first_operations_report(state)
	if labels.observation.visible:
		if not first.is_empty():
			labels.observation.text += " · 첫 마감일 %d" % first.day_id
		elif value.source.get("opened_at") == value.simulation_minute:
			labels.observation.text += " · 개통 직후"
	controls.first_report.disabled = first.is_empty()
	labels.first_report.text = (
		"첫 실적 보고 · 마감일 %d" % first.day_id
		if not first.is_empty()
		else "유효한 영업 실적이 마감되면 첫 보고를 볼 수 있습니다"
	)
	if value.is_empty():
		labels.first_report.text = "정상 영업 관측에서 첫 보고를 확인할 수 있습니다"
	elif first.is_empty() and not dictionary(value.get("first_valid_report")).is_empty():
		labels.first_report.text = "확정된 첫 영업 보고 자료를 확인할 수 없습니다"
	controls.first_report.tooltip_text = labels.first_report.text
	controls.finance.disabled = packet(state, "finance_ui").is_empty()
	return check.global_current_valid and _binding != null


static func add_metric(
	parent: GridContainer, into: Dictionary, id: String, caption: String
) -> BoxContainer:
	var panel := PanelContainer.new()
	panel.theme_type_variation = &"ReportMetric"
	panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(panel)
	var rows := BoxContainer.new()
	rows.vertical = true
	panel.add_child(rows)
	var caption_id := id + "_caption"
	add_text(rows, into, caption_id, caption)
	into[caption_id].theme_type_variation = &"CompactReadingText"
	add_text(rows, into, id, "")
	into[id].theme_type_variation = &"CurrentFundsAmount"
	into[id].size_flags_stretch_ratio = 2.0
	return rows


static func add_disclosure(parent: Control, into: Dictionary, id: String, title: String) -> Button:
	var button := Button.new()
	button.text = title
	button.toggle_mode = true
	button.custom_minimum_size = Vector2(32, 32)
	parent.add_child(button)
	into[id] = button
	return button


static func add_text(parent: Node, into: Dictionary, id: String, text: String) -> void:
	var label := Label.new()
	label.name = id
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	parent.add_child(label)
	into[id] = label


static func add_action(
	parent: Node, into: Dictionary, id: String, text: String, callback: Callable
) -> void:
	var button := Button.new()
	button.name = id
	button.text = text
	button.pressed.connect(callback)
	parent.add_child(button)
	into[id] = button


static func amount_text(value: int) -> String:
	var negative := value < 0
	var amount := str(value)
	if negative:
		amount = "−" + amount.substr(1)
	var first_digit := 1 if negative else 0
	for index: int in range(amount.length() - 3, first_digit, -3):
		amount = amount.insert(index, ",")
	return amount


static func dictionary(value: Variant) -> Dictionary:
	return value if value is Dictionary else {}


static func is_older(state: Dictionary, previous: Dictionary) -> bool:
	if previous.is_empty():
		return false
	if (
		state.get("view_revision") is int
		and previous.get("view_revision") is int
		and state.view_revision < previous.view_revision
	):
		return true
	var current := dictionary(state.get("current"))
	var old := dictionary(previous.get("current"))
	for key: String in ["simulation_minute", "snapshot_revision"]:
		if current.get(key) is int and old.get(key) is int and current[key] < old[key]:
			return true
	return false


static func packet(state: Dictionary, key: String) -> Dictionary:
	return Contract.envelope(state, key)


static func numbers(value: Dictionary, keys: Array) -> bool:
	for key: String in keys:
		if not value.get(key) is int or value[key] < 0:
			return false
	return true


static func operation(state: Dictionary) -> Dictionary:
	var outer := packet(state, "operations_ui")
	if outer.get("status") != "READY" or outer.get("available") != true:
		return {}
	var value := dictionary(outer.get("snapshot"))
	var daily := dictionary(value.get("daily"))
	var boarding := dictionary(value.get("boarding"))
	if (
		not Contract.enabled(value.get("available"))
		or not value.get("service_ready") is bool
		or not boarding.get("boarding_allowed") is bool
		or not value.get("source") is Dictionary
		or not value.get("cohorts") is Array
		or not value.get("od_pairs") is Array
		or not value.get("satisfaction") is Array
		or not numbers(value, ["in_transit", "simulation_minute", "day_id", "snapshot_revision"])
		or not numbers(
			daily,
			[
				"requested",
				"boarded",
				"unboarded",
				"completed",
				"late_completed",
				"service_minutes",
				"opening_in_transit",
				"closing_in_transit"
			]
		)
		or not daily.get("satisfaction_after") is Array
		or not daily.get("satisfaction_available") is bool
	):
		return {}
	for field: String in ["simulation_minute", "day_id", "snapshot_revision"]:
		if value[field] != outer.observation[field]:
			return {}
	return value


static func summary(state: Dictionary, concise: bool = false) -> String:
	var outer := packet(state, "operations_ui")
	var value := operation(state)
	if value.is_empty():
		if outer.get("status") == "UNAVAILABLE":
			return "운행 자료 없음"
		if (
			outer.get("reason_codes") is Array
			and outer.reason_codes == ["INVALID_OPERATIONS_INPUT"]
		):
			return "운행 자료를 불러오지 못했습니다"
		return "운행 자료를 확인할 수 없습니다" if concise else failure("운행", outer)
	var result := "개통 완료" if value.service_ready else "개통 전"
	result += (
		" · 신규 탑승 가능"
		if value.boarding.boarding_allowed
		else " · " + reasons(value.boarding.get("reason_codes", []), "운행", not concise)
	)
	if concise:
		return result
	return result + "\n이동 중 %d / 당일 완료 %d통행" % [value.in_transit, value.daily.completed]


static func reasons(codes: Variant, target: String, diagnostics: bool = true) -> String:
	var messages := {
		"SERVICE_NOT_READY": "영업 조건 미충족 — 신규 탑승 불가",
		"OUTSIDE_SERVICE_HOURS": "영업시간 외 — 신규 탑승 불가",
		"UNPAID_BALANCE": "미지급금으로 신규 탑승 제한",
		"SERVICE_FUNDS_INSUFFICIENT": "다음 구간 운영비 부족 — 신규 탑승 제한",
		"REPORT_UNAVAILABLE": "마감 보고서 없음",
		"FIRST_VALID_OPERATIONS_REPORT_REQUIRED": "첫 영업 마감 보고가 필요합니다.\n마감 후 공고를 조회할 수 있습니다.",
		"TENDER_SUPPLY_UNAVAILABLE": "공고 자료를 확인할 수 없습니다.\n자료를 다시 확인해 주세요.",
		"STATE_CHANGED": "정보가 변경되었습니다. 확인 후 다시 조회해 주세요",
		"OPERATIONS_NOT_ENABLED": "운행 자료 없음",
		"SATISFACTION_ARITHMETIC_LIMIT": "만족도 산출 오류"
	}
	var result: Array[String] = []
	if codes is Array:
		for code: Variant in codes:
			if code is String:
				var message: String = messages.get(code, target + " 자료를 확인할 수 없습니다")
				result.append(message + " [" + code + "]" if diagnostics else message)
	return " / ".join(result) if not result.is_empty() else target + " 자료를 확인할 수 없습니다"


static func failure(target: String, outer: Dictionary) -> String:
	return target + " 자료를 확인할 수 없습니다\n" + reasons(outer.get("reason_codes", []), target)


static func fraction(value: Variant, available: bool = true) -> String:
	if not available:
		return "만족도 산출 오류"
	if value is Array and value.is_empty():
		return "마감 후 산출"
	if (
		not value is Array
		or value.size() != 2
		or not value[0] is int
		or not value[1] is int
		or value[0] < 0
		or value[1] <= 0
	):
		return "만족도 산출 오류"
	if value[0] % value[1] == 0:
		return "%d점" % (value[0] / value[1])
	return "%d/%d점" % [value[0], value[1]]


static func daily_text(value: Dictionary, closed: bool = false) -> String:
	if not numbers(
		value,
		[
			"requested",
			"boarded",
			"unboarded",
			"completed",
			"late_completed",
			"service_minutes",
			"opening_in_transit",
			"closing_in_transit"
		]
	):
		return "실적 자료를 확인할 수 없습니다"
	return (
		("요청 %d / 탑승 %d / 미탑승 %d / 완료 %d / 늦은 완료 %d통행\n" + "서비스 %d분 · 기초 이동 중 %d / %s 이동 중 %d통행")
		% [
			value.requested,
			value.boarded,
			value.unboarded,
			value.completed,
			value.late_completed,
			value.service_minutes,
			value.opening_in_transit,
			"마감 시점" if closed else "현재",
			value.closing_in_transit
		]
	)


static func prediction_text(value: Dictionary) -> String:
	var current := dictionary(value.get("current"))
	var totals := dictionary(dictionary(current.get("value")).get("totals"))
	if not Contract.enabled(value.get("available")) or totals.is_empty():
		return "예측 · 자료 없음 / 계획 화면에서 예측 계산 (현재 실적과 별도)"
	var data: Dictionary = current.value
	return (
		"S01 현재 예측 · 계획판 %s / 입력판 %s\n기간 [%s, %s) 게임분 · 생성 %s\n예상 완료 %s통행 / 운임 %s (실적 아님)"
		% [
			str(value.get("plan_revision")),
			str(current.get("input_revision")),
			str(data.get("period_start")),
			str(data.get("period_end")),
			str(current.get("generated_minute")),
			str(totals.get("completed")),
			str(totals.get("predicted_fare"))
		]
	)


static func prediction_value(result: Dictionary) -> String:
	var value: Dictionary = result.value
	return (
		(
			"예측 기간 [%d, %d) 게임분 · %d km / 종단 %d 게임분\n"
			+ "요청 %d / 탑승 %d / 완료 %d 통행 · 예상 운임 %d / 운영비 %d (실적 아님) · 생성 게임분 %d"
		)
		% [
			value.period_start,
			value.period_end,
			value.distance_km,
			value.end_to_end_minutes,
			value.totals.requested,
			value.totals.boarded,
			value.totals.completed,
			value.totals.predicted_fare,
			value.totals.operating_cost,
			result.generated_minute
		]
	)


static func reason_text(code: String) -> String:
	if not code.is_empty():
		print("DEV026_REASON ", code)
	return (
		{
			"": "현재 상태를 확인하세요",
			"STATION_COUNT": "서로 다른 역 6~8개가 필요합니다",
			"DUPLICATE_STATION": "이미 선택한 역입니다",
			"DISCONNECTED": "이어지지 않은 역 구간이 있습니다",
			"OUTSIDE_JURISDICTION": "관할에 없는 역입니다",
			"PLAN_LOCKED": "계획이 잠겨 있습니다",
			"NO_UNDO_HISTORY": "되돌릴 이력이 없습니다",
			"UNDO_FAILED": "되돌리기 실패: 상태를 다시 확인하세요",
			"STATE_CHANGED": "계획이 변경됐습니다. 다시 확인하세요",
			"INVALID_SPEED": "배속은 1·2·4만 가능합니다",
			"INVALID_PLAN": "계획 조건을 먼저 확인하세요",
			"INVALID_INPUT": "예측 입력을 확인하세요",
			"STATION_NOT_SELECTED": "선택된 노선 역이 아닙니다",
			"INVALID_INDEX": "이동할 순서를 확인하세요"
		}
		. get(code, "안내 내용을 확인하지 못했습니다. 현재 허용된 행동을 확인하세요")
	)


static func prediction_messages(prediction: Dictionary, previous_valid: bool) -> Dictionary:
	var result := {}
	result.current = (
		"예측: %s · 입력판 %d / 계획판 %d"
		% [
			(
				{
					"NOT_CALCULATED": "미계산",
					"CALCULATING": "계산 중",
					"READY": "계산 완료",
					"FAILED": "계산 실패"
				}
				. get(prediction.prediction_status, prediction.prediction_status)
			),
			prediction.prediction_input_revision,
			prediction.plan_revision
		]
	)
	if prediction.available:
		result.current += "\n" + prediction_value(prediction.current)
	elif prediction.prediction_status == "FAILED":
		result.current += " · 자료 없음: " + reason_text(prediction.reason)
	else:
		result.current += " · 자료 없음 / 예측 계산을 선택하세요"
	result.previous = ""
	if previous_valid:
		result.previous = (
			"이전 입력판 %d (비교용): %s"
			% [prediction.previous.input_revision, prediction_value(prediction.previous)]
		)
	return result
