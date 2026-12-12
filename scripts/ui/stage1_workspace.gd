extends RefCounted
## 공통 업무줄, 창 표시 순서 및 읽기 전용 회사 정보를 조립한다.

const WorkPanel = preload("res://scripts/ui/work_panel.gd")
const WordWrapLabel = preload("res://scripts/ui/word_wrap_label.gd")
const WorkPanelScene = preload("res://scenes/ui/work_panel.tscn")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const Finance = preload("res://scripts/ui/finance_view.gd")
const Operations = preload("res://scripts/ui/operations_view.gd")

const WORK_NAMES := {"plan": "노선 계획", "business": "사업 관리", "company": "회사 정보", "finance": "재무/보고"}
const WINDOW_TITLES := {
	"plan": "계획 브리핑",
	"business": "사업 관리",
	"company": "회사 정보",
	"finance": "영업 브리핑",
	"assets": "회사 재정 상태"
}
const WINDOW_CAPTIONS := {
	"plan": "S01 · 노선 계획",
	"business": "신규 사업",
	"company": "회사 현황",
	"finance": "P07 · 재무·보고",
	"assets": "총 자산 상세"
}
const WINDOW_SLOTS := [
	Vector2(1, 18), Vector2(0, 44), Vector2(0.5, 96), Vector2(1, 145), Vector2(0, 184)
]
const READING_WINDOW_HEIGHTS := {"company": 390.0, "assets": 480.0}
const PAGE_TITLES := {
	"business": "사업 유형",
	"tenders": "공공입찰",
	"proposal": "회사 제안",
	"construction": "공사·검증 · P05",
	"operations": "영업 현황 · P06",
	"first_report": "재무·보고 · P07"
}

var panels: Dictionary[String, WorkPanel] = {}
var buttons: Dictionary[String, Button] = {}
var business_page := "business"
var chooser: GridContainer
var _job_cards: Dictionary[Button, VBoxContainer] = {}
var _chooser_exit: Button
var _root: Control
var _work_hint: Label
var _hint_key := ""
var _slots: Dictionary[String, int] = {}
var _openers: Dictionary[String, Control] = {}
var _company_fields: Dictionary = {}
var _company_report: Button


func setup(root: Control) -> void:
	_root = root


func build_header(
	header: Control, controls: Dictionary, labels: Dictionary, toggle: Callable, act: Callable
) -> void:
	_make_workbar(header, toggle)
	for key: String in buttons:
		controls["open_" + key] = buttons[key]
	var surface := PanelContainer.new()
	surface.theme_type_variation = &"HudSurface"
	header.add_child(surface)
	var hud := HBoxContainer.new()
	hud.custom_minimum_size.y = 60
	hud.add_theme_constant_override("separation", 0)
	surface.add_child(hud)
	_build_brand(hud, labels)
	_hud_gap(hud)
	_build_time_panel(hud, controls, labels, act)
	_hud_gap(hud)
	_build_asset_summary(hud, controls, labels, toggle)


func _hud_gap(hud: HBoxContainer) -> void:
	var gap := Control.new()
	gap.custom_minimum_size.x = 12
	gap.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.add_child(gap)


func _build_brand(hud: HBoxContainer, labels: Dictionary) -> void:
	var brand := HBoxContainer.new()
	brand.custom_minimum_size.x = 190
	brand.add_theme_constant_override("separation", 11)
	hud.add_child(brand)
	var emblem := PanelContainer.new()
	emblem.theme_type_variation = &"HudEmblem"
	emblem.custom_minimum_size = Vector2(36, 36)
	emblem.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	brand.add_child(emblem)
	var icon := WorkIcon.new()
	icon.kind = "plan"
	icon.light = true
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	emblem.add_child(icon)
	var identity := VBoxContainer.new()
	identity.add_theme_constant_override("separation", 1)
	identity.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	identity.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	brand.add_child(identity)
	Operations.add_text(identity, labels, "title", "시철 회사")
	labels.title.theme_type_variation = &"HudHeading"
	labels.title.autowrap_mode = TextServer.AUTOWRAP_OFF
	labels.title.text_overrun_behavior = TextServer.OVERRUN_TRIM_ELLIPSIS
	_add_hud_text(identity, "MetroManager · 도시 C01", &"HudText")


