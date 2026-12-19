extends SceneTree
## TEST_ONLY. 저장 공급과 시간 경계는 별도 인스턴스에서 검사한다. 제품 실행 단축키는 없다.

const Title = preload("res://scenes/title.tscn")
const Screen = preload("res://scripts/ui/title_screen.gd")
const Rail = preload("res://scripts/ui/title_rail.gd")
const NameInput = preload("res://scripts/ui/title_name_input.gd")
const ONE := {"title": "온빛선 첫 개통", "company": "온빛도시철도", "day": "18일차", "time": "2026.12.11 18:42"}
const TWO := {"title": "서림선 시운전", "company": "서림교통", "day": "7일차", "time": "2026.12.09 09:16"}

var _view: Screen
var _rail: Rail
var _opened: Array[Dictionary] = []
var _checks := 0
var _failed := 0


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(1152, 648)
	_check(
		ProjectSettings.get_setting("application/run/main_scene") == "res://scenes/title.tscn",
		"title is default"
	)
	await _transfer_layout()
	await _fresh()
	await _main()
	await _ime()
	await _company()
	await _saves()
	_view.free()
	print("DEV040 checks=", _checks, " failed=", _failed)
	quit(1 if _failed > 0 else 0)


func _fresh(supported: bool = false, records: Array[Dictionary] = []) -> void:
	if is_instance_valid(_view):
		_view.free()
	_view = Title.instantiate()
	if supported:
		_view.configure_saves(true, records)
	_opened.clear()
	_view.save_requested.connect(_opened.append)
	root.add_child(_view)
	_view.set_process(false)
	_view.reduced = false
	_rail = _view.rail
	await _layout()


func _layout() -> void:
	for i in range(5):
		await process_frame


func _check(condition: bool, what: String) -> void:
	_checks += 1
	if not condition:
		_failed += 1
		printerr("FAIL ", what)


func _key(code: Key, shift: bool = false) -> void:
	for down in [true, false]:
		var key := InputEventKey.new()
		key.keycode = code
		key.shift_pressed = shift
		key.pressed = down
		root.push_input(key, true)


func _click(control: Control) -> void:
	var at := control.get_global_rect().get_center()
	var motion := InputEventMouseMotion.new()
	motion.position = at
	root.push_input(motion, true)
	for down in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.position = at
		event.global_position = at
		event.pressed = down
		root.push_input(event, true)


func _tick(seconds: float = 1.0) -> void:
	_view._process(seconds)


func _transfer_layout() -> void:
	await _fresh()
	_check(_rail._map_rect().size.round() == Vector2(248, 59), "four menu stops")
	_check(_rail._motion().origin.is_equal_approx(Vector2(518.4, 317.52)), "initial main")
	_key(KEY_ENTER)
	_tick(0.39)
	_check_pan(381.2, 547.2)
	_tick()
	_tick()
	await _layout()
	_check_pan(244, 576)
	_check(_rail.keys.region.get_rect().get_center().x == 908, "region hit area")
	var form := _view.form
	_key(KEY_TAB)
	_key(KEY_TAB)
	_key(KEY_TAB, true)
	await _layout()
	_check(form._errors[0].visible and form._errors[1].visible, "both errors visible")
	_check(not form._scroll.get_v_scroll_bar().visible, "both errors fit")
	_check(form._scroll.get_global_rect().encloses(form.next.get_global_rect()), "error footer")
	_check(form.get_rect().get_center().x == 576, "form centered")
	var label_end := 244 + 22 + _rail._width("환경 설정", _rail._small_size(), _rail._bold)
	_check(form.position.x >= label_end + 12, "settings clearance")
	_check(_rail._map_rect().position.y - form.get_rect().end.y >= 48, "menu clearance")
	var wide := Rail.new()
	root.add_child(wide)
	wide.size = Vector2(1437, 732)
	wide.branch = true
	wide.step = 1
	wide.refresh()
	_check(wide._map_rect().size.round() == Vector2(302, 60), "wide menu")
	_check(wide.form_rect().get_center().x == 718.5, "wide form centered")
	_check(wide._motion().train.x == 718.5, "wide train centered")
	wide.free()


