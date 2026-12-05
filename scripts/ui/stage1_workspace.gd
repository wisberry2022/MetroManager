extends RefCounted
## 공통 업무줄, 창 표시 순서 및 읽기 전용 회사 정보를 조립한다.

const WorkPanel = preload("res://scripts/ui/work_panel.gd")
const WorkPanelScene = preload("res://scenes/ui/work_panel.tscn")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const Finance = preload("res://scripts/ui/finance_view.gd")
const Operations = preload("res://scripts/ui/operations_view.gd")

const WORK_NAMES := {"plan": "노선 계획", "business": "사업 관리", "company": "회사 정보", "finance": "재무/보고"}
const WINDOW_TITLES := {
	"plan": "노선 계획 · S01",
	"business": "사업 관리",
	"company": "회사 정보",
	"finance": "재무·보고 · P07",
	"assets": "총자산 도움말"
}
const PAGE_TITLES := {
	"business": "사업 유형",
	"tenders": "공공입찰",
	"proposal": "회사 제안",
	"construction": "공사·검증 · P05",
	"operations": "운영 · P06"
}

var panels: Dictionary[String, WorkPanel] = {}
var buttons: Dictionary[String, Button] = {}
var business_page := "business"
var chooser: GridContainer
var _root: Control
var _description: Label
var _openers: Dictionary[String, Control] = {}
var _finance_labels: Array[Label] = []
var _funds_labels: Array[Label] = []


func setup(root: Control) -> void:
	_root = root


func build_header(
	header: Control, controls: Dictionary, labels: Dictionary, toggle: Callable, act: Callable
) -> void:
	_make_workbar(header, toggle)
	for key: String in buttons:
		controls["open_" + key] = buttons[key]
	var hud := HFlowContainer.new()
	hud.custom_minimum_size.y = 60
	header.add_child(hud)
	Operations.add_text(hud, labels, "title", "MetroManager")
	for action: String in ["pause", "resume"]:
		var text := "정지" if action == "pause" else "재개"
		Operations.add_action(hud, controls, action, text, act.bind(action))
	for speed: int in [1, 2, 4]:
		Operations.add_action(
			hud, controls, "speed%d" % speed, "%d×" % speed, act.bind("speed", {"value": speed})
		)
	Operations.add_text(hud, labels, "clock", "게임 시간 확인 중")
	Operations.add_text(hud, labels, "asset", "총 자산 — · 자산 평가 자료 미공급")
	for key: String in ["title", "clock", "asset"]:
		labels[key].theme_type_variation = &"HudText"
	for key: String in ["pause", "resume", "speed1", "speed2", "speed4"]:
		controls[key].theme_type_variation = &"WorkbarButton"
	Operations.add_action(hud, controls, "open_assets", "?", toggle.bind("assets"))
	controls.open_assets.custom_minimum_size = Vector2(32, 32)
	controls.open_assets.theme_type_variation = &"WorkbarButton"
	controls.open_assets.tooltip_text = "총자산과 현재 자금 도움말"
	controls.open_assets.accessibility_name = controls.open_assets.tooltip_text


func _make_workbar(parent: Control, toggle: Callable) -> void:
	var bar := HBoxContainer.new()
	bar.custom_minimum_size.y = 48
	parent.add_child(bar)
	_description = Label.new()
	_description.theme_type_variation = &"WorkbarHint"
	_description.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_description.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	for key: String in WORK_NAMES:
		var button := Button.new()
		button.name = key.capitalize() + "Work"
		button.custom_minimum_size = Vector2(42, 38)
		button.size_flags_vertical = Control.SIZE_SHRINK_CENTER
		button.theme_type_variation = &"WorkbarButton"
		button.toggle_mode = true
		button.pressed.connect(toggle.bind(key))
		bar.add_child(button)
		buttons[key] = button
		var icon := WorkIcon.new()
		icon.kind = key
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(icon)
		icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		button.focus_entered.connect(_show_description.bind(key))
		button.mouse_entered.connect(_show_description.bind(key))
		button.focus_exited.connect(_clear_description.bind(key))
		button.mouse_exited.connect(_clear_description.bind(key))
	bar.add_child(_description)