func _build_time_panel(
	hud: HBoxContainer, controls: Dictionary, labels: Dictionary, act: Callable
) -> void:
	var surface := PanelContainer.new()
	surface.theme_type_variation = &"HudClockSurface"
	surface.name = "TimePanel"
	surface.custom_minimum_size.x = 363
	surface.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	hud.add_child(surface)
	var time := HBoxContainer.new()
	time.add_theme_constant_override("separation", 10)
	surface.add_child(time)
	var readout := VBoxContainer.new()
	readout.custom_minimum_size.x = 131
	readout.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	readout.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	readout.add_theme_constant_override("separation", 1)
	time.add_child(readout)
	Operations.add_text(readout, labels, "clock", "게임 시간 확인 중")
	Operations.add_text(readout, labels, "clock_status", "자료 없음")
	labels.clock.theme_type_variation = &"HudClockReadout"
	labels.clock_status.theme_type_variation = &"HudText"
	labels.clock.autowrap_mode = TextServer.AUTOWRAP_OFF
	labels.clock_status.autowrap_mode = TextServer.AUTOWRAP_OFF
	var time_actions := HBoxContainer.new()
	time_actions.add_theme_constant_override("separation", 7)
	time.add_child(time_actions)
	for action: String in ["pause", "resume"]:
		var text := "정지" if action == "pause" else "재개"
		Operations.add_action(time_actions, controls, action, text, act.bind(action))
		controls[action].theme_type_variation = &"HudToggleButton"
		controls[action].custom_minimum_size = Vector2(47, 32)
		controls[action].accessibility_name = "게임 시간 " + text
	var speeds := HBoxContainer.new()
	speeds.add_theme_constant_override("separation", 3)
	time_actions.add_child(speeds)
	for speed: int in [1, 2, 4]:
		var key := "speed%d" % speed
		Operations.add_action(
			speeds, controls, key, "%d×" % speed, act.bind("speed", {"value": speed})
		)
		controls[key].theme_type_variation = &"HudButton"
		controls[key].custom_minimum_size = Vector2(33, 32)
		controls[key].toggle_mode = true
		controls[key].accessibility_name = "게임 배속 %d배" % speed


func _build_asset_summary(
	hud: HBoxContainer, controls: Dictionary, labels: Dictionary, toggle: Callable
) -> void:
	var assets := HBoxContainer.new()
	assets.name = "AssetSummary"
	assets.alignment = BoxContainer.ALIGNMENT_END
	assets.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	assets.add_theme_constant_override("separation", 10)
	hud.add_child(assets)
	var values := HBoxContainer.new()
	values.add_theme_constant_override("separation", 6)
	assets.add_child(values)
	Operations.add_text(values, labels, "asset", "총 자산 —")
	labels.asset.theme_type_variation = &"HudAssetReadout"
	labels.asset.autowrap_mode = TextServer.AUTOWRAP_OFF
	labels.asset.size_flags_horizontal = Control.SIZE_SHRINK_END
	labels.asset.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	labels.asset_status = _add_hud_text(values, "자산 평가 자료 미공급", &"HudAssetStatus")
	labels.asset_status.autowrap_mode = TextServer.AUTOWRAP_OFF
	labels.asset_status.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	Operations.add_action(assets, controls, "open_assets", "?", toggle.bind("assets"))
	controls.open_assets.custom_minimum_size = Vector2(32, 32)
	controls.open_assets.theme_type_variation = &"HudButton"
	controls.open_assets.tooltip_text = "총자산과 현재 자금 도움말"
	controls.open_assets.accessibility_name = controls.open_assets.tooltip_text


