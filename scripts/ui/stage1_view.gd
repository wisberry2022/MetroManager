extends MarginContainer
## S01 및 P07 업무 창을 연결한다. 화면은 공급값만 소비한다.

const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
const Session = preload("res://scripts/ui/stage1_session.gd")
const TenderPanel = preload("res://scenes/tender_panel.tscn")
const ConstructionPanel = preload("res://scenes/construction_panel.tscn")
const OperationsPanel = preload("res://scenes/operations_panel.tscn")
const Finance = preload("res://scripts/ui/finance_view.gd")
const FinancePanel = preload("res://scenes/finance_panel.tscn")
const ProposalPanel = preload("res://scenes/proposal_panel.tscn")
const Operations = preload("res://scripts/ui/operations_view.gd")
const MapView = preload("res://scripts/ui/stage1_map.gd")
const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const WorkPanel = preload("res://scripts/ui/work_panel.gd")
const WorkPanelScene = preload("res://scenes/ui/work_panel.tscn")
const SharedTheme = preload("res://assets/ui/metro_manager_theme.tres")

var session: Session
var map_view: MapView
var controls: Dictionary = {}
var candidate_buttons: Dictionary = {}
var station_reader: MapView.StationNameReader
var plan_list: ItemList
var shown: Dictionary = {}
var tender_view: VBoxContainer
var construction_view: VBoxContainer
var operations_view: VBoxContainer
var finance_view: VBoxContainer
var proposal_view: VBoxContainer
var _construction_return: Dictionary = {}
var _proposal_candidates: bool = false
var _screen_history: Array[Dictionary] = []
var _report_return: Dictionary = {}
var _labels: Dictionary = {}
var _sequence: int = 0
var _displayed_revision: int = -1
var _last_usec: int = 0
var _refresh_usec: int = 0
var _selected_id: String = ""
var _candidates: GridContainer
var _list_stops: Array = []
var _focus_feedback: String = ""
var _scroll: ReadingScroll
var _legacy_backdrop: ColorRect
var _plan_window: WorkPanel
var _finance_window: WorkPanel
var _active_window: WorkPanel
var _plan_open: bool = true
var _screen: String = "plan"
var _previous_disclosure: Button

var _focus_sequence: int = 0
var _bound_session: Session
var _scope: String = ""
var _retired: bool = false
var _navigation_generation: int = 0
var _suspended_child: String = ""
var _observation: Dictionary = {}

@onready var _workspace: Control = $Shell/Workspace


