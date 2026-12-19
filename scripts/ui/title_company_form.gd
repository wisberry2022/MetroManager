extends PanelContainer
## 회사 정보는 이 양식에서만 유지한다. 회사 모델·세이브를 생성하지 않는다.

signal validity_changed(complete: bool)
signal depart
signal fold

const TitleStyle = preload("res://scripts/ui/title_theme.gd")
const NameInput = preload("res://scripts/ui/title_name_input.gd")
const TIPS := [
	"소속 도시에서 철도를 운영합니다. 조건을 충족하면 인접 도시로 노선을 확장할 수 있습니다.",
	"한 도시에서 시작해 다른 도시의 철도 사업에도 참여할 수 있습니다. 각 사업의 심사와 허가를 거칩니다."
]

var fields: Array[LineEdit] = []
var choices: Array[Button] = []
var next: Button
var back: Button
var keyboard := false:
	set(value):
		keyboard = value
		if not value:
			_tip.hide()
var _errors: Array[Label] = []
var _group := ButtonGroup.new()
var _scroll := ScrollContainer.new()
var _content := VBoxContainer.new()
var _tip := PanelContainer.new()
var _explanation: Label
var _whitespace := RegEx.create_from_string("^[\\s\\p{Z}]+|[\\s\\p{Z}]+$")
var _editing := false
var _compact := true


func _ready() -> void:
	var style := TitleStyle.panel(Color("0c0e0f"), Color("3d3635"), TitleStyle.RED, 21, 13)
	style.content_margin_bottom = 12
	add_theme_stylebox_override("panel", style)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_scroll.follow_focus = true
	add_child(_scroll)
	_content.size_flags_horizontal = SIZE_EXPAND_FILL
	_content.add_theme_constant_override("separation", 8)
	_scroll.add_child(_content)
	_content.add_child(TitleStyle.label("회사 정보 입력", 21, TitleStyle.PAPER, true))
	var names := _row()
	_name_input(names, "회사명", "회사명을 입력해 주세요.")
	_name_input(names, "대표자명 (CEO)", "대표자명을 입력해 주세요.")
	_content.add_child(TitleStyle.label("운영 주체", 13, TitleStyle.PAPER, true))
	var options := _row()
	_choice(options, "시철", "시 소속의 철도 회사를 맡게 됩니다.")
	_choice(options, "사철", "당신이 소유한 회사입니다.")
	var buttons := _row()
	back = TitleStyle.action("‹  뒤로", false, true)
	back.pressed.connect(fold.emit)
	buttons.add_child(back)
	var spacer := Control.new()
	spacer.size_flags_horizontal = SIZE_EXPAND_FILL
	buttons.add_child(spacer)
	next = TitleStyle.action("지역 선택으로", true)
	next.disabled = true
	next.pressed.connect(depart.emit)
	buttons.add_child(next)
	_tip.top_level = true
	_tip.mouse_filter = MOUSE_FILTER_IGNORE
	_tip.add_theme_stylebox_override(
		"panel", TitleStyle.panel(Color("1c1c1a"), Color("676055"), Color("676055"), 12, 9)
	)
	_explanation = TitleStyle.label("", 13)
	_explanation.custom_minimum_size.x = 225
	_explanation.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_tip.add_child(_explanation)
	_tip.hide()
	add_child(_tip)
	_scroll.get_v_scroll_bar().value_changed.connect(func(_value: float) -> void: _tip.hide())


func _row() -> HBoxContainer:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 12)
	_content.add_child(row)
	return row


func _column(row: HBoxContainer) -> VBoxContainer:
	var box := VBoxContainer.new()
	box.size_flags_horizontal = SIZE_EXPAND_FILL
	box.add_theme_constant_override("separation", 3)
	row.add_child(box)
	return box


func _name_input(row: HBoxContainer, caption: String, message: String) -> void:
	var box := _column(row)
	box.add_theme_constant_override("separation", 5)
	box.add_child(TitleStyle.label(caption, 13, TitleStyle.PAPER, true))
	var field := NameInput.new()
	field.accessibility_name = caption
	field.keep_editing_on_text_submit = true
	field.custom_minimum_size.y = 38
	field.caret_blink = true
	field.add_theme_color_override("font_color", TitleStyle.PAPER)
	field.add_theme_color_override("caret_color", TitleStyle.GOLD)
	field.add_theme_font_size_override("font_size", 15)
	_input_style(field, false)
	field.add_theme_stylebox_override(
		"focus", TitleStyle.box(Color.TRANSPARENT, TitleStyle.GOLD, 2)
	)
	box.add_child(field)
	var error := TitleStyle.label(message, 12, Color("ffb39c"))
	error.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(error)
	error.hide()
	var i := fields.size()
	fields.append(field)
	_errors.append(error)
	field.text_changed.connect(_changed.bind(i))
	field.focus_exited.connect(_blur.bind(i))


func _input_style(field: LineEdit, invalid: bool) -> void:
	var normal := TitleStyle.box(Color("080909"), Color("eaa185") if invalid else Color("535452"))
	normal.content_margin_left = 9
	normal.content_margin_right = 9
	field.add_theme_stylebox_override("normal", normal)


func _changed(_value: String, i: int) -> void:
	if not _clean(fields[i].text).is_empty():
		_show_error(i, false)
	_validate()


