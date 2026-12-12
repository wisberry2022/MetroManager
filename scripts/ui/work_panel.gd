extends Panel
## 게임 안의 업무 창. 창 조작은 게임 명령을 만들지 않는다.

signal close_requested
signal geometry_changed

enum Gesture { MOVE, RESIZE_RIGHT, RESIZE_LEFT }

const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const WordWrapLabel = preload("res://scripts/ui/word_wrap_label.gd")
const INSET := 12.0
const MIN_SIZE := Vector2(320, 260)
const COMPACT_WIDTH := 354.0
const WIDE_WIDTH := 720.0
const TRANSPARENCY_FIRST := 10
const RESET_PLACEMENT := 4
const TITLE_LINE_ADVANCE := 25
const HEADER_SURFACE := Color("#F3EEE3")
const BODY_SURFACE := Color("#FFFCF6")
const FOOTER_SURFACE := Color("#FAF6EB")
var _requested_position := Vector2.ZERO
var _requested_size := Vector2.ZERO
var _initialized := false
var _default_width := 0.0
var _default_height := 0.0
var _align_right := false
var _tab_disabled: Dictionary[Control, int] = {}
var _dragging := false
var _drag_pointer := Vector2.ZERO
var _drag_origin := Rect2()
var _surface: StyleBoxFlat
var _transparency := 0
var _transparency_pressed := false
var _default_top := INSET
var _center_default := false
var _height_adjusted := false
var _layout_side := -1.0

@onready var header: Control = $Inset/Stack/Header
@onready var caption_label: Label = $Inset/Stack/Header/Caption
@onready var title_label: WordWrapLabel = $Inset/Stack/Header/Title
@onready var close_button: Button = $Inset/Stack/Header/Tools/Close
@onready var settings: MenuButton = $Inset/Stack/Header/Tools/Settings
@onready var transparency: HSlider = $Inset/Stack/Header/Tools/Transparency
@onready var scroll: ReadingScroll = $Inset/Stack/Reading
@onready var body: VBoxContainer = $Inset/Stack/Reading/Body
@onready var footer: HBoxContainer = $Inset/Stack/FooterInset/Footer
@onready var _left_grip: Control = $ResizeLeft
@onready var _right_grip: Control = $ResizeRight
@onready var _transparency_value: Label = $Inset/Stack/Header/Tools/Value


func _ready() -> void:
	_surface = get_theme_stylebox("panel").duplicate()
	_surface.draw_center = false
	scroll.get_v_scroll_bar().theme_type_variation = &"WorkPanelScrollBar"
	add_theme_stylebox_override("panel", _surface)
	for band: Control in [header, scroll, footer]:
		band.item_rect_changed.connect(queue_redraw)
	transparency.value_changed.connect(_set_transparency)
	transparency.gui_input.connect(_slider_input)
	transparency.focus_entered.connect(queue_redraw)
	transparency.focus_exited.connect(queue_redraw)
	var title_font := title_label.get_theme_font("font")
	var title_size := title_label.get_theme_font_size("font_size")
	title_label.add_theme_constant_override(
		"line_spacing", TITLE_LINE_ADVANCE - roundi(title_font.get_height(title_size))
	)
	title_label.clip_text = false
	close_button.pressed.connect(func() -> void: close_requested.emit())
	header.gui_input.connect(_drag.bind(Gesture.MOVE))
	_right_grip.gui_input.connect(_drag.bind(Gesture.RESIZE_RIGHT))
	_left_grip.gui_input.connect(_drag.bind(Gesture.RESIZE_LEFT))
	_left_grip.draw.connect(_draw_grip.bind(_left_grip, true))
	_right_grip.draw.connect(_draw_grip.bind(_right_grip, false))
	for grip: Control in [_left_grip, _right_grip]:
		grip.mouse_entered.connect(grip.queue_redraw)
		grip.mouse_exited.connect(grip.queue_redraw)
	header.resized.connect(_fit_titles)
	var menu := settings.get_popup()
	menu.theme_type_variation = &"WorkPanelMenu"
	menu.add_item("왼쪽 배치", 0)
	menu.add_item("오른쪽 배치", 1)
	menu.add_item("좁은 폭 · 354", 2)
	menu.add_item("넓은 폭 · 720", 3)
	menu.add_item("기본 배치", RESET_PLACEMENT)
	menu.add_separator("배경 투명도")
	for step: int in range(10):
		menu.add_radio_check_item("%d%%" % (step * 5), TRANSPARENCY_FIRST + step)
	menu.set_item_checked(menu.get_item_index(TRANSPARENCY_FIRST), true)
	menu.id_pressed.connect(_apply_setting)
	get_parent().resized.connect(fit_workspace)
	visibility_changed.connect(_reset_drag)