func _ready() -> void:
	_bound_session = session
	_scope = session.observation_scope()
	_observation = Contract.inspect(null, _scope, -1)
	for side: String in ["left", "right", "top", "bottom"]:
		add_theme_constant_override("margin_" + side, 12)
	_scroll = $Shell/Reading
	_scroll.resized.connect(_focus_resized)
	var root: VBoxContainer = $Shell/Reading/Content
	var header: VBoxContainer = $Shell/Reading/Content/Header
	header.resized.connect(func() -> void: _workspace.offset_top = header.size.y + 6)
	_label(header, "title", "MetroManager")
	_labels.title.theme_type_variation = &"WindowTitle"
	var hud := HFlowContainer.new()
	header.add_child(hud)
	for action: String in ["pause", "resume"]:
		_button(hud, action, "정지" if action == "pause" else "재개", action)
	for speed: int in [1, 2, 4]:
		_button(hud, "speed%d" % speed, "%d×" % speed, "speed", {"value": speed})
	_label(hud, "clock", "게임 시간 확인 중")
	_labels.clock.theme_type_variation = &"ValueText"
	_label(hud, "asset", "총 자산 — · 자산 평가 자료 미공급")
	_labels.asset.theme_type_variation = &"StatusText"
	var reading := HFlowContainer.new()
	header.add_child(reading)
	Operations.add_action(reading, controls, "open_plan", "노선 계획", _toggle_plan)
	var navigation := Button.new()
	navigation.name = "OpenTenders"
	navigation.text = "공공입찰 목록 열기"
	navigation.pressed.connect(_open_tenders)
	reading.add_child(navigation)
	controls["open_tenders"] = navigation
	for screen: String in ["operations", "finance"]:
		var caption := "운영 현황" if screen == "operations" else "재무·보고"
		var action := _open_reading.bind(screen) if screen == "operations" else _toggle_finance
		Operations.add_action(reading, controls, "open_" + screen, caption, action)
	Operations.add_action(reading, controls, "open_proposals", "회사 제안", _open_proposals)
	map_view = MapView.new()
	map_view.use_station_reading = true
	map_view.theme = SharedTheme
	map_view.station_read_requested.connect(_read_station)
	_workspace.add_child(map_view)
	map_view.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	map_view.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_legacy_backdrop = ColorRect.new()
	_legacy_backdrop.color = Color("#243246")
	_legacy_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_workspace.add_child(_legacy_backdrop)
	_legacy_backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	proposal_view = ProposalPanel.instantiate()
	root.add_child(proposal_view)
	proposal_view.hide()
	proposal_view.bind_session(session)
	proposal_view.command_requested.connect(_proposal_requested)
	proposal_view.construction_requested.connect(_open_construction)
	proposal_view.exit_requested.connect(_return_reading)
	proposal_view.refresh_requested.connect(
		func() -> void:
			if _binding_valid():
				present(_session_observation())
	)
	proposal_view.focus_region_requested.connect(_ensure_focus_region)
	tender_view = TenderPanel.instantiate()
	tender_view.visible = false
	tender_view.bid_requested.connect(_bid_requested)
	tender_view.refresh_requested.connect(_refresh_tenders)
	tender_view.exit_requested.connect(_close_tenders)
	tender_view.construction_requested.connect(_open_construction)
	root.add_child(tender_view)
	construction_view = ConstructionPanel.instantiate()
	construction_view.hide()
	construction_view.command_requested.connect(_construction_requested)
	construction_view.refresh_requested.connect(_refresh_construction)
	construction_view.exit_requested.connect(_close_construction)
	construction_view.focus_region_requested.connect(_ensure_focus_region)
	root.add_child(construction_view)
	operations_view = OperationsPanel.instantiate()
	finance_view = FinancePanel.instantiate()
	_plan_window = _make_window("PlanWindow", _toggle_plan)
	_finance_window = _make_window("FinanceWindow", _return_reading)
	root.add_child(operations_view)
	_finance_window.body.add_child(finance_view)
	for panel: VBoxContainer in [operations_view, finance_view]:
		panel.hide()
		panel.exit_requested.connect(_return_reading)
		panel.focus_region_requested.connect(_ensure_focus_region)
	operations_view.finance_requested.connect(_open_reading.bind("finance"))
	finance_view.report_requested.connect(_select_report)
	finance_view.query_requested.connect(_query_business)
	finance_view.refresh_requested.connect(_refresh_finance)
	var right := _plan_window.body
	_label(right, "candidates_title", "후보역 · 읽을 역을 선택하세요")
	_candidates = GridContainer.new()
	_candidates.columns = 2
	right.add_child(_candidates)
	station_reader = MapView.StationNameReader.new()
	station_reader.context_valid = _station_reading_context
	station_reader.station_read.connect(_read_station.bind(false))
	right.add_child(station_reader)
	_label(right, "selection", "선택한 역 없음")
	plan_list = ItemList.new()
	plan_list.name = "PlanList"
	plan_list.custom_minimum_size.y = 125
	plan_list.auto_width = false
	plan_list.item_selected.connect(_plan_selected)
	right.add_child(plan_list)
	var edit := HFlowContainer.new()
	right.add_child(edit)
	Operations.add_action(_plan_window.footer, controls, "add", "계획에 추가", _add_station)
	_plan_window.footer.move_child(controls.add, 0)
	controls.add.theme_type_variation = &"PrimaryAction"
	_button(edit, "up", "위로", "reorder", {"direction": -1})
	_button(edit, "down", "아래로", "reorder", {"direction": 1})
	_button(edit, "remove", "제거", "remove")
	_button(edit, "undo", "되돌리기", "undo")
	_button(edit, "predict", "예측 계산", "predict")
	_label(right, "validation", "계획 확인 중")
	_label(right, "connections", "")
	_label(right, "prediction", "예측: 미계산")
	_previous_disclosure = Button.new()
	_previous_disclosure.text = "이전 예측"
	_previous_disclosure.toggle_mode = true
	_previous_disclosure.hide()
	right.add_child(_previous_disclosure)
	_label(right, "previous", "")
	_previous_disclosure.toggled.connect(func(open: bool) -> void: _labels.previous.visible = open)
	_label(right, "funds", "현재 자금 확인 중")
	_label(right, "activity", "당일 운영비 확인 중")
	_label(right, "report", "확정 보고 없음")
	_label(right, "feedback", "후보역을 선택해 노선을 편집하세요.")
	_label(right, "operations_summary", "")
	_labels.validation.theme_type_variation = &"StatusText"
	_plan_window.geometry_changed.connect(
		func() -> void: _candidates.columns = 1 if _plan_window.size.x < 390 else 2
	)
	operations_view.bind_session(session)
	finance_view.bind_session(session)
	_labels.title.focus_mode = Control.FOCUS_ALL
	session.enable_tender_ui()
	session.enable_construction_ui()
	_last_usec = Time.get_ticks_usec()
	_show_reading("plan")
	# 첫 레이아웃 이후의 실제 작업 영역에서 기본 창을 배치한다.
	_workspace.resized.connect(_fit_map_input)