func _check_pan(junction: float, car: float) -> void:
	var motion := _rail._motion()
	_check(is_equal_approx(motion.origin.x, junction), "main track x")
	_check(is_equal_approx(motion.train.x, car), "train x")
	_check(_rail.keys.back.position.x == roundf(junction + 12), "back follows junction")
	_check(
		_rail.keys.company.get_rect().get_center().x == roundf(junction + 332), "company hit area"
	)
	_check(_rail.selected == Rail.START, "menu highlights game start")


func _main() -> void:
	_check(_rail.selected == Rail.START and _rail.first() == Rail.LOAD, "unsupported initial")
	for key in [KEY_1, KEY_2, KEY_3, KEY_4]:
		_key(key)
	_check(_rail.saves.is_empty() and _rail.selected == Rail.START, "no demo keys")
	_click(_rail.keys.up)
	_tick(0.35)
	_check(_rail.blocked and _rail.moving and _rail.selected == Rail.START, "blocked recoil")
	_key(KEY_ENTER)
	_tick()
	_check(_rail.note == "현재 버전에서는 게임 진행을 저장할 수 없습니다.", "exact disabled reason")
	_check(_rail.keys.entry.has_focus() and not _rail.branch, "return to start")
	_key(KEY_TAB)
	_check(_rail.keys.guide.has_focus() and _rail.keyboard, "first tab to guide")
	_key(KEY_ENTER)
	await _layout()
	_check(_rail.note.is_empty() and _rail.info_open, "no leaked notice")
	_check(_view.dialog.visible and _view.dialog.intent == "info", "guide")
	var guide_height := _view.dialog._panel.size.y
	_check(_view.dialog._close.has_focus(), "keyboard close focus")
	_check_focus_ring(_view.dialog._close)
	_key(KEY_ESCAPE)
	_check(not _view.dialog.visible and _rail.keys.guide.has_focus(), "guide return")
	_key(KEY_ENTER)
	_check(_view.dialog.visible and not _rail.branch, "enter reopens guide")
	_click(_view.dialog._close)
	_check(_rail.keys.guide.has_focus(), "close restores origin")
	_click(_rail.keys.guide)
	_click(_view.dialog._return)
	_check(_rail.keys.guide.has_focus(), "return link restores origin")
	_key(KEY_TAB, true)
	_check(_rail.keys.entry.has_focus(), "reverse from guide")
	_key(KEY_DOWN)
	_tick(0.4)
	_key(KEY_ENTER)
	_click(_rail.keys.entry)
	_check(_rail.selected == Rail.START, "selection held in transit")
	_tick()
	_check(_rail.selected == Rail.SETTINGS and not _view.dialog.visible, "discard extra execution")
	_click(_rail.keys.down)
	_tick()
	_key(KEY_DOWN)
	_check(
		_rail.selected == Rail.EXIT and not _rail.moving and _rail.keys.down.disabled, "last stop"
	)
	_click(_rail.keys.previous)
	_tick()
	_check(_view.dialog.visible and _rail.selected == Rail.SETTINGS, "neighbor click executes")
	await _layout()
	_check(_view.dialog._panel.size.y < guide_height, "settings fits shorter content")
	_check(not _view.dialog._scroll.get_v_scroll_bar().visible, "no settings overflow")
	_key(KEY_ESCAPE)
	_check(_rail.keys.entry.has_focus(), "settings returns to station")
	_click(_rail.keys.previous)
	_tick()
	_check(_rail.branch and _rail.moving and _rail.step == 0, "neighbor starts transfer")
	_key(KEY_ENTER)
	_tick()
	await _layout()


func _check_focus_ring(button: Button) -> void:
	var ring := button.get_theme_stylebox("focus") as StyleBoxFlat
	var visible_area := _view.dialog._scroll.get_global_rect()
	var outline := button.get_global_rect().grow(6)
	_check(
		ring != null and ring.expand_margin_top == 6 and ring.border_width_top == 2, "outer focus"
	)
	_check(visible_area.encloses(outline), "unclipped focus")