func _make_workbar(parent: Control, toggle: Callable) -> void:
	var bar := HBoxContainer.new()
	bar.custom_minimum_size.y = 48
	bar.add_theme_constant_override("separation", 2)
	parent.add_child(bar)
	var leading := Control.new()
	leading.custom_minimum_size.x = 8
	leading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.add_child(leading)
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
		icon.name = "Icon"
		icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
		button.add_child(icon)
		icon.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		button.focus_entered.connect(_show_description.bind(key))
		button.mouse_entered.connect(_show_description.bind(key))
		button.focus_exited.connect(_clear_description.bind(key))
		button.mouse_exited.connect(_clear_description.bind(key))
		button.toggled.connect(func(_open: bool) -> void: icon.queue_redraw())

	var gap := Control.new()
	gap.custom_minimum_size.x = 10.0
	gap.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bar.add_child(gap)
	_work_hint = Label.new()
	_work_hint.theme_type_variation = &"WorkbarHint"
	_work_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_work_hint.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bar.add_child(_work_hint)
	_work_hint.hide()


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
		var available: Array[int] = [0, 1, 2, 3, 4]
		for visible_key: String in panels:
			if panels[visible_key].visible and _slots.has(visible_key):
				available.erase(_slots[visible_key])
		_slots[key] = available.front()
	panel.caption_label.text = WINDOW_CAPTIONS[key]
	var slot: Vector2 = WINDOW_SLOTS[_slots[key]]
	var width := 548.0 if key == "finance" else 454.0
	if key == "assets":
		panel.open_window(WINDOW_TITLES[key], width, true, READING_WINDOW_HEIGHTS[key], 18)
	elif key == "business":
		panel.open_window(
			"사업 관리 · " + PAGE_TITLES[business_page], 760, slot.x == 1, 452, slot.y, slot.x == 0.5
		)
	else:
		var height: float = READING_WINDOW_HEIGHTS.get(key, 0.0)
		panel.open_window(WINDOW_TITLES[key], width, slot.x == 1, height, slot.y, slot.x == 0.5)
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
		if button.button_pressed != open:
			button.set_pressed_no_signal(open)
			button.get_node("Icon").queue_redraw()
		button.accessibility_name = WORK_NAMES[key] + (" · 열림" if open else " · 닫힘")
		if _hint_key == key:
			_work_hint.text = button.accessibility_name


func build_chooser(body: Control, controls: Dictionary, entries: Dictionary) -> void:
	var prompt := reading_card(body)
	var heading := _add_text(prompt, "어떤 방식으로 사업을 시작할까요?", &"ClosingHeading")
	heading.add_theme_font_size_override("font_size", 20)
	var paths := MarginContainer.new()
	paths.add_theme_constant_override("margin_top", 8)
	paths.add_theme_constant_override("margin_bottom", 3)
	paths.mouse_filter = Control.MOUSE_FILTER_IGNORE
	body.add_child(paths)
	chooser = GridContainer.new()
	chooser.name = "BusinessChoices"
	chooser.add_theme_constant_override("h_separation", 12)
	chooser.add_theme_constant_override("v_separation", 12)
	paths.add_child(chooser)
	controls.open_tenders = _job_card(
		chooser,
		entries.open_tenders,
		"공공입찰",
		"National Market",
		"발주기관의 공고와 조건을 확인한 뒤 참여할 입찰을 선택합니다.",
		"입찰 목록 보기",
		"business"
	)
	controls.open_proposals = _job_card(
		chooser,
		entries.open_proposals,
		"회사 제안",
		"교통수요 분석",
		"교통수요를 검토해 제안할 노선을 구상하고 회사 사업으로 제시합니다.",
		"교통수요 분석 열기",
		"plan"
	)
	var panel := panels["business"]
	var nav: Dictionary = {}
	Operations.add_action(
		panel.footer, nav, "chooser_exit", "지도에서 계속", func() -> void: panel.close_requested.emit()
	)
	_chooser_exit = nav.chooser_exit
	_chooser_exit.hide()
	panel.geometry_changed.connect(_fit_choices)