func _make_window(name_value: String, on_close: Callable) -> WorkPanel:
	var window: WorkPanel = WorkPanelScene.instantiate()
	window.name = name_value
	_workspace.add_child(window)
	window.hide()
	window.close_requested.connect(on_close)
	window.geometry_changed.connect(_fit_map_input)
	return window


func _session_observation() -> Dictionary:
	# 별도 Session이 제공하는 기존 관측은 snapshot() 재정의를 따른다.
	return session.view_snapshot() if session.get_script() == Session else session.snapshot()


func _process(_delta: float) -> void:
	if not _binding_valid():
		present(null)
		return
	var now := Time.get_ticks_usec()
	session.advance_usec(maxi(0, now - _last_usec))
	_refresh_usec += now - _last_usec
	_last_usec = now
	if _refresh_usec >= 200000:
		_refresh_usec = 0
		present(_session_observation())


func _button(
	parent: Node, id: String, text: String, action: String, payload: Dictionary = {}
) -> void:
	Operations.add_action(parent, controls, id, text, _act.bind(action, payload))


func _label(parent: Node, id: String, text: String) -> void:
	Operations.add_text(parent, _labels, id, text)


func _station_reading_context() -> bool:
	return (
		_binding_valid()
		and _plan_window.visible
		and _active_window == _plan_window
		and _observation.regions.map
		and _observation.regions.plan
	)


func _read_station(id: String, on_map: bool) -> void:
	if not _binding_valid() or not _observation.regions.map or not _observation.regions.plan:
		return
	if not _plan_window.visible or not candidate_buttons.has(id):
		return
	if on_map and not map_view.marker_accessible(id):
		return
	if not on_map and not _station_reading_context():
		return
	station_reader.read_station(id)
	_focus_station(id)


func _add_station() -> void:
	if _station_reading_context() and candidate_buttons.has(_selected_id):
		_act("select", {"station_id": _selected_id})


func _plan_selected(index: int) -> void:
	if not _binding_valid() or not _observation.regions.map or not _observation.regions.plan:
		return
	if index >= 0 and index < shown.plan.station_ids.size():
		_read_station(shown.plan.station_ids[index], false)


func _focus_station(id: String) -> void:
	if not _binding_valid() or not _observation.regions.map:
		return
	_selected_id = id
	_focus_feedback = "정보 선택: %s · 노선 변경 없음 · 계획판 %d" % [id, shown.plan.plan_revision]
	# 렌더한 관측을 유지한다. 부분 자료를 명령 callback의 재조회로 우회하지 않는다.
	present(shown)
	plan_list.ensure_current_is_visible()
	print("W07_FOCUS ", JSON.stringify({"station_id": id, "command_dispatched": false}))


func _act(action: String, payload: Dictionary = {}) -> void:
	if not _binding_valid() or not Contract.action_allowed(shown, _observation.regions, action):
		return
	if action == "speed" and payload.get("value") not in shown.allowed_actions.speed:
		return
	if action in ["select", "remove", "reorder", "undo", "predict"] and not _plan_window.visible:
		return
	_focus_feedback = ""
	_sequence += 1
	var command := payload.duplicate(true)
	command.merge({"command_id": "ui-%d-%d" % [get_instance_id(), _sequence], "action": action})
	if action in ["select", "remove", "reorder", "undo", "predict"]:
		command.expected_plan_revision = shown.plan.plan_revision
	if action in ["remove", "reorder"]:
		if _selected_id not in shown.plan.station_ids:
			return
		command.station_id = _selected_id
	if action == "reorder":
		command.from = shown.plan.station_ids.find(_selected_id)
		command.to = command.from + command.direction
	var result := session.dispatch(command)
	print("W07_COMMAND ", JSON.stringify(result))
	present(_session_observation())