func _write(field: LineEdit, value: String) -> void:
	field.grab_focus()
	field.edit()
	field.clear()
	for character in value:
		var key := InputEventKey.new()
		key.unicode = character.unicode_at(0)
		key.pressed = true
		root.push_input(key, true)


func _ime() -> void:
	var field := _view.form.fields[0] as NameInput
	for part in ["ㅎ", "하", "한", "", "ㅂ", "비", "빛", "", "ㄱ", "교", "굩", "", "토", "통", ""]:
		field._update_composition(part)
	_check(field.text == "한빛교", "recover only intermediate Hangul commits")
	await _layout()
	field._update_composition("ㄱ")
	_check(field.text == "한빛교", "end of composition is not replayed")
	field._reset_composition()
	field.clear()
	_check(NameInput._commit_prefix("강", "오") == "가", "resyllabification")
	_check(NameInput._commit_prefix("닭", "가") == "달", "compound coda")
	_check(NameInput._commit_prefix("한", "ㄴ") == "한", "retain coda")
	_check(NameInput._commit_prefix("ab", "ㄱ").is_empty(), "ignore non-Hangul")
	_check(NameInput._commit_prefix("한", "a").is_empty(), "ignore other composition")
	await _ime_click()


func _ime_result(syllable: String) -> void:
	var key := InputEventKey.new()
	key.keycode = KEY_UNKNOWN
	key.unicode = syllable.unicode_at(0)
	key.pressed = true
	root.push_input(key, true)


func _ime_click() -> void:
	var name := _view.form.fields[0] as NameInput
	var ceo := _view.form.fields[1] as NameInput
	_write(name, "한빛교통")
	_write(ceo, "가")
	ceo._update_composition("온")
	ceo._update_composition("")
	_click(name)
	_ime_result("온")
	await _layout()
	_check(ceo.text == "가온" and name.text == "한빛교통", "CEO commit before company click")
	_check(name.has_focus() and name.is_editing(), "company click keeps editing")
	_write(ceo, "가")
	_write(name, "한빛교")
	name._update_composition("통")
	name._update_composition("")
	_click(ceo)
	_ime_result("통")
	await _layout()
	_check(name.text == "한빛교통" and ceo.text == "가", "company commit before CEO click")
	_check(ceo.has_focus() and ceo.is_editing(), "CEO click keeps editing")
	var previous := ceo.text
	_ime_result("온")
	_check(ceo.text == previous + "온", "next input stays in new field")
	_write(name, "한빛교통")
	_write(ceo, "가온")
	ceo._update_composition("길")
	ceo._update_composition("")
	_ime_result("길")
	_click(name)
	await _layout()
	_check(ceo.text == "가온길" and name.text == "한빛교통", "commit first does not duplicate")
	_write(name, "한교통")
	name.caret_column = 1
	name._update_composition("빛")
	name._update_composition("")
	_click(ceo)
	_ime_result("빛")
	await _layout()
	_check(name.text == "한빛교통" and ceo.text == "가온길", "commit at original caret")
	ceo._update_composition("a")
	ceo._update_composition("")
	_click(name)
	_check(name.has_focus(), "non-Hangul click stays synchronous")
	_click(ceo)
	_check(ceo.has_focus(), "plain click stays synchronous")
	_view.form.clear_draft()
	name.grab_focus()
	name.edit()


