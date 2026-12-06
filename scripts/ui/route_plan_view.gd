extends RefCounted
## S01 브리핑의 배치와 표시 상태. 역 선택과 명령은 호스트에 위임한다.

const WorkPanel = preload("res://scripts/ui/work_panel.gd")
const WordWrapLabel = preload("res://scripts/ui/word_wrap_label.gd")
const Workspace = preload("res://scripts/ui/stage1_workspace.gd")
const Operations = preload("res://scripts/ui/operations_view.gd")
const MapView = preload("res://scripts/ui/stage1_map.gd")

var labels: Dictionary
var controls: Dictionary
var plan_list: ItemList
var station_reader: MapView.StationNameReader
var candidates: GridContainer
var candidate_disclosure: Button
var previous_disclosure: Button
var edit_actions: HFlowContainer


func build(panel: WorkPanel, fields: Dictionary, buttons: Dictionary, actions: Dictionary) -> void:
	labels = fields
	controls = buttons
	var body := panel.body
	var summary := Workspace.reading_card(body)
	summary.add_theme_constant_override("separation", 3)
	_add_label(summary, "plan_context", "")
	labels.plan_context.theme_type_variation = &"CompactReadingText"
	_add_label(summary, "plan_status", "")
	labels.plan_status.theme_type_variation = &"ClosingHeading"
	var validation := WordWrapLabel.new()
	validation.name = "validation"
	validation.theme_type_variation = &"CompactReadingText"
	summary.add_child(validation)
	validation.content = "계획 확인 중"
	labels.validation = validation

	var proof := Workspace.reading_card(body)
	proof.add_theme_constant_override("separation", 3)
	_add_label(proof, "proof_title", "판단 근거 · 계획 순서")
	labels.proof_title.theme_type_variation = &"ClosingHeading"
	_add_label(proof, "proof_summary", "서로 다른 6~8역의 연결 순서를 확인했습니다.")
	labels.proof_summary.theme_type_variation = &"CompactReadingText"
	_add_label(proof, "connections", "")
	plan_list = ItemList.new()
	plan_list.name = "PlanList"
	plan_list.auto_height = true
	plan_list.add_theme_font_size_override("font_size", 12)
	plan_list.add_theme_constant_override("h_separation", 6)
	plan_list.add_theme_constant_override("v_separation", 4)
	plan_list.item_selected.connect(actions["plan_selected"])
	proof.add_child(plan_list)

	var station := Workspace.reading_card(body)
	_add_label(station, "station_role", "읽는 역")
	labels.station_role.theme_type_variation = &"ClosingHeading"
	station_reader = MapView.StationNameReader.new()
	station_reader.context_valid = actions["read_context"]
	station_reader.station_read.connect(actions["read_station"])
	station.add_child(station_reader)
	_add_label(station, "selection", "선택한 역 없음")
	edit_actions = HFlowContainer.new()
	edit_actions.hide()
	station.add_child(edit_actions)
	Operations.add_action(edit_actions, controls, "add", "계획에 추가", actions["add"])
	controls.add.theme_type_variation = &"PrimaryAction"
	for action: Array in [
		["up", "앞으로"], ["down", "뒤로 순서 이동"], ["remove", "계획에서 제거"], ["undo", "되돌리기"]
	]:
		Operations.add_action(edit_actions, controls, action[0], action[1], actions[action[0]])

	candidate_disclosure = _disclosure(body, "후보역 전체 이름")
	candidates = GridContainer.new()
	candidates.hide()
	body.add_child(candidates)
	candidate_disclosure.toggled.connect(candidates.set_visible)

	var forecast := Workspace.reading_card(body)
	_add_label(forecast, "forecast_title", "노선 예측")
	labels.forecast_title.theme_type_variation = &"ClosingHeading"
	_add_label(forecast, "prediction", "예측: 미계산")
	_add_label(forecast, "forecast_reason", "")
	Operations.add_action(forecast, controls, "predict", "예측 계산", actions["predict"])
	previous_disclosure = _disclosure(forecast, "이전 결과 · 비교용")
	previous_disclosure.hide()
	_add_label(forecast, "previous", "")
	previous_disclosure.toggled.connect(func(open: bool) -> void: labels.previous.visible = open)

	_add_label(body, "feedback", "후보역을 선택해 노선을 편집하세요.")
	var extra_toggle := _disclosure(body, "현재 자금·운영 참고")
	var extra := VBoxContainer.new()
	extra.hide()
	body.add_child(extra)
	extra_toggle.toggled.connect(extra.set_visible)
	_add_label(extra, "funds", "현재 자금 확인 중")
	_add_label(extra, "activity", "당일 운영비 확인 중")
	_add_label(extra, "report", "확정 보고 없음")
	_add_label(extra, "operations_summary", "")

	var footer := VBoxContainer.new()
	footer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	panel.footer.add_child(footer)
	_add_label(footer, "next_context", "")
	var footer_actions := HFlowContainer.new()
	footer.add_child(footer_actions)
	Operations.add_action(footer_actions, controls, "edit_plan", "계획 편집", actions["toggle_editing"])
	Operations.add_action(
		footer_actions, controls, "business_from_plan", "다음 업무 보기", actions["next_work"]
	)
	controls.business_from_plan.theme_type_variation = &"PrimaryAction"
	body.resized.connect(_fit.bind(body))