func present(state: Variant) -> bool:
	var check := Contract.inspect(state, _scope, _displayed_revision)
	if not _binding_valid():
		check = Contract.inspect(null, _scope, _displayed_revision)
	if (
		check.discard_observation
		or (check.global_current_valid and Operations.is_older(state, shown))
	):
		print("DEV026_DISCARD ", check.diagnostic)
		return false
	_observation = check
	shown = state.duplicate(true) if check.global_current_valid else {}
	if check.global_current_valid:
		_displayed_revision = maxi(_displayed_revision, state.view_revision)
	var region: Dictionary = check.regions
	var owner := get_viewport().gui_get_focus_owner()
	var owned_focus := owner != null and is_ancestor_of(owner)
	_render_clock(region.clock)
	_render_children(region)
	if region.plan:
		_render_plan(shown)
	else:
		map_view.clear_observation()
		station_reader.clear()
		_list_stops = []
		plan_list.clear()
		_labels.validation.text = "계획 자료를 확인하지 못했습니다"
		_labels.selection.text = "선택 정보 확인 중"
		_labels.connections.text = ""
		_disable_plan()
	var finance_text := Finance.summary_text(shown, region)
	for key: String in finance_text:
		_labels[key].text = finance_text[key]
	if region.prediction:
		var text := Operations.prediction_messages(shown.prediction, region.previous)
		_labels.prediction.text = text.current
		_labels.previous.text = text.previous
	else:
		_labels.prediction.text = "예측을 확인하지 못했습니다 · 자료 없음"
		_labels.previous.text = ""
	if region.previous:
		var previous: Dictionary = shown.prediction.previous
		_labels.previous.text = (
			"이전 입력판 %d (비교용): %s" % [previous.input_revision, Operations.prediction_value(previous)]
		)
	_previous_disclosure.visible = region.previous
	_labels.previous.visible = region.previous and _previous_disclosure.button_pressed
	if not region.previous:
		_previous_disclosure.set_pressed_no_signal(false)
	_render_result(region.command)
	_fit_map_input()
	if owned_focus and not Contract.focus_valid(owner):
		var fallback := _fallback(_reading_context().screen)
		if fallback != null:
			fallback.grab_focus()
	return check.global_current_valid


func _render_plan(state: Dictionary) -> void:
	var route: Dictionary = state.plan.duplicate(true)
	route.allowed_actions = {
		"edit": Contract.action_allowed(state, _observation.regions, "select"),
		"undo": Contract.action_allowed(state, _observation.regions, "undo")
	}
	var names := station_reader.present(state, _observation.regions.map)
	if _observation.regions.map:
		map_view.sync_candidate_buttons(_candidates, candidate_buttons, state.stations)
		if not _selected_id.is_empty() and not candidate_buttons.has(_selected_id):
			_selected_id = ""
		var map_state := state.duplicate()
		map_state.plan = route
		map_view.present(map_state, _selected_id, names)
	else:
		map_view.clear_observation()
	if _list_stops != route.station_ids:
		_list_stops = route.station_ids.duplicate()
		plan_list.clear()
		for id: String in route.station_ids:
			plan_list.add_item(id)
	for index: int in route.station_ids.size():
		var id: String = route.station_ids[index]
		var title := "%d. %s" % [index + 1, Contract.station_title(id, names)]
		if plan_list.get_item_text(index) != title:
			plan_list.set_item_text(index, title)
		if id == _selected_id and not plan_list.is_selected(index):
			plan_list.select(index)
	var selected: int = route.station_ids.find(_selected_id)
	if selected < 0 and not plan_list.get_selected_items().is_empty():
		plan_list.deselect_all()
	controls.add.disabled = (
		not route.allowed_actions.edit or not candidate_buttons.has(_selected_id) or selected >= 0
	)
	controls.up.disabled = not route.allowed_actions.edit or selected <= 0
	controls.down.disabled = (
		not route.allowed_actions.edit or selected < 0 or selected >= route.station_ids.size() - 1
	)
	controls.remove.disabled = not route.allowed_actions.edit or selected < 0
	controls.undo.disabled = not route.allowed_actions.undo
	controls.predict.disabled = not Contract.action_allowed(state, _observation.regions, "predict")
	MapView.present_candidate_names(
		candidate_buttons, names, _observation.regions.map, _selected_id
	)
	var text := MapView.plan_text(state, route, _selected_id, _observation.regions.map)
	for key: String in text:
		_labels[key].text = text[key]


func reset_observation() -> void:
	# 같은 Session의 표시만 갱신한다. 관측 하한/자식 이력을 되감지 않는다.
	_focus_feedback = ""
	_last_usec = Time.get_ticks_usec()
	present(_session_observation() if _binding_valid() else null)


func _open_tenders() -> void:
	if not _binding_valid() or not _observation.regions.tender_ui:
		return
	tender_view.controls.exit.text = (
		"재무·보고로 돌아가기" if not _report_return.is_empty() else "S01 노선 계획으로"
	)
	_show_reading("tenders")
	tender_view.controls.refresh.grab_focus()


func _close_tenders() -> void:
	if not _binding_valid():
		return
	if not _report_return.is_empty():
		var previous := _report_return
		_report_return = {}
		_proposal_candidates = false
		_restore_reading(previous)
		return
	_show_reading("plan")
	controls.open_tenders.grab_focus()
	_ensure_focus_region(controls.open_tenders)