func _company() -> void:
	var form := _view.form
	var name := form.fields[0]
	var ceo := form.fields[1]
	_check(form.visible and name.has_focus() and name.is_editing(), "arrival focus")
	_check(not form._scroll.get_v_scroll_bar().visible, "no initial form overflow")
	_check(form._scroll.get_global_rect().encloses(form.next.get_global_rect()), "initial footer")
	_check(not form.has_draft() and form.next.disabled and _rail.keys.region.disabled, "closed")
	var initial_width := name.size.x
	_write(name, " 　")
	_key(KEY_TAB)
	await _layout()
	_check(ceo.has_focus() and not name.accessibility_description.is_empty(), "empty blur")
	_check(name.size.x == initial_width, "stable field width")
	_check(form._scroll.get_global_rect().encloses(form.next.get_global_rect()), "visible footer")
	_write(ceo, "  한결  ")
	_key(KEY_TAB, true)
	_check(name.has_focus(), "reverse tab")
	_write(name, "  새봄철도  ")
	_key(KEY_LEFT)
	_check(name.caret_column == name.text.length() - 1 and _rail.step == 1, "native caret")
	_key(KEY_ENTER)
	_check(name.has_focus() and _rail.editing and not form.complete(), "no enter submit")
	_key(KEY_TAB)
	_key(KEY_TAB)
	_check(form._tip.visible, "keyboard tip")
	_key(KEY_SPACE)
	_check(form.choices[0].button_pressed and form.complete(), "city")
	_check(
		_rail.unlocked and not form.next.disabled and not _rail.keys.region.disabled, "opened both"
	)
	_key(KEY_RIGHT)
	_check(
		form.choices[1].button_pressed and not form.choices[0].button_pressed, "private exclusive"
	)
	_click(form.choices[0])
	_check(not form._tip.visible, "mouse selection closes tip")
	_click(form.choices[1].get_parent().get_child(1))
	_check(form._tip.visible, "help button")
	_click(form.choices[1])
	_check(not form._tip.visible and form.choices[1].button_pressed, "dismiss tip after help")
	_key(KEY_TAB, true)
	_key(KEY_TAB, true)
	_write(ceo, "  ")
	_check(
		not _rail.unlocked and form.next.disabled and _rail.keys.region.disabled, "relocked both"
	)
	_write(ceo, " 한결 ")
	_check(form.complete() and not _rail.moving, "no automatic departure")
	ceo.grab_focus()
	ceo.caret_column = 2
	ceo.select(1, 3)
	_key(KEY_ESCAPE)
	await _layout()
	_check(_view.dialog.cancel.has_focus(), "cancel first")
	_check_focus_ring(_view.dialog.cancel)
	_key(KEY_ESCAPE)
	_check(
		ceo.has_focus() and ceo.caret_column == 2 and ceo.get_selected_text() == "한결",
		"restore selection"
	)
	_click(form.back)
	await _layout()
	_check(_view.dialog.intent == "fold" and _view.dialog.visible, "back asks")
	_key(KEY_TAB)
	_key(KEY_ENTER)
	_check(
		not form.visible and _rail.keys.company.has_focus() and form.complete(), "fold keeps values"
	)
	_key(KEY_ENTER)
	_tick()
	await _layout()
	_check(name.has_focus() and name.text == "  새봄철도  ", "reopen")
	_check(_rail.keys.region.get_global_rect().end.y < form.position.y, "lift hitbox")
	_click(_rail.keys.region)
	_tick(0.28)
	_check_pan(244, 742)
	_tick()
	_check_pan(244, 908)
	_check(
		_rail.step == 2 and not form.visible and name.text == "새봄철도" and ceo.text == "한결",
		"region and trim"
	)
	_key(KEY_ENTER)
	_check(_rail.keys.region.has_focus() and not _rail.moving, "region terminus")
	_key(KEY_ESCAPE)
	await _layout()
	_check(_view.dialog.intent == "edit" and _view.dialog.cancel.has_focus(), "region asks")
	_check_focus_ring(_view.dialog.cancel)
	_check_focus_ring(_view.dialog.confirm)
	_check(
		_view.dialog.confirm.global_position.x - _view.dialog.cancel.get_global_rect().end.x == 9,
		"confirmation gap"
	)
	_key(KEY_ESCAPE)
	_check(_rail.step == 2 and not _view.dialog.visible, "region cancel")
	_key(KEY_ESCAPE)
	_key(KEY_TAB)
	_key(KEY_ENTER)
	_tick()
	await _layout()
	_check(form.visible and name.has_focus() and form.complete(), "edit immediately on return")
	_click(form.next)
	_tick()
	_check(_rail.step == 2, "depart button")
	_click(_rail.keys.company)
	_tick(0.28)
	_check_pan(244, 742)
	_tick()
	await _layout()
	_check(_rail.editing and name.has_focus(), "return by company stop")
	_click(_rail.keys.back)
	await _layout()
	_key(KEY_ESCAPE)
	_check(name.has_focus() and form.complete(), "cancel discard")
	_click(_rail.keys.back)
	await _layout()
	_click(_view.dialog.confirm)
	_tick(0.24)
	_check_pan(381.2, 547.2)
	_tick()
	_check(is_equal_approx(_rail._motion().origin.x, 518.4), "main restored")
	_check(not form.has_draft() and not _rail.branch and _rail.keys.entry.has_focus(), "discard")
	_key(KEY_ENTER)
	_tick()
	_check(form.visible and not form.complete() and form.next.disabled, "fresh again")
	_key(KEY_ESCAPE)
	_key(KEY_TAB)
	_key(KEY_ENTER)
	_key(KEY_ESCAPE)
	_check(_view.dialog.confirm.text == "메인으로", "leave empty draft")
	_key(KEY_TAB)
	_key(KEY_ENTER)
	_tick()
	_check(_rail.keys.entry.has_focus() and not _rail.branch, "empty draft return")


