extends VBoxContainer
## P01 목록의 행 하나를 하나의 읽기 동작으로 제공한다.

signal opened(id: String)

const Wrap = preload("res://scripts/ui/word_wrap_label.gd")
const HEADINGS := ["공고 · 사업", "발주기관", "마감", "상태"]

var buttons: Dictionary[String, Button] = {}
var compact := false
var _header: PanelContainer
var _cells: Dictionary[String, Array] = {}
var _grids: Dictionary[String, GridContainer] = {}


func _ready() -> void:
	name = "TenderList"
	_header = PanelContainer.new()
	_header.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_header.theme_type_variation = &"ClosingSummary"
	var surface := _header.get_theme_stylebox("panel").duplicate() as StyleBoxFlat
	surface.bg_color = Color("#E7EDF4")
	_header.add_theme_stylebox_override("panel", surface)
	add_child(_header)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 8)
	_header.add_child(grid)
	for heading: String in HEADINGS:
		grid.add_child(_cell(heading))
	resized.connect(_fit)
	_fit()


func present(rows: Array[Array], selected: String) -> void:
	var ids := rows.map(func(values: Array) -> String: return values[0])
	for id: String in buttons.keys():
		if id not in ids:
			var button := buttons[id]
			remove_child(button)
			button.queue_free()
			buttons.erase(id)
			_grids.erase(id)
			_cells.erase(id)
	for index: int in rows.size():
		var values: Array = rows[index]
		var id: String = values[0]
		if not buttons.has(id):
			_create_row(id)
		var button := buttons[id]
		if button.get_index() != index + 1:
			move_child(button, index + 1)
		var fields: Array[String] = [
			"%s / %s\n사업 %s" % [id, values[1], values[2]], values[3], "T%s" % values[4], values[5]
		]
		button.accessibility_name = (
			"%s, 발주기관 %s, 마감 게임분 %s, 상태 %s"
			% [fields[0].replace("\n", " · "), fields[1], fields[2], fields[3]]
		)
		button.set_pressed_no_signal(selected == id)
		var cells := _cells[id]
		for column: int in fields.size():
			cells[column].content = fields[column] + ("   ›" if column == 0 else "")
		_render_row(id)
	_header.visible = not compact and not buttons.is_empty()


func _create_row(id: String) -> void:
	var button := Button.new()
	button.name = "TenderRow_" + id
	button.toggle_mode = true
	button.mouse_force_pass_scroll_events = true
	for style: String in ["normal", "hover", "pressed", "hover_pressed"]:
		var line := StyleBoxFlat.new()
		line.bg_color = Color("#fffcf6") if style == "normal" else Color("#e9eef5")
		line.border_width_bottom = 1
		line.border_color = Color("#deddd4") if style == "normal" else Color("#4f5f73")
		button.add_theme_stylebox_override(style, line)
	button.pressed.connect(opened.emit.bind(id))
	add_child(button)
	buttons[id] = button
	var margin := MarginContainer.new()
	margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	for side in ["left", "right", "top", "bottom"]:
		margin.add_theme_constant_override("margin_" + side, 8)
	button.add_child(margin)
	margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	var grid := GridContainer.new()
	grid.add_theme_constant_override("h_separation", 8)
	grid.add_theme_constant_override("v_separation", 2)
	grid.mouse_filter = Control.MOUSE_FILTER_IGNORE
	margin.add_child(grid)
	_grids[id] = grid
	var fields: Array[Label] = []
	for index: int in HEADINGS.size():
		var cell := _cell("")
		if index == 0:
			cell.add_theme_font_size_override("font_size", 14)
			cell.add_theme_color_override("font_color", Color("#203e6a"))
		elif index == 3:
			cell.add_theme_stylebox_override("normal", get_theme_stylebox("panel", "ReportMetric"))
		cell.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		fields.append(cell)
		grid.add_child(cell)
	_cells[id] = fields
	grid.minimum_size_changed.connect(_fit_row.bind(id))


func _cell(value: String) -> Wrap:
	var label := Wrap.new()
	label.content = value
	label.theme_type_variation = &"CompactReadingText"
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return label


func _fit() -> void:
	var narrow := size.x <= 450.0
	if narrow == compact:
		return
	compact = narrow
	_header.visible = not compact and not buttons.is_empty()
	for id: String in buttons:
		_render_row(id)


func _render_row(id: String) -> void:
	_grids[id].columns = 1 if compact else HEADINGS.size()
	for column: int in HEADINGS.size():
		var label: Wrap = _cells[id][column]
		var value: String = label.content
		var prefix: String = HEADINGS[column] + " "
		if column > 0 and value.begins_with(prefix):
			value = value.trim_prefix(prefix)
		label.content = prefix + value if compact and column > 0 else value
	_fit_row(id)


func _fit_row(id: String) -> void:
	if not buttons.has(id):
		return
	var button := buttons[id]
	var height := maxf(34.0, _grids[id].get_combined_minimum_size().y + 16.0)
	if not is_equal_approx(button.custom_minimum_size.y, height):
		button.custom_minimum_size.y = height