func _open_proposals() -> void:
	if not _binding_valid() or not proposal_view.available or proposal_view.visible:
		return
	if not _report_return.is_empty():
		if not _proposal_candidates:
			return
		_screen_history.append(_report_return)
		_report_return = {}
		_proposal_candidates = false
	else:
		_screen_history.append(_reading_context())
	_show_reading("proposal")
	proposal_view.controls["P-A"].grab_focus()
	_ensure_focus_region(proposal_view.controls["P-A"])


func _proposal_requested(command: Dictionary) -> void:
	if not _binding_valid() or not proposal_view.visible or not proposal_view.available:
		return
	var result := session.request_proposal(command)
	present(_session_observation())
	proposal_view.show_result(result)


func _bid_requested(id: String, tender_id: String, confirmed: Dictionary) -> void:
	if not _binding_valid() or not tender_view.visible or not _observation.regions.tender_ui:
		return
	session.request_bid(id, tender_id, confirmed)
	present(_session_observation())


func _refresh_tenders() -> void:
	if not _binding_valid() or not tender_view.visible or not _observation.regions.tender_ui:
		return
	session.refresh_tenders()
	present(_session_observation())


func _open_construction(project_id: String) -> void:
	if not _binding_valid() or not _observation.regions.construction_ui:
		return
	_construction_return = _reading_context()
	construction_view.select_project(project_id)
	_show_reading("construction")
	construction_view.controls.back.text = (
		"회사 제안으로 돌아가기" if _construction_return.screen == "proposal" else "입찰로 돌아가기"
	)
	construction_view.controls.back.grab_focus()


func _close_construction() -> void:
	if not _binding_valid():
		return
	if _construction_return.get("screen") == "proposal":
		_restore_reading(_construction_return)
	else:
		_show_reading("tenders")
		tender_view.controls.construction.grab_focus()
		_ensure_focus_region(tender_view.controls.construction)


func _construction_requested(id: String, action: String, confirmed: Dictionary) -> void:
	var panel := construction_view
	if not _binding_valid() or not panel.visible or not _observation.regions.construction_ui:
		return
	session.request_construction(id, action, confirmed)
	present(_session_observation())


func _refresh_construction() -> void:
	if (
		not _binding_valid()
		or not construction_view.visible
		or not _observation.regions.construction_ui
	):
		return
	session.refresh_construction()
	present(_session_observation())
	_focus_resized()


func _focus_resized() -> void:
	if not _binding_valid():
		return
	if construction_view != null and construction_view.visible:
		_scroll.follow_focus = true
		var region: Control = construction_view.focus_region()
		if region != null:
			_ensure_focus_region(region)


func _ensure_focus_region(region: Control) -> void:
	# 레이아웃 반영 후에도 같은 대상에 포커스가 있을 때만 스크롤한다.
	if not _binding_valid():
		return
	var scroll := _reading_scroll(_screen)
	var generation := _navigation_generation
	var reading_generation := scroll.reading_generation
	await get_tree().process_frame
	var reading_changed := reading_generation != scroll.reading_generation
	if not _binding_valid() or generation != _navigation_generation or reading_changed:
		return
	if (
		not is_instance_valid(region)
		or not region.is_visible_in_tree()
		or scroll != _reading_scroll(_screen)
		or not scroll.is_ancestor_of(region)
	):
		return
	if not scroll.follow_focus and _screen in ["construction", "proposal", "plan", "finance"]:
		return
	var owner := get_viewport().gui_get_focus_owner()
	if owner != null and (owner == region or region.is_ancestor_of(owner)):
		scroll.ensure_control_visible(region)
		await get_tree().process_frame
		if not _binding_valid() or generation != _navigation_generation:
			return
		if not is_instance_valid(region) or get_viewport().gui_get_focus_owner() != owner:
			return
		_focus_sequence += 1
		scroll.log_focus(_focus_sequence, session, owner, region)


## 보조 검수 호스트의 기존 진입점.
static func read_construction_key(
	scroll: ScrollContainer, panel: Control, event: InputEvent
) -> bool:
	return ReadingScroll.read_key(scroll, panel, event)