func _saves() -> void:
	await _fresh(true)
	_click(_rail.keys.previous)
	_tick()
	_check(_rail.note == "저장된 게임이 없습니다." and not _rail.branch, "empty distinct")
	await _fresh(true, [ONE, TWO])
	_check(_rail._map_rect().size.round() == Vector2(310, 59), "five menu stops")
	_key(KEY_UP)
	_check(_rail.selected == Rail.RESUME and not _rail.moving, "resume top")
	_key(KEY_ENTER)
	_check(_opened == [ONE] and _view.dialog.visible, "resume recent")
	_key(KEY_ESCAPE)
	_key(KEY_DOWN)
	_tick()
	_key(KEY_ENTER)
	_tick()
	_tick(3)
	_check(_rail.step == 1 and _rail.selected == Rail.LOAD and _opened.size() == 1, "manual wait")
	_key(KEY_LEFT)
	_check(not _rail.moving and _rail.keys.left.disabled, "save left end")
	_click(_rail.keys.right)
	_key(KEY_ENTER)
	_tick()
	_key(KEY_RIGHT)
	_check(not _rail.moving and _rail.step == 2 and _opened.size() == 1, "save right end")
	_check(_rail._motion().train.is_equal_approx(_rail._spur(2)), "save train and stop")
	_check(_rail.keys.back.position.x == 530, "save back stays on main axis")
	_key(KEY_LEFT)
	_tick()
	_key(KEY_RIGHT)
	_tick()
	_click(_rail.keys.save)
	_finish_selection()
	_check(_opened == [ONE, TWO], "manual chosen exactly once")
	_key(KEY_ESCAPE)
	_tick()
	_check(not _rail.branch and _rail.selected == Rail.LOAD, "back to load")
	_key(KEY_ENTER)
	_tick()
	_click(_rail.keys.back)
	_tick()
	_check(not _rail.branch and _rail.keys.entry.has_focus(), "back button")
	_key(KEY_ENTER)
	_tick()
	_key(KEY_ENTER)
	_key(KEY_ENTER)
	_finish_selection()
	_check(_opened == [ONE, TWO, ONE], "manual enter and no repeat")
	for quiet in [false, true]:
		await _fresh(true, [ONE])
		_view.reduced = quiet
		_click(_rail.keys.next)
		_tick()
		_tick()
		_tick(0.84)
		_check(_rail.feedback == "정차 · 잠시 후 자동 선택" and _opened.is_empty(), "single 840ms")
		_key(KEY_ESCAPE)
		_tick()
		_tick(4)
		_check(_opened.is_empty() and not _rail.branch, "cancel timer")
		_key(KEY_ENTER)
		_tick()
		_key(KEY_ENTER)
		_check(_rail.step == 1 and not _rail.moving and _opened.is_empty(), "single stays parked")
		_tick(0.851)
		_check(_rail.feedback == "자동 선택", "single 851ms")
		_finish_selection()
		_check(_opened == [ONE], "single exact once")


func _finish_selection() -> void:
	_tick(0.281)
	_check(_rail.feedback == "선택됨", "selected state")
	_tick(0.241)
	_check(_rail.feedback == "불러오는 중…", "loading state")
	_tick(0.951)
	_tick(2)