func _blur(i: int) -> void:
	if _editing:
		_show_error(i, _clean(fields[i].text).is_empty())
		_validate()


func _show_error(i: int, value: bool) -> void:
	_errors[i].visible = value
	fields[i].accessibility_description = _errors[i].text if value else ""
	_input_style(fields[i], value)


func _choice(row: HBoxContainer, caption: String, summary: String) -> void:
	var i := choices.size()
	var box := _column(row)
	var header := HBoxContainer.new()
	box.add_child(header)
	var choice := TitleStyle.action("○  " + caption, false, true)
	choice.accessibility_name = caption
	choice.accessibility_description = summary + " " + TIPS[i]
	choice.custom_minimum_size = Vector2(55, 22)
	choice.add_theme_font_size_override("font_size", 14)
	choice.add_theme_color_override("font_color", TitleStyle.PAPER)
	choice.add_theme_color_override("font_pressed_color", TitleStyle.GOLD)
	choice.add_theme_color_override("font_hover_pressed_color", TitleStyle.GOLD)
	choice.add_theme_stylebox_override("pressed", StyleBoxEmpty.new())
	choice.add_theme_stylebox_override("hover_pressed", StyleBoxEmpty.new())
	choice.toggle_mode = true
	choice.button_group = _group
	header.add_child(choice)
	choices.append(choice)
	choice.toggled.connect(_selected.bind(i))
	choice.focus_entered.connect(_keyboard_tip.bind(i))
	choice.focus_exited.connect(_tip.hide)
	var help := TitleStyle.action("?", false, true)
	help.focus_mode = FOCUS_NONE
	help.accessibility_name = caption + " 특징"
	help.custom_minimum_size = Vector2(17, 17)
	help.size_flags_vertical = SIZE_SHRINK_CENTER
	help.add_theme_font_size_override("font_size", 11)
	var style := TitleStyle.box(Color.TRANSPARENT, Color("c6bda9"))
	style.set_corner_radius_all(9)
	help.add_theme_stylebox_override("normal", style)
	header.add_child(help)
	help.mouse_entered.connect(_show_tip.bind(i))
	help.mouse_exited.connect(_tip.hide)
	help.pressed.connect(_show_tip.bind(i))
	var desc := TitleStyle.label(summary, 12, Color("c0bdb4"))
	desc.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	desc.mouse_filter = MOUSE_FILTER_STOP
	desc.mouse_default_cursor_shape = CURSOR_POINTING_HAND
	desc.gui_input.connect(_summary_input.bind(i))
	var inset := MarginContainer.new()
	inset.add_theme_constant_override("margin_left", 21)
	inset.add_child(desc)
	box.add_child(inset)


func _summary_input(event: InputEvent, i: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		choices[i].button_pressed = true
		choices[i].grab_focus()


func _selected(on: bool, i: int) -> void:
	var choice := choices[i]
	choice.text = ("●  " if on else "○  ") + choice.accessibility_name
	choice.add_theme_color_override("font_color", TitleStyle.GOLD if on else TitleStyle.PAPER)
	_validate()


func _keyboard_tip(i: int) -> void:
	if keyboard:
		_show_tip(i)


func _show_tip(i: int) -> void:
	if not _editing:
		return
	_explanation.text = TIPS[i]
	_tip.size = Vector2(250, 0)
	var pos := choices[i].global_position
	_tip.global_position = Vector2(clampf(pos.x, 12, get_viewport_rect().size.x - 263), pos.y - 108)
	_tip.show()


func _clean(value: String) -> String:
	# 한글 입력에서 사용하는 전각 공백과 붙여넣은 유니코드 공백도 제외한다.
	return _whitespace.sub(value, "", true)


func complete() -> bool:
	return (
		not _clean(fields[0].text).is_empty()
		and not _clean(fields[1].text).is_empty()
		and _group.get_pressed_button() != null
	)


func _validate() -> void:
	var ready_now := complete()
	next.disabled = not ready_now
	validity_changed.emit(ready_now)


func has_draft() -> bool:
	return (
		not fields[0].text.is_empty()
		or not fields[1].text.is_empty()
		or _group.get_pressed_button() != null
	)


func clear_draft() -> void:
	for i in range(2):
		fields[i].clear()
		choices[i].button_pressed = false
		_show_error(i, false)
	_validate()


func trim_names() -> void:
	for field in fields:
		field.text = _clean(field.text)


func begin() -> void:
	show()
	_editing = true
	_validate()
	_scroll.scroll_vertical = 0
	fields[0].grab_focus()
	fields[0].edit()


func suspend(value: bool) -> void:
	_editing = not value and visible
	_tip.hide()


func end() -> void:
	suspend(true)
	hide()


func arrange(bounds: Rect2) -> void:
	var panel := get_theme_stylebox("panel")
	var compact := get_viewport_rect().size.y < 720
	if _compact != compact:
		_compact = compact
		panel.content_margin_top = 13 if compact else 18
		panel.content_margin_bottom = 12 if compact else 17
		_content.add_theme_constant_override("separation", 8 if compact else 14)
	var height := _content.get_combined_minimum_size().y + panel.get_minimum_size().y
	position = bounds.position.round()
	size = Vector2(bounds.size.x, minf(bounds.size.y, height)).floor()
