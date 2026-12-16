extends Control
## PLN-075/079. 현재 제품은 저장 미지원이며 실제 운영·저장 로직을 호출하지 않는다.

signal save_requested(record: Dictionary)

const Rail = preload("res://scripts/ui/title_rail.gd")
const Form = preload("res://scripts/ui/title_company_form.gd")
const Dialog = preload("res://scripts/ui/title_dialog.gd")
const TitleStyle = preload("res://scripts/ui/title_theme.gd")

var rail := Rail.new()
var form := Form.new()
var dialog := Dialog.new()
var reduced := false
var _duration := 0.0
var _execute_on_arrival := false
var _selection_delay := 0.0
var _lift_time := 0.0
var _lift_from := 0.0
var _info_origin: Button
var _saved_focus: Control
var _pointer_focus: Control
var _caret := 0
var _range := Vector2i(-1, -1)


## 저장 공급 경계. 새 타이틀 인스턴스를 트리에 추가하기 전에 유효한 최근 순으로 전달한다.
func configure_saves(supported: bool, records: Array[Dictionary]) -> void:
	if is_inside_tree():
		return
	rail.reason = "저장된 게임이 없습니다." if supported else "현재 버전에서는 게임 진행을 저장할 수 없습니다."
	rail.saves.clear()
	if supported:
		rail.saves.assign(records.duplicate(true))
	rail.selected = Rail.START if rail.saves.is_empty() else Rail.RESUME


func _ready() -> void:
	get_window().title = "MetroManager"
	theme = Theme.new()
	theme.default_font = TitleStyle.face()
	theme.default_font_size = 14
	if rail.reason.is_empty():
		rail.reason = "현재 버전에서는 게임 진행을 저장할 수 없습니다."
	reduced = DisplayServer.accessibility_should_reduce_animation()
	add_child(rail)
	rail.set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	rail.chosen.connect(_activate)
	form.hide()
	add_child(form)
	form.validity_changed.connect(_refresh_lock)
	form.depart.connect(_depart)
	form.fold.connect(_ask.bind("fold"))
	add_child(dialog)
	dialog.answered.connect(_answered)
	dialog.visibility_changed.connect(_dialog_changed)
	rail.keys.entry.grab_focus()


func _dialog_changed() -> void:
	rail.info_open = dialog.visible and dialog.intent == "info"
	rail.queue_redraw()


func _refresh_lock(value: bool) -> void:
	if rail.unlocked == value:
		return
	rail.unlocked = value
	if rail.branch:
		rail.refresh()


func _process(delta: float) -> void:
	if rail.moving:
		rail.progress = minf(1, rail.progress + delta / _duration)
		rail.queue_redraw()
		if rail.progress >= 1:
			_arrive()
	elif _selection_delay > 0:
		_selection_delay -= delta
		if _selection_delay <= 0:
			_selection_tick()
	if _lift_time > 0:
		_lift_time = maxf(0, _lift_time - delta)
		var t := 1.0 - pow(_lift_time / 0.3, 3)
		rail.lift = lerpf(_lift_from, 1.0 if rail.editing else 0.0, t)
		rail.queue_redraw()
	if form.visible:
		form.arrange(rail.form_rect())
		form.modulate.a = clampf(rail.lift * 1.6, 0.15, 1)


func _set_editing(value: bool) -> void:
	rail.editing = value
	_lift_from = rail.lift
	_lift_time = 0.0 if reduced else 0.3
	if reduced:
		rail.lift = 1.0 if value else 0.0
	if value:
		form.arrange(rail.form_rect())
		form.begin()
	else:
		form.end()


func _start(target: int, seconds: float) -> void:
	rail.moving = true
	rail.progress = 0.0
	rail.target = target
	_duration = seconds
	_selection_delay = 0.0
	rail.refresh()


func _move(direction: int, execute: bool) -> void:
	var to := rail.selected + direction
	if to < rail.first() or to > Rail.EXIT:
		return
	rail.blocked = to == Rail.LOAD and rail.saves.is_empty()
	_execute_on_arrival = execute and not rail.blocked
	rail.note = rail.reason if rail.blocked else ""
	rail.accessibility_description = rail.note
	var seconds := 0.69 if rail.blocked else 0.65
	if reduced:
		seconds = 0.26 if rail.blocked else 0.001
	_start(to, seconds)


