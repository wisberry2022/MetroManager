extends Panel
## 게임 안의 업무 창. 창 조작은 게임 명령을 만들지 않는다.

signal close_requested
signal geometry_changed

const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const INSET := 12.0
const MIN_SIZE := Vector2(320, 260)
const COMPACT_WIDTH := 354.0
const WIDE_WIDTH := 720.0
const TRANSPARENCY_FIRST := 10

var _requested_position := Vector2.ZERO
var _requested_size := Vector2.ZERO
var _initialized := false
var _default_width := 0.0
var _default_height := 0.0
var _align_right := false
var _tab_disabled: Dictionary[Control, int] = {}
var _dragging := false
var _drag_pointer := Vector2.ZERO
var _drag_origin := Vector2.ZERO
var _surface: StyleBoxFlat
var _transparency := 0

@onready var title_label: Label = $Inset/Stack/Header/Title
@onready var close_button: Button = $Inset/Stack/Header/Close
@onready var settings: MenuButton = $Inset/Stack/Header/Settings
@onready var scroll: ReadingScroll = $Inset/Stack/Reading
@onready var body: VBoxContainer = $Inset/Stack/Reading/Body
@onready var footer: HBoxContainer = $Inset/Stack/Footer


func _ready() -> void:
	_surface = get_theme_stylebox("panel").duplicate()
	add_theme_stylebox_override("panel", _surface)
	title_label.clip_text = false
	title_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	close_button.pressed.connect(func() -> void: close_requested.emit())
	$Inset/Stack/Header.gui_input.connect(_drag.bind(false))
	$Inset/Stack/Footer/Resize.gui_input.connect(_drag.bind(true))
	var menu := settings.get_popup()
	menu.add_item("왼쪽 배치", 0)
	menu.add_item("오른쪽 배치", 1)
	menu.add_item("좁은 폭 · 354", 2)
	menu.add_item("넓은 폭 · 720", 3)
	menu.add_separator("배경 투명도")
	for step: int in range(10):
		menu.add_radio_check_item("%d%%" % (step * 5), TRANSPARENCY_FIRST + step)
	menu.set_item_checked(menu.get_item_index(TRANSPARENCY_FIRST), true)
	menu.id_pressed.connect(_apply_setting)
	get_parent().resized.connect(fit_workspace)
	visibility_changed.connect(_reset_drag)


func open_window(
	title: String, default_width: float, align_right: bool, default_height: float = 0.0
) -> void:
	title_label.text = title
	_default_width = default_width
	_default_height = default_height
	_align_right = align_right
	fit_workspace()
	show()


func fit_workspace() -> void:
	var workspace: Vector2 = get_parent().size
	if _default_width == 0 or workspace.x <= 0 or workspace.y <= 0:
		return
	if not _initialized:
		_initialized = true
		var height := _default_height if _default_height > 0 else workspace.y - 2 * INSET
		_requested_size = Vector2(_default_width, maxf(MIN_SIZE.y, height))
		_requested_position = Vector2(
			workspace.x - _default_width - INSET if _align_right else INSET, INSET
		)
	var margin := Vector2(INSET, INSET).min(workspace * 0.1)
	var available := (workspace - margin * 2).max(Vector2.ONE)
	size = _requested_size.clamp(MIN_SIZE.min(available), available)
	position = _requested_position.clamp(margin, (workspace - margin - size).max(margin))
	geometry_changed.emit()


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


func _drag(event: InputEvent, resize_window: bool) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_dragging = true
			_drag_pointer = event.global_position
			_drag_origin = size if resize_window else position
		elif _dragging:
			# 마지막 포인터 위치는 이동 이벤트가 합쳐진 경우에도 적용한다.
			_update_drag(event.global_position, resize_window)
			_dragging = false
		accept_event()
	elif event is InputEventMouseMotion and _dragging:
		_update_drag(event.global_position, resize_window)
		accept_event()


func _update_drag(point: Vector2, resize_window: bool) -> void:
	var offset := point - _drag_pointer
	if resize_window:
		_requested_size = _drag_origin + offset
	else:
		_requested_position = _drag_origin + offset
	fit_workspace()


func _apply_setting(id: int) -> void:
	match id:
		0:
			_requested_position.x = INSET
		1:
			_requested_position.x = get_parent().size.x - size.x - INSET
		2:
			_requested_size.x = COMPACT_WIDTH
		3:
			_requested_size.x = WIDE_WIDTH
		_:
			if id < TRANSPARENCY_FIRST or id >= TRANSPARENCY_FIRST + 10:
				return
			var menu := settings.get_popup()
			menu.set_item_checked(menu.get_item_index(TRANSPARENCY_FIRST + _transparency), false)
			_transparency = id - TRANSPARENCY_FIRST
			menu.set_item_checked(menu.get_item_index(id), true)
			_surface.bg_color.a = 1.0 - _transparency * 0.05
	fit_workspace()