func _job_card(
	parent: Control,
	pressed: Callable,
	category: String,
	title: String,
	description: String,
	action: String,
	icon_kind: String
) -> Button:
	var button := Button.new()
	button.name = "BusinessCard_" + icon_kind
	button.accessibility_name = "%s · %s · %s · %s" % [category, title, description, action]
	button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	button.pressed.connect(pressed)
	parent.add_child(button)
	var proposal := icon_kind == "plan"
	var accent := Color("#695837") if proposal else Color("#203E6A")
	var idle := Color("#F2F0E6") if proposal else Color("#EDF2F8")
	var active := Color("#EBE6D6") if proposal else Color("#E3ECF7")
	var edge := Color("#DBD6C6") if proposal else Color("#CED9E6")
	for state: String in ["normal", "hover", "pressed", "hover_pressed"]:
		var surface := StyleBoxFlat.new()
		surface.bg_color = idle if state == "normal" else active
		surface.set_border_width_all(1)
		surface.border_color = edge
		button.add_theme_stylebox_override(state, surface)

	var top_rule := ColorRect.new()
	top_rule.color = Color("#76664A") if proposal else accent
	top_rule.mouse_filter = Control.MOUSE_FILTER_IGNORE
	button.add_child(top_rule)
	top_rule.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	top_rule.offset_bottom = 3.0

	var margin := MarginContainer.new()
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 16)
	button.add_child(margin)
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var card := VBoxContainer.new()
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_theme_constant_override("separation", 7)
	margin.add_child(card)
	_job_cards[button] = card
	var mark := PanelContainer.new()
	mark.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mark.custom_minimum_size = Vector2(34, 34)
	mark.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	var badge := StyleBoxFlat.new()
	badge.bg_color = Color("#E7DFCC") if proposal else Color("#DCE6F2")
	mark.add_theme_stylebox_override("panel", badge)
	card.add_child(mark)
	var icon := WorkIcon.new()
	icon.kind = icon_kind
	icon.idle_ink = accent
	icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
	mark.add_child(icon)
	var kind := _add_hud_text(card, category, &"CompactReadingText")
	kind.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var heading := _add_text(card, title, &"ClosingHeading")
	heading.add_theme_font_size_override("font_size", 23)
	var copy := _add_text(card, description, &"CompactReadingText")
	copy.size_flags_vertical = Control.SIZE_EXPAND_FILL
	var divider := ColorRect.new()
	divider.color = Color("#D8D0BD") if proposal else Color("#C8D4E1")
	divider.custom_minimum_size.y = 1
	divider.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(divider)
	var link := HBoxContainer.new()
	link.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(link)
	var action_text := _add_hud_text(link, action, &"CompactReadingText")
	action_text.add_theme_color_override("font_color", accent)
	action_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	action_text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var arrow := _add_hud_text(link, "→", &"CompactReadingText")
	arrow.add_theme_color_override("font_color", accent)
	arrow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.minimum_size_changed.connect(func() -> void: _fit_job_card(button, card))
	_fit_job_card(button, card)
	return button


func _fit_job_card(button: Button, card: VBoxContainer) -> void:
	var minimum := 162.0 if chooser.columns == 1 else 216.0
	var height := maxf(minimum, card.get_combined_minimum_size().y + 32.0)
	if not is_equal_approx(button.custom_minimum_size.y, height):
		button.custom_minimum_size.y = height


func select_business(page: String, content: Control) -> void:
	business_page = page
	var body := panels["business"].body
	for child: Control in body.get_children():
		child.visible = child == content
	open_panel("business")
	_chooser_exit.visible = page == "business"
	if _chooser_exit.visible:
		var opener: Control = _openers.get("business")
		var from_plan := is_instance_valid(opener) and panels.plan.is_ancestor_of(opener)
		_chooser_exit.text = "노선 계획으로 돌아가기" if from_plan else "지도에서 계속"


func build_company(open_finance: Callable, close_assets: Callable) -> void:
	for key: String in ["company", "assets"]:
		var panel := panels[key]
		if key == "assets":
			_add_funds_action(panel, "AssetsBack", "돌아가기", close_assets)
		else:
			_company_report = _add_funds_action(panel, "CompanyFinance", "재무·보고 열기", open_finance)
		var valuation := reading_card(panel.body, &"ReportMetric")
		valuation.add_theme_constant_override("separation", 3)
		var asset_value := _add_text(valuation, "현재 총 자산 —", &"ClosingHeading")
		if key == "assets":
			_add_text(valuation, "총자산은 부채 차감 전 인식 자산의 장부금액 합계입니다.", &"CompactReadingText")

		var card := reading_card(panel.body, &"CurrentFundsCard")
		card.name = "CurrentFunds"
		card.add_theme_constant_override("separation", 3)
		var status := _add_text(card, "현재 자금 자료를 확인 중입니다", &"CompactReadingText")
		var total := HBoxContainer.new()
		card.add_child(total)
		var caption := _add_text(total, "총현금 · 게임 통화", &"ClosingText")
		caption.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var cash := _add_text(total, "—", &"CurrentFundsAmount")
		cash.custom_minimum_size.x = 140
		cash.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		_funds_divider(card)
		var fields := {"status": status, "cash": cash, "assets": asset_value, "rows": {}}
		for field: String in Finance.FUND_NAMES:
			if field == "cash":
				continue
			var row := HBoxContainer.new()
			card.add_child(row)
			var label := _add_text(row, Finance.FUND_NAMES[field], &"CompactReadingText")
			label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var amount := _add_text(row, "—", &"CompactReadingText")
			amount.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
			amount.custom_minimum_size.x = 140
			fields.rows[field] = amount
			if field != "unpaid":
				_funds_divider(card)
		fields.breakdown = _add_text(card, "", &"CompactReadingText")
		_company_fields[key] = fields


