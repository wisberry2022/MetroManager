extends ScrollContainer
## 각 스크롤의 실제 읽기 이동을 복귀 이력에 반영한다.

var reading_generation: int = 0
var _wheel_at_outer_control: bool = false


func _ready() -> void:
	var bar := get_v_scroll_bar()
	gui_input.connect(_observe_wheel)
	bar.gui_input.connect(_observe_wheel)
	bar.scrolling.connect(_on_vertical_scroll)
	if not mouse_force_pass_scroll_events:
		bar.mouse_force_pass_scroll_events = false


func _input(_event: InputEvent) -> void:
	_wheel_at_outer_control = false


func mark_reading_move() -> void:
	reading_generation += 1
	follow_focus = false


static func is_wheel(event: InputEvent) -> bool:
	return (
		event is InputEventMouseButton
		and event.button_index >= MOUSE_BUTTON_WHEEL_UP
		and event.button_index <= MOUSE_BUTTON_WHEEL_RIGHT
	)


func _observe_wheel(event: InputEvent) -> void:
	if is_wheel(event) and event.pressed:
		# GUI 입력 직후 엔진이 이동을 처리한다. 경계에서 멈춘 입력도 같은 프레임에 해제한다.
		_wheel_at_outer_control = true
		set_deferred("_wheel_at_outer_control", false)


func _on_vertical_scroll() -> void:
	if _wheel_at_outer_control:
		_wheel_at_outer_control = false
		mark_reading_move()


## W05 읽기 키만 소비한다. 보조 검수 호스트도 이 제어를 그대로 재사용한다.
static func read_key(scroll: ScrollContainer, panel: Control, event: InputEvent) -> bool:
	if event is InputEventMouseButton and panel.is_visible_in_tree():
		scroll.follow_focus = true
		return false
	if not event is InputEventKey or not event.pressed or not panel.is_visible_in_tree():
		return false
	if event.keycode == KEY_TAB:
		scroll.follow_focus = true
		return false
	if event.alt_pressed or event.meta_pressed or event.shift_pressed:
		return false
	if event.keycode not in [KEY_PAGEUP, KEY_PAGEDOWN, KEY_HOME, KEY_END]:
		return false
	if event.ctrl_pressed and event.keycode not in [KEY_HOME, KEY_END]:
		return false
	var owner := panel.get_viewport().gui_get_focus_owner()
	if owner == null or not panel.is_ancestor_of(owner):
		return false
	if owner is OptionButton or owner is LineEdit or owner is TextEdit or owner is Slider:
		return false
	# 읽기 중 화면 밖의 기존 포커스로 자동 복귀하지 않게 한다.
	scroll.follow_focus = false
	var bar := scroll.get_v_scroll_bar()
	var limit := maxi(0, int(bar.max_value - bar.page))
	var step := maxi(1, int(scroll.size.y * 0.8))
	match event.keycode:
		KEY_HOME:
			scroll.scroll_vertical = 0
		KEY_END:
			scroll.scroll_vertical = limit
		KEY_PAGEUP:
			scroll.scroll_vertical = maxi(0, scroll.scroll_vertical - step)
		KEY_PAGEDOWN:
			scroll.scroll_vertical = mini(limit, scroll.scroll_vertical + step)
	return true


func log_focus(sequence: int, session: RefCounted, owner: Control, region: Control) -> void:
	var record := {
		"sequence": sequence,
		"fixture_label": session.fixture_label,
		"minute": session.pipeline.clock.minute,
		"view_revision": session.revision,
		"owner_path": str(owner.get_path()),
		"owner_rect": str(owner.get_global_rect()),
		"region_path": str(region.get_path()),
		"region_rect": str(region.get_global_rect()),
		"scroll_rect": str(get_global_rect()),
		"scroll": scroll_vertical,
		"window_raw": [get_window().size.x, get_window().size.y],
		"viewport_rect": str(get_viewport().get_visible_rect())
	}
	print("DEV021_OBS01_PRODUCT_FOCUS ", JSON.stringify(record))