func _input(event: InputEvent) -> void:
	if not _binding_valid() or ReadingScroll.is_wheel(event):
		return
	if event is InputEventMouseButton and event.pressed:
		_activate_at(event.position)
	var proposal := proposal_view
	if proposal.visible and event is InputEventKey and event.pressed and event.keycode == KEY_TAB:
		var buttons: Array = proposal.controls.values() + proposal.station_buttons.values()
		buttons.append_array(proposal.map_view.markers.values())
		for button: BaseButton in buttons:
			button.focus_mode = Control.FOCUS_NONE if button.disabled else Control.FOCUS_ALL
		var list: ItemList = proposal.plan_list
		list.focus_mode = Control.FOCUS_ALL if list.item_count > 0 else Control.FOCUS_NONE
	# 읽기 키는 ScrollContainer보다 먼저 처리하고 Tab/마우스는 포커스 추적만 복구한다.
	var panel: Control = _active_window
	if panel == null:
		match _screen:
			"construction":
				panel = construction_view
			"operations":
				panel = operations_view
			"proposal":
				panel = proposal_view
	if panel == null:
		return
	var scroll := _reading_scroll(_screen)
	var before := scroll.scroll_vertical
	if read_construction_key(scroll, panel, event):
		if scroll.scroll_vertical != before:
			scroll.mark_reading_move()
		get_viewport().set_input_as_handled()


func _unhandled_key_input(event: InputEvent) -> void:
	if not _binding_valid() or _active_window == null:
		return
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		if (
			_active_window.settings.get_popup().visible
			or station_reader.picker.get_popup().visible
			or finance_view.controls.day.get_popup().visible
		):
			return
		get_viewport().set_input_as_handled()
		_active_window.close_requested.emit()


func _activate_at(point: Vector2) -> void:
	var hit := WorkPanel.window_at(_workspace, point) as WorkPanel
	if hit != null and hit != _active_window:
		_activate_window(hit)


func _activate_window(window: WorkPanel) -> void:
	_active_window = window
	for item: WorkPanel in [_plan_window, _finance_window]:
		item.set_tab_active(item == window)
	if window != null and window.get_index() != _workspace.get_child_count() - 1:
		_workspace.move_child(window, -1)
	if window != _plan_window:
		station_reader.cancel_open_picker()
	if window != _finance_window:
		finance_view.cancel_day_menu()
	_fit_map_input()


func _fit_map_input() -> void:
	if _plan_window == null or _finance_window == null:
		return
	map_view.set_reading_coverage(_active_window == _plan_window, [_plan_window, _finance_window])


func _toggle_plan() -> void:
	if not _binding_valid() or _screen not in ["plan", "finance"]:
		return
	_plan_open = not _plan_open
	_navigation_generation += 1
	if _plan_open:
		_plan_window.open_window("노선 계획 · S01", 454, true)
		_activate_window(_plan_window)
		_plan_window.close_button.grab_focus()
	else:
		_plan_window.hide()
		var next := _finance_window if _finance_window.visible else null
		_activate_window(next)
		controls.open_plan.grab_focus()
	_update_workbar()


func _toggle_finance() -> void:
	if _screen == "finance":
		_return_reading()
	else:
		_open_reading("finance")


func _update_workbar() -> void:
	controls.open_plan.text = "노선 계획 · 열림" if _plan_window.visible else "노선 계획"
	controls.open_finance.text = "재무·보고 · 열림" if _finance_window.visible else "재무·보고"


func _reading_scroll(screen: String) -> ReadingScroll:
	if screen == "finance" and _active_window != _plan_window:
		return _finance_window.scroll
	if screen == "plan" or (screen == "finance" and _active_window == _plan_window):
		return _plan_window.scroll
	return _scroll


func _reading_context() -> Dictionary:
	return {
		"scope": _scope,
		"screen": _screen,
		"focus": get_viewport().gui_get_focus_owner(),
		"scroll": _reading_scroll(_screen).scroll_vertical,
		"proposal": proposal_view.reading_context(),
		"report": finance_view.reading_context() if _screen == "finance" else {}
	}


func _show_reading(screen: String) -> void:
	if not _binding_valid():
		return
	_navigation_generation += 1
	_screen = screen
	_suspended_child = ""
	var common := screen in ["plan", "finance"]
	_legacy_backdrop.visible = not common
	_scroll.mouse_filter = Control.MOUSE_FILTER_IGNORE if common else Control.MOUSE_FILTER_STOP
	if common:
		_scroll.scroll_vertical = 0
	_plan_window.visible = common and _plan_open
	_finance_window.visible = screen == "finance"
	if _plan_window.visible:
		_plan_window.open_window("노선 계획 · S01", 454, true)
	if _finance_window.visible:
		_finance_window.open_window("재무·보고 · P07", 548, false)
	var active: WorkPanel = null
	if _finance_window.visible:
		active = _finance_window
	elif _plan_window.visible:
		active = _plan_window
	_activate_window(active)
	tender_view.visible = screen == "tenders"
	construction_view.visible = screen == "construction"
	operations_view.visible = screen == "operations"
	finance_view.visible = screen == "finance"
	proposal_view.visible = screen == "proposal"
	controls.open_plan.visible = common
	controls.open_proposals.visible = (
		screen == "plan" or (screen == "tenders" and _proposal_candidates)
	)
	controls.open_tenders.visible = screen == "plan"
	_reading_scroll(screen).follow_focus = true
	_update_workbar()
	present(_session_observation())