func _funds_divider(parent: Control) -> void:
	var line := HSeparator.new()
	line.theme_type_variation = &"CurrentFundsDivider"
	parent.add_child(line)


static func reading_card(
	parent: Control, variation: StringName = &"ClosingSummary"
) -> VBoxContainer:
	var surface := PanelContainer.new()
	surface.theme_type_variation = variation
	parent.add_child(surface)
	var content := VBoxContainer.new()
	surface.add_child(content)
	return content


func _add_funds_action(panel: WorkPanel, id: String, caption: String, pressed: Callable) -> Button:
	var button := Button.new()
	button.name = id
	button.text = caption
	button.theme_type_variation = &"PrimaryAction"
	button.custom_minimum_size.y = 36
	button.pressed.connect(pressed)
	panel.footer.add_child(button)
	return button


func present_clock(
	shown: Dictionary, regions: Dictionary, labels: Dictionary, controls: Dictionary
) -> void:
	var fixture: Variant = shown.get("fixture_label", "")
	labels.title.text = "시철 회사"
	if fixture is String and not fixture.is_empty():
		labels.title.text += " · 검증 전용: " + fixture
	labels.title.accessibility_name = labels.title.text
	labels.title.tooltip_text = labels.title.text
	labels.clock.text = "게임 시간 확인 중"
	labels.clock_status.text = "자료 없음"
	var paused: bool = regions.clock and shown.clock.paused
	if regions.clock:
		var clock: Dictionary = shown.clock
		labels.clock.text = (
			"게임일 %d · %02d:%02d"
			% [clock.day_id, (clock.simulation_minute / 60) % 24, clock.simulation_minute % 60]
		)
		labels.clock_status.text = "일시정지" if paused else "진행 중"
	var active: Button = controls.resume if paused else controls.pause
	var other: Button = controls.pause if paused else controls.resume
	var had_focus := other.has_focus()
	for action: String in ["pause", "resume"]:
		controls[action].disabled = not Contract.action_allowed(shown, regions, action)
	other.hide()
	active.show()
	if had_focus and not active.disabled:
		active.grab_focus()
	for speed: int in [1, 2, 4]:
		var button: Button = controls["speed%d" % speed]
		var enabled := Contract.action_allowed(shown, regions, "speed")
		button.disabled = not enabled or speed not in shown.allowed_actions.speed
		button.set_pressed_no_signal(regions.clock and shown.clock.speed == speed)


func present_company(
	state: Dictionary, funds_valid: bool, finance_valid: bool, company: String, labels: Dictionary
) -> void:
	var current := Contract.dictionary(state.get("current")) if funds_valid else {}
	var funds := Contract.dictionary(current.get("funds"))
	var assets := Finance.current_assets(
		state,
		state.get("asset_valuation") if funds_valid else null,
		company,
		current,
		funds.get("cash")
	)
	labels.asset.text = "총 자산 " + Finance.asset_value(assets)
	labels.asset_status.text = Finance.asset_status(assets)
	_render_company_funds(current, funds, assets, finance_valid)