func _transfer(to: int) -> void:
	if rail.editing:
		_set_editing(false)
	var seconds := 0.78 if not rail.branch else 0.56
	rail.branch = true
	rail.note = ""
	rail.phase = Rail.SavePhase.IDLE
	if rail.selected == Rail.LOAD:
		if to == 0:
			rail.note = "본선으로 복귀 중…"
		elif rail.step == 0:
			rail.note = "첫 저장본으로 환승 중…"
		else:
			rail.note = rail.saves[to - 1].title + " 방면"
	if to == 0:
		seconds = clampf(rail.step * 0.48, 0.16, 0.86)
	if reduced:
		seconds = 0.18 if rail.selected == Rail.LOAD else 0.001
	_start(to, seconds)


func _arrive() -> void:
	rail.moving = false
	if rail.branch:
		rail.step = rail.target
		rail.branch = rail.step > 0
		rail.note = ""
		if rail.branch:
			_park()
			return
	elif not rail.blocked:
		rail.selected = rail.target
	rail.blocked = false
	rail.refresh()
	rail.keys.entry.grab_focus()
	if _execute_on_arrival:
		_execute_on_arrival = false
		_enter()


func _park() -> void:
	if rail.selected == Rail.LOAD:
		var single := rail.saves.size() == 1
		rail.phase = Rail.SavePhase.PARKED
		_selection_delay = 0.85 if single else 0.0
		rail.refresh()
		rail.keys.save.grab_focus()
	elif rail.step == 1:
		_set_editing(true)
		rail.refresh()
	else:
		rail.refresh()
		rail.keys.region.grab_focus()


func _selection_tick() -> void:
	match rail.phase:
		Rail.SavePhase.PARKED:
			rail.phase = Rail.SavePhase.PRESSING
			_selection_delay = 0.28
		Rail.SavePhase.PRESSING:
			rail.phase = Rail.SavePhase.RELEASED
			_selection_delay = 0.24
		Rail.SavePhase.RELEASED:
			rail.phase = Rail.SavePhase.LOADING
			_selection_delay = 0.95
		Rail.SavePhase.LOADING:
			rail.phase = Rail.SavePhase.IDLE
			_request(rail.step - 1)
	rail.refresh()


func _request(index: int) -> void:
	var record := rail.saves[index]
	var title := "저장본 불러오기" if rail.branch else "이어하기"
	var info := "%s\n%s · %s\n마지막 저장 %s" % [record.title, record.company, record.day, record.time]
	dialog.explain(title, info)
	save_requested.emit(record.duplicate(true))


func _enter() -> void:
	match rail.selected:
		Rail.RESUME:
			_request(0)
		Rail.START, Rail.LOAD:
			_transfer(1)
		Rail.SETTINGS:
			dialog.explain("환경 설정", "표시·소리·조작 환경을 여는 진입점입니다.")
		Rail.EXIT:
			get_tree().quit()


func _activate(action: String) -> void:
	if rail.moving or dialog.visible:
		return
	match action:
		"entry":
			_enter()
		"up", "previous", "next", "down":
			_move(-1 if action in ["up", "previous"] else 1, action in ["previous", "next"])
		"guide":
			rail.note = ""
			rail.accessibility_description = ""
			_info_origin = rail.keys.guide
			dialog.explain("플레이 안내")
		"back":
			if rail.selected == Rail.LOAD:
				_transfer(0)
			else:
				_ask("leave")
		"left", "right", "save":
			_save_action(action)
		"company":
			if rail.step == 2:
				_transfer(1)
			else:
				_park()
		"region":
			_depart()


func _save_action(action: String) -> void:
	if rail.saves.size() <= 1 or _selection_delay > 0:
		return
	if action == "save":
		_selection_tick()
		return
	var to := rail.step + (-1 if action == "left" else 1)
	if to >= 1 and to <= rail.saves.size():
		_transfer(to)


func _depart() -> void:
	if rail.step == 1 and not rail.moving and not dialog.visible and form.complete():
		form.trim_names()
		_transfer(2)


func _ask(kind: String) -> void:
	if dialog.visible or rail.moving:
		return
	_saved_focus = get_viewport().gui_get_focus_owner()
	if _pointer_focus != null:
		_saved_focus = _pointer_focus
		_pointer_focus = null
	form.suspend(true)
	dialog.ask(kind, form.has_draft())


func _remember(field: LineEdit) -> void:
	_caret = field.caret_column
	_range = Vector2i(-1, -1)
	if field.has_selection():
		_range = Vector2i(field.get_selection_from_column(), field.get_selection_to_column())