func create_panel(key: String, close: Callable, update_geometry: Callable) -> WorkPanel:
	var panel: WorkPanel = WorkPanelScene.instantiate()
	panel.name = key.capitalize() + "Window"
	_root.add_child(panel)
	panel.hide()
	panel.close_requested.connect(close)
	panel.geometry_changed.connect(update_geometry)
	panels[key] = panel
	return panel


func open_panel(key: String) -> WorkPanel:
	var panel := panels[key]
	if not panel.visible:
		_openers[key] = _root.get_viewport().gui_get_focus_owner()
	var width := 548.0 if key == "finance" else 454.0
	if key == "business":
		panel.open_window("사업 관리 · " + PAGE_TITLES[business_page], 760, false, 452)
	else:
		panel.open_window(WINDOW_TITLES[key], width, key != "finance")
	update_buttons()
	return panel


func focus_opener(key: String, fallback: Control) -> void:
	var opener: Control = _openers.get(key)
	_openers.erase(key)
	if Contract.focus_valid(opener):
		var covering := WorkPanel.window_at(_root, opener.get_global_rect().get_center())
		if covering == null or covering.is_ancestor_of(opener):
			opener.grab_focus()
			return
	fallback.grab_focus()


func read_input(panel: WorkPanel, proposal: Control, event: InputEvent) -> void:
	if proposal != null and event is InputEventKey and event.pressed and event.keycode == KEY_TAB:
		var tab_buttons: Array = proposal.controls.values() + proposal.station_buttons.values()
		tab_buttons.append_array(proposal.map_view.markers.values())
		for button: BaseButton in tab_buttons:
			button.focus_mode = Control.FOCUS_NONE if button.disabled else Control.FOCUS_ALL
		var list: ItemList = proposal.plan_list
		list.focus_mode = Control.FOCUS_ALL if list.item_count > 0 else Control.FOCUS_NONE
	var scroll := panel.scroll
	if event is InputEventKey and event.pressed and event.keycode == KEY_TAB:
		scroll.follow_focus = true
		if _restore_tab_owner(panel, event):
			return
	var before := scroll.scroll_vertical
	if ReadingScroll.read_key(scroll, panel, event):
		if scroll.scroll_vertical != before:
			scroll.mark_reading_move()
		panel.get_viewport().set_input_as_handled()


func _restore_tab_owner(panel: WorkPanel, event: InputEventKey) -> bool:
	if event.ctrl_pressed or event.alt_pressed or event.meta_pressed or panel.has_open_menu():
		return false
	var viewport := panel.get_viewport()
	if viewport.gui_get_focus_owner() != null:
		return false
	var options: Array[Control] = []
	_collect_tab_stops(panel.scroll, options)
	if options.is_empty():
		_collect_tab_stops(panel, options)
	if options.is_empty():
		return false
	var target: Control = options.back() if event.shift_pressed else options.front()
	target.grab_focus()
	viewport.set_input_as_handled()
	return true


func _collect_tab_stops(node: Control, out: Array[Control]) -> void:
	for child: Node in node.get_children():
		var control := child as Control
		if control == null or not control.is_visible_in_tree():
			continue
		if control.focus_mode == Control.FOCUS_ALL and Contract.focus_valid(control):
			out.append(control)
		_collect_tab_stops(control, out)