func open_window(
	title: String,
	default_width: float,
	align_right: bool,
	default_height: float = 0.0,
	default_top: float = INSET,
	center_default: bool = false
) -> void:
	title_label.content = title
	_fit_titles()
	_default_width = default_width
	_default_height = default_height
	_align_right = align_right
	_default_top = default_top
	_center_default = center_default
	fit_workspace()
	show()


func reading_layout() -> Dictionary:
	return {
		"position": _requested_position,
		"size": _requested_size,
		"height_adjusted": _height_adjusted,
		"initialized": _initialized,
		"side": _layout_side,
		"transparency": transparency.value
	}


func restore_reading_layout(layout: Dictionary) -> void:
	_requested_position = layout.position
	_requested_size = layout.size
	_height_adjusted = layout.height_adjusted
	_initialized = layout.initialized
	_layout_side = layout.side
	transparency.value = layout.transparency
	fit_workspace()


func fit_workspace() -> void:
	var workspace: Vector2 = get_parent().size
	if _default_width == 0 or workspace.x <= 0 or workspace.y <= 0:
		return
	if not _initialized:
		_initialized = true
		_reset_placement(workspace)
	if not _height_adjusted and _default_height <= 0.0:
		_requested_size.y = maxf(MIN_SIZE.y, workspace.y - 2 * INSET)
	var margin := Vector2(INSET, INSET).min(workspace * 0.1)
	var available := (workspace - margin * 2).max(Vector2.ONE)
	size = _requested_size.clamp(MIN_SIZE.min(available), available)
	if _layout_side >= 0.0:
		_requested_position.x = lerpf(margin.x, workspace.x - margin.x - size.x, _layout_side)
	position = _requested_position.clamp(margin, (workspace - margin - size).max(margin))
	geometry_changed.emit()
	queue_redraw()


func _reset_placement(workspace: Vector2) -> void:
	_height_adjusted = false
	var height := _default_height if _default_height > 0 else workspace.y - 2 * INSET
	_requested_size = Vector2(_default_width, maxf(MIN_SIZE.y, height))
	_layout_side = 1.0 if _align_right else 0.0
	if _center_default:
		_layout_side = 0.5
	_requested_position.y = _default_top


func _draw() -> void:
	var alpha := 1.0 - _transparency / 100.0
	var upper := scroll.get_global_rect().position.y - get_global_rect().position.y
	var lower := scroll.get_global_rect().end.y - get_global_rect().position.y
	upper = clampf(upper, 1.0, maxf(size.y - 1.0, 1.0))
	lower = clampf(lower, upper, maxf(size.y - 1.0, upper))
	_draw_band(1.0, upper, HEADER_SURFACE, alpha)
	_draw_band(upper, lower, BODY_SURFACE, alpha)
	_draw_band(lower, size.y - 1.0, FOOTER_SURFACE, alpha)
	var divider := Color(Color("#DEDCD3"), alpha)
	draw_line(Vector2(1, upper), Vector2(size.x - 1, upper), divider)
	draw_line(Vector2(1, lower), Vector2(size.x - 1, lower), divider)
	# 컨트롤 가장자리와 초점선의 인접 표면도 불투명하게 유지한다.
	for control: Control in [transparency, settings, close_button]:
		var area := Rect2(control.get_global_position() - global_position, control.size)
		draw_rect(area.grow(5.0), HEADER_SURFACE)
		if control == transparency and transparency.has_focus():
			draw_rect(area.grow(2.0), Color("#1D63AD"), false, 3.0)