func _open_reading(screen: String) -> void:
	if not _binding_valid() or not _observation.regions.get(screen + "_ui", false):
		return
	if _screen == screen:
		return
	_screen_history.append(_reading_context())
	_show_reading(screen)
	var target: Control = (
		operations_view.controls.finance if screen == "operations" else finance_view.controls.first
	)
	if not Contract.focus_valid(target):
		target = _fallback(screen)
	if target == null:
		return
	target.grab_focus()
	_ensure_focus_region(target)


func _return_reading() -> void:
	if not _binding_valid():
		return
	if _screen_history.is_empty():
		if _screen != "plan":
			_show_reading("plan")
		return
	_restore_reading(_screen_history.pop_back())


func _restore_reading(context: Dictionary) -> void:
	if not _binding_valid() or context.get("scope") != _scope:
		return
	if context.screen == "proposal":
		proposal_view.restore_context(context.get("proposal", {}))
	_show_reading(context.screen)
	var scroll := _reading_scroll(context.screen)
	var same_report: bool = (
		context.screen != "finance" or finance_view.restore_context(context.get("report", {}))
	)
	var generation := _navigation_generation
	var owner := get_viewport().gui_get_focus_owner()
	var reading_generation := scroll.reading_generation
	await get_tree().process_frame
	await get_tree().process_frame
	if not _binding_valid() or generation != _navigation_generation:
		return
	# 실제 읽기 이동 이후에는 오래된 저장 복원을 적용하지 않는다.
	if reading_generation != scroll.reading_generation:
		return
	if _screen != context.screen or get_viewport().gui_get_focus_owner() != owner:
		return
	var target: Variant = context.focus
	if not same_report or not Contract.focus_valid(target):
		target = _fallback(context.screen)
	if target != null and is_ancestor_of(target):
		target.grab_focus()
	if same_report:
		scroll.follow_focus = false
		scroll.scroll_vertical = context.scroll


func _select_report(day: int) -> void:
	if not finance_view.day_allowed(day):
		return
	if not _binding_valid() or not finance_view.visible or not _observation.regions.finance_ui:
		return
	var result := session.select_finance_report(day)
	present(_session_observation())
	finance_view.show_result(result)
	_log_reading("REPORT", result)


func _refresh_finance() -> void:
	if not _binding_valid() or not finance_view.visible or not _observation.regions.finance_ui:
		return
	present(_session_observation())
	finance_view.show_result({"accepted": true})
	_log_reading("REFRESH", {})


func _query_business(confirmed: Dictionary) -> void:
	if not _binding_valid() or not finance_view.visible or _active_window != _finance_window:
		return
	if not finance_view.confirmation_current(confirmed):
		finance_view.labels.feedback.text = "표시한 보고와 현재 허용 행동을 다시 확인해 주세요"
		return
	var result := session.query_next_business(confirmed)
	present(_session_observation())
	finance_view.show_result(result)
	_log_reading("QUERY", result)
	if result.get("accepted", false):
		_report_return = _reading_context()
		_proposal_candidates = result.get("proposals", {}).get("available", false)
		tender_view.page = "P01"
		_open_tenders()


func _log_reading(action: String, result: Dictionary) -> void:
	var record := {
		"action": action,
		"result": result,
		"fixture": session.fixture_label,
		"minute": session.pipeline.clock.minute,
		"view_revision": session.revision,
		"report": shown.finance_ui.report,
		"funds": shown.finance_ui.current_funds
	}
	print("DEV023_UI ", JSON.stringify(record))


## 새 Session에는 호스트와 전체 자식을 새로 만든다. 기존 인스턴스를 재바인딩하지 않는다.
static func replace_session(previous: Control, next: Session) -> Control:
	var parent := previous.get_parent()
	var index := previous.get_index()
	var vertical := previous.size_flags_vertical
	previous.retire()
	parent.remove_child(previous)
	previous.queue_free()
	var replacement: Control = load("res://scenes/stage1.tscn").instantiate()
	replacement.session = next
	replacement.size_flags_vertical = vertical
	parent.add_child(replacement)
	parent.move_child(replacement, index)
	return replacement