func restore_focus(
	scroll: ReadingScroll,
	context: Dictionary,
	same_report: bool,
	current: Callable,
	generation: Callable,
	fallback: Callable
) -> void:
	var sequence: int = generation.call()
	var owner := _root.get_viewport().gui_get_focus_owner()
	var reading := scroll.reading_generation
	var tree := _root.get_tree()
	await tree.process_frame
	await tree.process_frame
	if not is_instance_valid(_root):
		return
	if not current.call() or sequence != generation.call() or reading != scroll.reading_generation:
		return
	if _root.get_viewport().gui_get_focus_owner() != owner:
		return
	var target: Variant = context.focus
	if not same_report or not Contract.focus_valid(target):
		target = fallback.call()
	var active := front_panel()
	if active != null and target != null:
		if active.is_ancestor_of(target) or (target is Button and buttons.values().has(target)):
			target.grab_focus()
	if same_report:
		scroll.follow_focus = false
		scroll.scroll_vertical = context.scroll
		if context.get("reveal_focus", false) and target != null and scroll.is_ancestor_of(target):
			scroll.ensure_control_visible(target)


func restore_scroll(scroll: ReadingScroll, context: Dictionary, generation: Callable) -> void:
	var saved: int = generation.call()
	var reading := scroll.reading_generation
	var tree := _root.get_tree()
	await tree.process_frame
	await tree.process_frame
	if is_instance_valid(_root) and saved == generation.call():
		if business_page == context.screen and reading == scroll.reading_generation:
			scroll.scroll_vertical = context.scroll


func cover_map(map: Control, header: Control, active: WorkPanel) -> void:
	var cover: Array[Control] = [header]
	cover.append_array(panels.values())
	var plan := panels["plan"]
	map.set_reading_coverage(plan.visible, cover)
	if active != plan:
		for button: Button in map.markers.values():
			if not button.disabled:
				button.focus_mode = Control.FOCUS_CLICK


func front_panel() -> WorkPanel:
	for index: int in range(_root.get_child_count() - 1, -1, -1):
		var panel := _root.get_child(index) as WorkPanel
		if panel != null and panel.visible:
			return panel
	return null


func activate(active: WorkPanel) -> void:
	for panel: WorkPanel in panels.values():
		panel.set_tab_active(panel == active)
	if active != null and active.get_index() != _root.get_child_count() - 1:
		_root.move_child(active, -1)
	update_buttons()


func update_buttons() -> void:
	for key: String in buttons:
		var button := buttons[key]
		var open := panels.has(key) and panels[key].visible
		button.set_pressed_no_signal(open)
		button.tooltip_text = WORK_NAMES[key] + (" · 열림" if open else " · 닫힘")
		button.accessibility_name = button.tooltip_text
		if button.has_focus() or button.is_hovered():
			_show_description(key)


func build_chooser(body: Control, controls: Dictionary, entries: Dictionary) -> void:
	_add_text(body, "유형을 선택해 가능한 사업과 다음 행동을 확인하세요.", &"StatusText")
	chooser = GridContainer.new()
	chooser.name = "BusinessChoices"
	body.add_child(chooser)
	for key: String in entries:
		var button := Button.new()
		button.name = key.capitalize()
		button.text = entries[key][0]
		button.custom_minimum_size.y = 36
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.pressed.connect(entries[key][1])
		var target: Control = body if key == "open_operations" else chooser
		target.add_child(button)
		controls[key] = button
	var panel := panels["business"]
	# 540 이하에서는 가용 본문 한 줄을 행동 하나에 사용한다.
	panel.geometry_changed.connect(_fit_choices)


func select_business(page: String, content: Control) -> void:
	business_page = page
	var body := panels["business"].body
	for child: Control in body.get_children():
		child.visible = child == content
	open_panel("business")


func build_company(open_finance: Callable) -> void:
	for key: String in ["company", "assets"]:
		var body := panels[key].body
		if key == "company":
			_add_text(body, "현재 회사 자금", &"WindowTitle")
		else:
			_add_text(body, "총 자산 — · 자산 평가 자료 미공급", &"ValueText")
			_add_text(body, "총자산은 회사가 통제하는 자산의 장부금액 합계입니다. 부채를 차감하기 전의 금액입니다.")
			_add_text(body, "신규 약정 가용금은 현재 새 약정에 사용할 수 있는 금액입니다.")
		_finance_labels.append(_add_text(body, "", &"StatusText"))
		_funds_labels.append(_add_text(body, "", &"ValueText"))
		var report := Button.new()
		report.text = "재무·보고 열기"
		report.custom_minimum_size.y = 36
		report.pressed.connect(open_finance)
		body.add_child(report)