func _draw_band(top: float, bottom: float, color: Color, alpha: float) -> void:
	if bottom > top and size.x > 2.0:
		draw_rect(Rect2(1.0, top, size.x - 2.0, bottom - top), Color(color, alpha))


func _draw_grip(grip: Control, left: bool) -> void:
	var area := Rect2(Vector2.ZERO, grip.size)
	var hovered := get_viewport().gui_get_hovered_control() == grip
	grip.draw_rect(area.grow(-2.0), Color("#E9EEF5") if hovered else FOOTER_SURFACE)
	var direction := 1.0 if left else -1.0
	var corner := area.end - Vector2(6, 5)
	if left:
		corner.x = area.position.x + 6.0
	for length: float in [4.0, 8.0, 12.0]:
		grip.draw_line(
			corner - Vector2(0, length),
			corner + Vector2(direction * length, 0),
			Color("#4F5F73"),
			2.0,
			true
		)


func _fit_titles() -> void:
	if not is_node_ready() or header.size.x <= 0.0:
		return
	for label: Label in [title_label, caption_label]:
		var font := label.get_theme_font("font")
		var pixels := label.get_theme_font_size("font_size")
		var raw: String = title_label.content if label == title_label else label.text
		var ink_width := font.get_string_size(raw, HORIZONTAL_ALIGNMENT_LEFT, -1, pixels).x
		var margin := label.get_theme_stylebox("normal").get_minimum_size().x
		label.custom_minimum_size.x = minf(header.size.x, ceilf(ink_width + margin))


static func window_at(workspace: Control, point: Vector2) -> Control:
	for index: int in range(workspace.get_child_count() - 1, -1, -1):
		var child: Control = workspace.get_child(index)
		if child is Panel and child.visible and child.get_global_rect().has_point(point):
			return child
	return null


func has_open_menu() -> bool:
	return _visible_menu(self) != null


func cancel_open_menu() -> bool:
	var menu := _visible_menu(self)
	if menu == null:
		return false
	menu.hide()
	return true


func _visible_menu(parent: Node) -> PopupMenu:
	for child: Node in parent.get_children():
		if child is PopupMenu and child.visible:
			return child
		if (child is OptionButton or child is MenuButton) and child.get_popup().visible:
			return child.get_popup()
		var nested := _visible_menu(child)
		if nested != null:
			return nested
	return null


func set_tab_active(active: bool) -> void:
	if active:
		for control: Control in _tab_disabled:
			if is_instance_valid(control):
				control.focus_mode = _tab_disabled[control]
		_tab_disabled.clear()
	else:
		_limit_tab_stops(self)


func _limit_tab_stops(parent: Node) -> void:
	for child: Node in parent.get_children():
		var control := child as Control
		if control != null and control.focus_mode == Control.FOCUS_ALL:
			_tab_disabled[control] = control.focus_mode
			control.focus_mode = Control.FOCUS_CLICK
		_limit_tab_stops(child)


func _reset_drag() -> void:
	if not is_visible_in_tree():
		_dragging = false
		_transparency_pressed = false


func _drag(event: InputEvent, gesture: Gesture) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_dragging = true
			_drag_pointer = event.global_position
			_drag_origin = Rect2(position, size)
		elif _dragging:
			# 마지막 포인터 위치는 이동 이벤트가 합쳐진 경우에도 적용한다.
			_update_drag(event.global_position, gesture)
			_dragging = false
		accept_event()
	elif event is InputEventMouseMotion and _dragging:
		_update_drag(event.global_position, gesture)
		accept_event()