func _answered(intent: String, accepted: bool) -> void:
	if intent == "info":
		if rail.branch:
			_transfer(0)
		elif _info_origin != null:
			_info_origin.grab_focus()
			_info_origin = null
		else:
			rail.keys.entry.grab_focus()
		return
	form.suspend(false)
	if not accepted:
		if _saved_focus != null:
			_saved_focus.grab_focus()
			if _saved_focus is LineEdit:
				var field := _saved_focus as LineEdit
				field.edit()
				field.caret_column = _caret
				if _range.x >= 0:
					field.select(_range.x, _range.y)
		return
	match intent:
		"fold":
			_set_editing(false)
			rail.refresh()
			rail.keys.company.grab_focus()
		"edit":
			_transfer(1)
		"leave":
			form.clear_draft()
			_transfer(0)


func _escape() -> void:
	if dialog.visible:
		dialog.answer(false)
	elif rail.branch:
		if rail.selected == Rail.LOAD:
			_transfer(0)
		elif rail.editing:
			_ask("fold")
		elif rail.step == 2:
			_ask("edit")
		else:
			_ask("leave")


func _tab(focus: Control, reverse: bool) -> void:
	var order: Array = []
	if dialog.visible:
		order = dialog.focus_list()
	elif not rail.branch:
		order = [rail.keys.up, rail.keys.entry, rail.keys.guide, rail.keys.down]
	else:
		if rail.editing:
			order.append_array(form.fields)
			order.append_array(form.choices)
			order.append_array([form.next, form.back])
		for button: Button in rail.keys.values():
			order.append(button)
	var usable := order.filter(
		func(b: Control) -> bool:
			return (
				b.is_visible_in_tree()
				and b.focus_mode != FOCUS_NONE
				and not (b is BaseButton and b.disabled)
			)
	)
	if not usable.is_empty():
		var index := usable.find(focus)
		usable[posmod(index + (-1 if reverse else 1), usable.size())].grab_focus()


func _input(event: InputEvent) -> void:
	if rail.moving and (event is InputEventKey or event is InputEventMouseButton):
		get_viewport().set_input_as_handled()
		return
	var focus := get_viewport().gui_get_focus_owner()
	if event is InputEventMouseButton and event.pressed:
		rail.keyboard = false
		form.keyboard = false
		dialog.keyboard = false
		_pointer_focus = null
		if rail.editing and not dialog.visible:
			if (
				form.back.get_global_rect().has_point(event.position)
				or rail.keys.back.get_global_rect().has_point(event.position)
			):
				_pointer_focus = focus
				if focus is LineEdit:
					_remember(focus)
		rail.queue_redraw()
	elif event is InputEventKey and event.pressed:
		if _key(event, focus):
			get_viewport().set_input_as_handled()


func _key(event: InputEventKey, focus: Control) -> bool:
	var code := event.keycode
	_pointer_focus = null
	if focus is LineEdit:
		if focus.has_ime_text():
			return false
		_remember(focus)
		if code not in [KEY_ESCAPE, KEY_TAB]:
			return false
	rail.keyboard = true
	form.keyboard = true
	dialog.keyboard = true
	rail.queue_redraw()
	if event.echo:
		return (
			code
			in [
				KEY_ENTER,
				KEY_KP_ENTER,
				KEY_SPACE,
				KEY_ESCAPE,
				KEY_UP,
				KEY_DOWN,
				KEY_LEFT,
				KEY_RIGHT
			]
		)
	if code == KEY_ESCAPE:
		_escape()
	elif dialog.visible and code in [KEY_LEFT, KEY_RIGHT, KEY_UP, KEY_DOWN]:
		_tab(focus, code in [KEY_LEFT, KEY_UP])
	elif code == KEY_TAB:
		_tab(focus, event.shift_pressed)
	elif code in [KEY_ENTER, KEY_KP_ENTER, KEY_SPACE]:
		_accept(focus)
	elif not dialog.visible and not rail.branch and code in [KEY_UP, KEY_DOWN]:
		_move(-1 if code == KEY_UP else 1, false)
	elif (
		not dialog.visible
		and rail.branch
		and rail.selected == Rail.LOAD
		and code in [KEY_LEFT, KEY_RIGHT]
	):
		_save_action("left" if code == KEY_LEFT else "right")
	elif (
		rail.editing
		and not dialog.visible
		and focus in form.choices
		and code in [KEY_LEFT, KEY_RIGHT]
	):
		var choice := form.choices[0 if code == KEY_LEFT else 1]
		choice.grab_focus()
		choice.button_pressed = true
	else:
		return false
	return true


func _accept(focus: Control) -> void:
	if focus in form.choices:
		focus.button_pressed = true
	elif focus is Button and focus.is_visible_in_tree() and not focus.disabled:
		focus.pressed.emit()
	elif not dialog.visible and not rail.branch:
		_enter()