func _render_company_funds(
	current: Dictionary, funds: Dictionary, assets: Dictionary, finance_valid: bool
) -> void:
	_company_report.disabled = not finance_valid
	if not panels["company"].visible and not panels["assets"].visible:
		return
	var status := "현재 자금 · 자료 미공급"
	var funds_valid := not funds.is_empty()
	if funds_valid:
		status = "현재 자금 · 관측 게임일 %d · T%d" % [current.day_id, current.simulation_minute]
	var breakdown := _project_funds(funds)
	for fields: Dictionary in _company_fields.values():
		fields.status.content = status
		fields.cash.content = Finance.amount_text(funds.cash) if funds_valid else "—"
		fields.assets.content = Finance.asset_text("현재 총 자산", assets)
		for field: String in fields.rows:
			fields.rows[field].content = Finance.amount_text(funds[field]) if funds_valid else "—"
		fields.breakdown.content = breakdown
		fields.breakdown.visible = not breakdown.is_empty()


func _project_funds(funds: Dictionary) -> String:
	var items := PackedStringArray()
	for field: String in ["restricted_by_project", "reserved_by_project"]:
		var amounts := Contract.dictionary(funds.get(field))
		var title := "사업별 제한현금" if field == "restricted_by_project" else "사업별 예약금"
		for id: Variant in amounts:
			if not id is String or not amounts[id] is int:
				items.append(title + " · 자료를 확인할 수 없습니다")
				continue
			items.append("%s · %s %s" % [title, id, Finance.amount_text(amounts[id])])
	if (
		funds.get("restricted_by_project") is Dictionary
		and funds.get("reserved_by_project") is Dictionary
		and funds.restricted_by_project.is_empty()
		and funds.reserved_by_project.is_empty()
		and funds.get("restricted") == 0
		and funds.get("reserved") == 0
	):
		return "사업별 제한현금·예약금 없음"
	return "\n".join(items)


func _fit_choices() -> void:
	chooser.columns = 1 if panels["business"].size.x <= 540 else 2
	for button: Button in _job_cards:
		_fit_job_card(button, _job_cards[button])


func _show_description(key: String) -> void:
	_hint_key = key
	_work_hint.text = buttons[key].accessibility_name
	_work_hint.show()


func _clear_description(key: String) -> void:
	var button := buttons[key]
	if _hint_key != key or button.has_focus() or button.is_hovered():
		return
	_hint_key = ""
	_work_hint.hide()
	for other: String in buttons:
		if buttons[other].has_focus() or buttons[other].is_hovered():
			_show_description(other)
			break


func _add_hud_text(parent: Control, value: String, variation: StringName) -> Label:
	var label := Label.new()
	label.text = value
	label.theme_type_variation = variation
	parent.add_child(label)
	return label


func _add_text(parent: Control, value: String, variation: StringName = &"Label") -> WordWrapLabel:
	var label := WordWrapLabel.new()
	label.theme_type_variation = variation
	parent.add_child(label)
	label.content = value
	return label


class WorkIcon:
	extends Control

	var kind: String
	var light := false
	var idle_ink := Color("#203E6A")

	func _draw() -> void:
		var ink := idle_ink
		var button := get_parent() as Button
		var scale_factor := 1.0
		if light:
			ink = Color.WHITE
		elif button != null and button.button_pressed:
			ink = Color("#1262A6")
			scale_factor = 1.12
		var icon_scale := Vector2.ONE * scale_factor
		draw_set_transform((size - Vector2(22, 22) * scale_factor) / 2.0, 0.0, icon_scale)
		match kind:
			"plan":
				draw_rect(Rect2(4, 7, 2, 11), ink)
				draw_rect(Rect2(4, 16, 14, 2), ink)
				draw_arc(Vector2(5, 5), 2.0, 0.0, TAU, 20, ink, 2.0, true)
				draw_circle(Vector2(18, 18), 2.5, ink, true, -1, true)
			"business":
				draw_rect(Rect2(4, 8, 14, 10), ink, false, 2)
				draw_rect(Rect2(9, 4, 4, 3), ink, false, 2)
				draw_rect(Rect2(4, 12, 14, 1.5), ink)
			"company":
				draw_rect(Rect2(6, 4, 10, 14), ink, false, 2)
				draw_rect(Rect2(2, 18, 18, 2), ink)
				for y: float in [7.0, 11.0, 15.0]:
					draw_rect(Rect2(7, y, 8, 1.0), ink)
			"finance":
				draw_rect(Rect2(5, 4, 12, 14), ink, false, 2)
				for y: float in [8.0, 12.0]:
					draw_rect(Rect2(8, y, 6, 2), ink)