func _disclosure(parent: Control, title: String) -> Button:
	var button := Button.new()
	button.text = title
	button.toggle_mode = true
	button.custom_minimum_size.y = 32
	parent.add_child(button)
	return button


func _fit(body: Control) -> void:
	var compact := body.size.x <= 370
	candidates.columns = 1 if compact else 2
	plan_list.max_columns = 3 if compact else 6


func _add_label(parent: Control, id: String, text: String) -> void:
	Operations.add_text(parent, labels, id, text)


func set_editing(editing: bool) -> void:
	edit_actions.visible = editing
	controls.edit_plan.text = "읽기 모드" if editing else "계획 편집"
	labels.station_role.text = "편집할 역" if editing else "읽는 역"


func present_brief(state: Dictionary, route: Dictionary, map_valid: bool) -> void:
	labels.plan_context.text = (
		"%s · %d역 · 계획판 %d"
		% [
			"편집 잠금" if route.locked else ("계획 유효" if route.validation.valid else "조건 미충족"),
			route.station_ids.size(),
			route.plan_revision
		]
	)
	if route.locked:
		labels.plan_status.text = "계획 편집이 잠겼습니다"
	elif route.validation.valid:
		labels.plan_status.text = "노선 계획 조건을 충족했습니다"
	else:
		labels.plan_status.text = "다음 업무 전에 계획을 보완하세요"
	if route.validation.valid:
		labels.next_context.text = "다음 업무 · 사업 유형 열람. 응찰·심사 요청은 발생하지 않습니다."
	else:
		labels.next_context.text = "다음 업무 · 계획 검증 조건을 먼저 충족하세요."
	if not route.allowed_actions.edit:
		set_editing(false)
	controls.edit_plan.disabled = not route.allowed_actions.edit
	controls.business_from_plan.disabled = (not route.validation.valid or not map_valid)
	candidate_disclosure.disabled = not map_valid
	candidate_disclosure.text = (
		"후보역 전체 이름 · %d개" % state.stations.size() if map_valid else "후보역 · 자료 없음"
	)
	candidates.visible = map_valid and candidate_disclosure.button_pressed
	labels.proof_summary.visible = map_valid and route.validation.valid
	plan_list.visible = not route.station_ids.is_empty()


func unavailable() -> void:
	plan_list.hide()
	labels.proof_summary.hide()
	labels.plan_context.text = "관측 자료 없음"
	labels.plan_status.text = "현재 계획을 확인할 수 없습니다"
	labels.next_context.text = "다음 업무 · 유효한 계획 자료가 필요합니다."
	labels.validation.content = "계획 자료를 확인하지 못했습니다"
	labels.selection.text = "선택 정보 확인 중"
	labels.connections.text = ""
	set_editing(false)
	candidates.hide()
	candidate_disclosure.disabled = true
	candidate_disclosure.text = "후보역 · 자료 없음"