func present_clock(
	shown: Dictionary, regions: Dictionary, labels: Dictionary, controls: Dictionary
) -> void:
	var fixture: Variant = shown.get("fixture_label", "")
	labels.title.text = "MetroManager"
	if fixture is String and not fixture.is_empty():
		labels.title.text += " · 검증 전용: " + fixture
	labels.clock.text = "게임 시간 확인 중 · 자료 없음"
	if regions.clock:
		var clock: Dictionary = shown.clock
		labels.clock.text = (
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
		controls[action].disabled = not Contract.action_allowed(shown, regions, action)
	for speed: int in [1, 2, 4]:
		var enabled := Contract.action_allowed(shown, regions, "speed")
		controls["speed%d" % speed].disabled = (
			not enabled or speed not in shown.allowed_actions.speed
		)
		controls["speed%d" % speed].text = (
			("[%d×]" if regions.clock and shown.clock.speed == speed else "%d×") % speed
		)


func present_company(state: Dictionary, funds_valid: bool) -> void:
	if not panels["company"].visible and not panels["assets"].visible:
		return
	var status := "현재 자금 자료를 확인하지 못했습니다"
	var amounts := ""
	if funds_valid:
		status = "현재 자금 · 관측 게임분 %d" % state.current.simulation_minute
		amounts = Finance.funds_text(state.current.funds)
	for index: int in _finance_labels.size():
		_finance_labels[index].text = status
		_funds_labels[index].text = amounts


func _fit_choices() -> void:
	chooser.columns = 1 if panels["business"].size.x <= 540 else 2


func _show_description(key: String) -> void:
	_description.text = buttons[key].tooltip_text


func _clear_description(key: String) -> void:
	var button := buttons[key]
	if (
		not button.has_focus()
		and not button.is_hovered()
		and _description.text == button.tooltip_text
	):
		_description.text = ""


func _add_text(parent: Control, value: String, variation: StringName = &"Label") -> Label:
	var label := Label.new()
	label.text = value
	label.theme_type_variation = variation
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	parent.add_child(label)
	return label


class WorkIcon:
	extends Control

	var kind: String

	func _draw() -> void:
		var origin := (size - Vector2(22, 22)) / 2.0
		var ink := Color("#192940")
		match kind:
			"plan":
				draw_polyline(
					PackedVector2Array(
						[origin + Vector2(3, 17), origin + Vector2(11, 7), origin + Vector2(19, 12)]
					),
					ink,
					2,
					true
				)
				for point: Vector2 in [Vector2(3, 17), Vector2(11, 7), Vector2(19, 12)]:
					draw_circle(origin + point, 2.5, ink, true, -1, true)
			"business":
				draw_rect(Rect2(origin + Vector2(2, 7), Vector2(18, 13)), ink, false, 2)
				draw_rect(Rect2(origin + Vector2(7, 3), Vector2(8, 4)), ink, false, 2)
				draw_line(origin + Vector2(2, 12), origin + Vector2(20, 12), ink, 2)
			"company":
				draw_rect(Rect2(origin + Vector2(4, 3), Vector2(14, 17)), ink, false, 2)
				for y: float in [8.0, 12.0, 16.0]:
					draw_line(origin + Vector2(8, y), origin + Vector2(14, y), ink, 2)
			"finance":
				draw_polyline(
					PackedVector2Array(
						[origin + Vector2(3, 3), origin + Vector2(3, 19), origin + Vector2(20, 19)]
					),
					ink,
					2,
					true
				)
				for bar: Vector2 in [Vector2(7, 13), Vector2(12, 9), Vector2(17, 5)]:
					draw_line(origin + bar, origin + Vector2(bar.x, 17), ink, 2)