func _update_drag(point: Vector2, gesture: Gesture) -> void:
	var offset := point - _drag_pointer
	var workspace: Vector2 = get_parent().size
	var margin := Vector2(INSET, INSET).min(workspace * 0.1)
	var available := (workspace - margin * 2).max(Vector2.ONE)
	var minimum := MIN_SIZE.min(available)
	_requested_position = _drag_origin.position
	_requested_size = _drag_origin.size
	_layout_side = -1.0
	match gesture:
		Gesture.MOVE:
			_requested_position += offset
		Gesture.RESIZE_RIGHT:
			_requested_size.x = clampf(
				_drag_origin.size.x + offset.x, minimum.x, workspace.x - margin.x - position.x
			)
		Gesture.RESIZE_LEFT:
			var edge := _drag_origin.end.x
			_requested_position.x = clampf(
				_drag_origin.position.x + offset.x, margin.x, edge - minimum.x
			)
			_requested_size.x = edge - _requested_position.x
	if gesture != Gesture.MOVE:
		_height_adjusted = true
		_requested_size.y = clampf(
			_drag_origin.size.y + offset.y, minimum.y, workspace.y - margin.y - position.y
		)
	fit_workspace()


func _apply_setting(id: int) -> void:
	match id:
		0:
			_layout_side = 0.0
		1:
			_layout_side = 1.0
		2:
			_requested_size.x = COMPACT_WIDTH
		3:
			_requested_size.x = WIDE_WIDTH
		RESET_PLACEMENT:
			_reset_placement(get_parent().size)
		_:
			if id >= TRANSPARENCY_FIRST and id < TRANSPARENCY_FIRST + 10:
				transparency.value = (id - TRANSPARENCY_FIRST) * 5
			return
	fit_workspace()


func _slider_input(event: InputEvent) -> void:
	if not transparency.editable:
		return
	var mouse := event as InputEventMouseButton
	if mouse != null and mouse.button_index == MOUSE_BUTTON_LEFT:
		var released_on_drag := (
			_transparency_pressed and not mouse.pressed and not mouse.is_canceled()
		)
		_transparency_pressed = mouse.pressed and not mouse.is_canceled()
		if released_on_drag:
			_finish_transparency_drag(mouse.position.x)
		return
	if not event is InputEventKey or not event.pressed:
		return
	if event.keycode != KEY_HOME and event.keycode != KEY_END:
		return
	transparency.value = (
		transparency.min_value if event.keycode == KEY_HOME else transparency.max_value
	)
	transparency.accept_event()


func _finish_transparency_drag(x: float) -> void:
	# Windows 포인터 입력에서 이동 이벤트가 생략돼도 마지막 좌표로 값을 확정한다.
	var handle := transparency.get_theme_icon("grabber")
	var inset := handle.get_width() / 2.0
	if transparency.get_theme_constant("center_grabber") != 0:
		inset = 0.0
	var travel := transparency.size.x - 2.0 * inset
	if travel <= 0.0:
		return
	var ratio := clampf((x - inset) / travel, 0.0, 1.0)
	if transparency.is_layout_rtl():
		ratio = 1.0 - ratio
	transparency.value = lerpf(transparency.min_value, transparency.max_value, ratio)


func _set_transparency(value: float) -> void:
	var menu := settings.get_popup()
	menu.set_item_checked(menu.get_item_index(TRANSPARENCY_FIRST + _transparency / 5), false)
	_transparency = int(value)
	_surface.bg_color.a = 1.0 - value / 100.0
	menu.set_item_checked(menu.get_item_index(TRANSPARENCY_FIRST + _transparency / 5), true)
	_transparency_value.text = "%d%%" % _transparency
	queue_redraw()