func retire() -> void:
	_retired = true
	_navigation_generation += 1
	set_process(false)
	set_process_input(false)
	set_process_unhandled_key_input(false)
	hide()
	for panel: Node in [
		map_view, tender_view, construction_view, operations_view, finance_view, proposal_view
	]:
		for entry: Dictionary in panel.get_signal_list():
			for connection: Dictionary in panel.get_signal_connection_list(entry.name):
				if connection.callable.get_object() == self:
					panel.disconnect(entry.name, connection.callable)


func _binding_valid() -> bool:
	return (
		not _retired
		and is_inside_tree()
		and not is_queued_for_deletion()
		and _bound_session != null
		and session == _bound_session
	)


func _render_clock(valid: bool) -> void:
	var fixture: Variant = shown.get("fixture_label", "")
	_labels.title.text = "MetroManager"
	if fixture is String and not fixture.is_empty():
		_labels.title.text += " · 검증 전용: " + fixture
	_labels.clock.text = "게임 시간 확인 중 · 자료 없음"
	if valid:
		var clock: Dictionary = shown.clock
		_labels.clock.text = (
			"게임일 %d %02d:%02d · %s · %d×"
			% [
				clock.day_id,
				(clock.simulation_minute / 60) % 24,
				clock.simulation_minute % 60,
				"일시정지" if clock.paused else "진행 중",
				clock.speed
			]
		)
	for action: String in ["pause", "resume"]:
		controls[action].disabled = not Contract.action_allowed(shown, _observation.regions, action)
	for speed: int in [1, 2, 4]:
		var enabled := Contract.action_allowed(shown, _observation.regions, "speed")
		controls["speed%d" % speed].disabled = (
			not enabled or speed not in shown.allowed_actions.speed
		)
		controls["speed%d" % speed].text = (
			("[%d×]" if valid and shown.clock.speed == speed else "%d×") % speed
		)


func _render_children(region: Dictionary) -> void:
	for entry: Array in [["tender_ui", tender_view], ["construction_ui", construction_view]]:
		var panel: Control = entry[1]
		if region[entry[0]]:
			panel.process_mode = Node.PROCESS_MODE_INHERIT
			panel.mouse_filter = Control.MOUSE_FILTER_STOP
			panel.present(shown[entry[0]])
			if _suspended_child == entry[0]:
				panel.show()
				_suspended_child = ""
		else:
			# 이전 자식의 입력·표시는 정상 공급 복귀까지 숨긴다.
			if panel.visible:
				_suspended_child = entry[0]
			panel.hide()
			panel.process_mode = Node.PROCESS_MODE_DISABLED
			panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	controls.open_tenders.disabled = not region.tender_ui
	controls.open_operations.disabled = not region.operations_ui
	controls.open_finance.disabled = not region.finance_ui
	proposal_view.present(shown)
	controls.open_proposals.disabled = not proposal_view.available
	operations_view.present(shown)
	finance_view.present(shown)
	_labels.operations_summary.text = "운행 흐름(대표 표시)\n" + Operations.summary(shown)


func _disable_plan() -> void:
	for id: String in ["add", "up", "down", "remove", "undo", "predict"]:
		controls[id].disabled = true
	for button: Button in candidate_buttons.values():
		button.disabled = true
		button.tooltip_text = ""


func _render_result(valid: bool) -> void:
	_labels.feedback.text = "현재 상태와 허용된 행동을 확인하세요"
	if valid:
		var result: Dictionary = shown.command_result
		if not result.is_empty():
			_labels.feedback.text = (
				"당시 요청 %s: %s · %s · 게임분 %d"
				% [
					result.command_id,
					"처리됨" if result.accepted else "처리되지 않음",
					Operations.reason_text(result.get("reason", "")),
					result.effective_at
				]
			)
	if not _focus_feedback.is_empty() and _observation.regions.plan and _observation.regions.map:
		_labels.feedback.text = _focus_feedback


func _fallback(screen: String) -> Control:
	var options: Array
	match screen:
		"operations":
			options = [operations_view.controls.back, operations_view.labels.title]
		"finance":
			options = [
				finance_view.controls.day, finance_view.controls.refresh, finance_view.labels.title
			]
		"proposal":
			var panel: Control = proposal_view
			options = [panel.controls["P-A"], panel.controls.back, panel.labels.title]
		"tenders":
			options = [tender_view.controls.refresh, _labels.title]
		"construction":
			options = [construction_view.controls.back, _labels.title]
		_:
			options = [plan_list] if _observation.regions.plan and plan_list.item_count > 0 else []
			options.append_array(candidate_buttons.values())
			options.append(_labels.title)
			options.append(controls.open_plan)
	return Contract.focus_fallback(self, options)
