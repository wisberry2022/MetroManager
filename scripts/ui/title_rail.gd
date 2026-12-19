extends Control
## 타이틀 노선 좌표와 정차 중의 실제 버튼을 함께 관리한다.
## 본선 선택은 도착 시점에만 바뀐다. 환승 시 본선 선택은 그대로 유지한다.

signal chosen(action: String)

enum SavePhase { IDLE, PARKED, PRESSING, RELEASED, LOADING }

const TitleStyle = preload("res://scripts/ui/title_theme.gd")
const TRAIN = preload("res://assets/ui/title_train.svg")
const MARK = preload("res://assets/ui/title_mark.svg")
const NAMES := ["이어하기", "불러오기", "게임 시작", "환경 설정", "게임 종료"]
const RESUME := 0
const LOAD := 1
const START := 2
const SETTINGS := 3
const EXIT := 4

var saves: Array[Dictionary] = []
var selected := START
var step := 0
var lift := 0.0:
	set(value):
		lift = value
		if branch and selected == START:
			_company_buttons()
		queue_redraw()
var unlocked := false
var reason := ""
var phase := SavePhase.IDLE
var feedback: String:
	get:
		match phase:
			SavePhase.PARKED:
				return "정차 · 잠시 후 자동 선택" if saves.size() == 1 else "역명을 눌러 불러오기"
			SavePhase.PRESSING:
				return "자동 선택" if saves.size() == 1 else "저장본 선택"
			SavePhase.RELEASED:
				return "선택됨"
			SavePhase.LOADING:
				return "불러오는 중…"
		return ""
var note := ""
var moving := false
var blocked := false
var branch := false
var editing := false
var target := 0
var progress := 0.0:
	set(value):
		progress = value
		if moving and branch and selected == START:
			_company_buttons()
var keys: Dictionary[String,Button] = {}
var keyboard := false
var info_open := false
var _plain := TitleStyle.face(550, 0, false, 0.24)
var _bold := TitleStyle.face(700, 0, false, 0.24)
var _heavy := TitleStyle.face(850, -3)
var _brand := TitleStyle.face(900, -1, true, 0.36)
var _axis := Vector2.ZERO
var _gap := 0.0
var _line_gap := 0.0
var _name_size := 0
var _edge := 0.0
var _bottom := 0.0
var _back := 0.0
var _stub := 0.0


func _ready() -> void:
	for action in [
		"entry",
		"up",
		"guide",
		"down",
		"previous",
		"next",
		"back",
		"company",
		"region",
		"save",
		"left",
		"right"
	]:
		var button := Button.new()
		button.name = action
		button.mouse_default_cursor_shape = CURSOR_POINTING_HAND
		for style in ["normal", "hover", "pressed", "focus", "disabled", "hover_pressed"]:
			button.add_theme_stylebox_override(style, StyleBoxEmpty.new())
		button.pressed.connect(chosen.emit.bind(action))
		button.mouse_entered.connect(queue_redraw)
		button.mouse_exited.connect(queue_redraw)
		button.focus_entered.connect(queue_redraw)
		button.focus_exited.connect(queue_redraw)
		add_child(button)
		keys[action] = button
	resized.connect(refresh)
	refresh()


func first() -> int:
	return RESUME if not saves.is_empty() else LOAD


func _offset(i: int) -> float:
	return _gap * (float(i) + (0.26 if i == EXIT else 0.0))


func _stop(i: int) -> Vector2:
	return _axis + Vector2(0, _offset(i) - _offset(selected))


func _pan(at: int) -> float:
	return maxf(0, at - 1.45)


func _company_x() -> float:
	# 지역 선택까지 이동해도 카메라는 회사 정보 역에서 멈춘다.
	var pan := float(mini(step, 1))
	if moving:
		pan = lerpf(pan, mini(target, 1), smoothstep(0, 1, progress))
	return lerpf(_axis.x, size.x * 0.5 - _line_gap, pan)


func _spur(i: int) -> Vector2:
	if selected == START:
		return Vector2(_company_x() + _line_gap * i, _axis.y)
	return _axis + Vector2(_line_gap * (i - _pan(step)), 0)


func _width(value: String, pixels: int, face: Font) -> float:
	return face.get_string_size(value, HORIZONTAL_ALIGNMENT_LEFT, -1, pixels).x


func _place(action: String, label: String, bounds: Rect2, active: bool = true) -> void:
	var button := keys[action]
	button.position = bounds.position.round()
	button.size = bounds.size.ceil()
	button.accessibility_name = label
	button.visible = true
	button.disabled = not active or moving
	button.focus_mode = FOCUS_NONE if button.disabled else FOCUS_ALL
	button.mouse_default_cursor_shape = CURSOR_ARROW if button.disabled else CURSOR_POINTING_HAND


func refresh() -> void:
	_edge = clampf(size.x * 0.044, 28, 86)
	_bottom = clampf(size.y * 0.036, 16, 42)
	_axis = size * Vector2(0.45, 0.49)
	_gap = clampf(size.y * 0.30, 142, 360)
	_name_size = roundi(clampf(size.x * 0.037, 34, 63))
	_back = clampf(size.y * 0.15, 82, 140)
	_stub = clampf(size.x * 0.03, 34, 56)
	_line_gap = (
		minf(size.x * 0.35, maxf(size.x * 0.25, 332))
		if selected == START
		else minf(_gap * 0.77, minf(size.x * 0.27, 224))
	)
	if size.x <= 950:
		_axis.x = size.x * 0.43
		_edge = 27
	if size.x <= 680:
		_axis.x = size.x * 0.125
		_edge = 16
		_line_gap = size.x * 0.39 if selected == START else _line_gap
		_gap = clampf(size.y * 0.235, 126, 210)
	var focused := get_viewport().gui_get_focus_owner()
	for button: Button in keys.values():
		button.hide()
	if branch and selected == START:
		if _compact_form():
			_back = 114
		_company_buttons()
	elif branch:
		_place("back", "메인으로", Rect2(_axis.x + 12, _axis.y - _back, 88, 36))
		if step > 0:
			_save_buttons()
	else:
		_main_buttons()
	if (
		focused != null
		and focused.get_parent() == self
		and focused.visible
		and not focused.disabled
	):
		focused.grab_focus()
	queue_redraw()


func _main_buttons() -> void:
	var title_width := _width(NAMES[selected], _name_size, _heavy)
	var dock := _axis + Vector2(clampf(size.x * 0.036, 44, 72), 0)
	var arrow := dock + Vector2(title_width * 0.5 - 23, 0)
	var details := dock.y + _name_size * 0.55 + 6
	_place(
		"entry",
		NAMES[selected] + ", 실행",
		Rect2(_axis - Vector2(34, 34), Vector2(dock.x - _axis.x + title_width + 34, 68))
	)
	_place(
		"up", "이전 역", Rect2(arrow.x, dock.y - _name_size * 0.55 - 50, 46, 44), selected > first()
	)
	var info_height := 1.55 * _small_size() * (2 if selected == RESUME else 1)
	_place("down", "다음 역", Rect2(arrow.x, details + info_height + 6, 46, 44), selected < EXIT)
	if selected == START:
		var start := dock.x + _width("새 회사 설립", _small_size(), _plain) + maxf(12, size.x * 0.011)
		_place("guide", "플레이 안내", Rect2(start, details - 3, 85, info_height + 6))
	for direction in [-1, 1]:
		var i: int = selected + direction
		if i >= first() and i <= EXIT:
			var caption: String = NAMES[i]
			if i == LOAD and saves.is_empty():
				caption += ", 미개통. " + reason
			_place(
				"previous" if direction < 0 else "next",
				caption,
				Rect2(_stop(i) - Vector2(15, 18), Vector2(145, 36))
			)


func _company_buttons() -> void:
	_place("back", "메인으로", Rect2(_company_x() + 12, _axis.y - _back, 88, 36))
	var origin := Vector2(56, 62 + lift * lift_distance())
	_place("company", "회사 정보", Rect2(_spur(1) - origin, Vector2(112, 87)), not editing)
	var label := "지역 선택" if unlocked else "지역 선택, 회사 정보 작성 후 개통"
	_place("region", label, Rect2(_spur(2) - origin, Vector2(112, 87)), unlocked)


func _save_buttons() -> void:
	var station := _spur(step)
	var pos := _save_center()
	var half := minf(
		_width(saves[step - 1].title, _save_size(), _bold) * 0.5 + 10, minf(146, size.x * 0.34)
	)
	var manual := saves.size() > 1 and phase == SavePhase.PARKED
	_place(
		"save",
		saves[step - 1].title,
		Rect2(pos.x - half, station.y - 26, half * 2, pos.y - station.y + 48),
		phase == SavePhase.PARKED
	)
	if saves.size() > 1:
		_place("left", "이전 저장본", Rect2(pos.x - half - 44, pos.y - 22, 44, 44), manual and step > 1)
		_place(
			"right",
			"다음 저장본",
			Rect2(pos.x + half, pos.y - 22, 44, 44),
			manual and step < saves.size()
		)


func _save_size() -> int:
	return roundi(clampf(size.x * 0.0255, 21, 41))


func _save_center() -> Vector2:
	var p := _spur(step) + Vector2(0, clampf(size.y * 0.046, 27, 44) + 41)
	p.x = clampf(p.x, minf(size.x * 0.49, 203), size.x - minf(size.x * 0.49, 203))
	return p


func _small_size() -> int:
	return roundi(clampf(size.x * 0.0105, 13, 17))


func _compact_form() -> bool:
	return size.y < 720


func form_rect() -> Rect2:
	var inset := 20.0
	if size.x > 950:
		inset = 22 + _width(NAMES[SETTINGS], _small_size(), _bold) + clampf(size.x * 0.01, 12, 20)
	var width := minf(464, 2 * (_line_gap - inset))
	var y := _axis.y - _back + (43 if _compact_form() else 49)
	return Rect2(
		(size.x - width) * 0.5, y + lift_distance() * (1 - lift), width, size.y - y - _bottom - 112
	)


func lift_distance() -> float:
	return _back + clampf(size.y * 0.04, 30, 40)


func _text(
	value: String,
	pos: Vector2,
	pixels: int,
	color: Color,
	face: Font,
	centered: bool = false,
	limit: float = -1
) -> void:
	var start := pos
	if centered:
		start.x -= _width(value, pixels, face) * 0.5
	start.y += (face.get_ascent(pixels) - face.get_descent(pixels)) * 0.5
	draw_string(face, start.round(), value, HORIZONTAL_ALIGNMENT_LEFT, limit, pixels, color)


func _dot(
	pos: Vector2, radius: float, color: Color, closed: bool = false, thickness: float = 2
) -> void:
	draw_circle(pos, radius, Color("101010"), true, -1, true)
	draw_circle(pos, radius - thickness * 0.5, color, false, thickness, true)
	if closed:
		var d := Vector2(0.68, -0.68) * radius
		draw_line(pos - d, pos + d, color, 2, true)


func _lit(action: String) -> bool:
	var key := keys[action]
	return not key.disabled and (key.is_hovered() or (keyboard and key.has_focus()))


func _arrow(action: String, angle: float) -> void:
	var button := keys[action]
	var p := button.get_rect().get_center()
	var color := Color("57554e") if button.disabled else Color("dfc897")
	if _lit(action):
		color = TitleStyle.GOLD
	var points := PackedVector2Array()
	for v in [Vector2(-7, 3), Vector2(0, -4), Vector2(7, 3)]:
		points.append(p + v.rotated(angle))
	draw_polyline(points, color, 2.4, true)
	if keyboard and button.has_focus():
		draw_circle(p, 21, TitleStyle.GOLD, false, 2, true)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color.BLACK)
	var track := _motion()
	var origin: Vector2 = track.origin
	_main_track(origin)
	if branch:
		_transfer(origin)
	draw_set_transform(track.train, track.angle)
	draw_texture_rect(TRAIN, Rect2(-11, -17, 22, 34), false)
	draw_set_transform(Vector2.ZERO)
	_branding()
	if branch:
		_branch_labels()
	else:
		_menu()
	if info_open:
		draw_rect(Rect2(Vector2.ZERO, size), Color(0, 0, 0, 0.76))
	_map()


func _motion() -> Dictionary:
	var p := smoothstep(0, 1, progress) if moving else 0.0
	var origin := _axis - Vector2(0, lift * lift_distance())
	var car := origin
	var angle := 0.0
	if branch:
		var end := target if moving else step
		if selected == START:
			origin.x = _company_x()
		else:
			var pan := lerpf(_pan(step), _pan(end), p - 0.26 * p * (1 - p))
			origin.x -= pan * _line_gap
		car.x = origin.x + _line_gap * lerpf(step, end, p)
		angle = PI * 0.5
		if step == 0:
			angle *= smoothstep(0, 0.38, progress)
		elif end == 0:
			angle *= 1 - smoothstep(0.64, 1, progress)
	elif moving:
		var d := _offset(target) - _offset(selected)
		if blocked:
			var reach := (
				d * 0.37 * smoothstep(0, 0.36, progress) * (1 - smoothstep(0.61, 1, progress))
			)
			var impact := clampf((progress - 0.36) / 0.30, 0, 1)
			var shake := sin(4 * PI * impact) * pow(1 - impact, 2)
			origin.y -= reach * 0.61
			car.y += reach * 0.39 - signf(d) * minf(13, absf(d) * 0.065) * shake
			angle = deg_to_rad(5 * shake)
		else:
			car.y += d * 0.30 * p * (1 - p)
			origin.y = car.y - d * p
	return {"origin": origin, "train": car, "angle": angle}


func _track_alpha() -> float:
	if not branch:
		return 1.0
	return 0.24 if selected == START else 0.30


func _main_track(origin: Vector2) -> void:
	# 선의 RGB를 보존하고 목업의 불투명도를 한 번만 적용한다.
	var dim := _track_alpha()
	var last := origin
	for i in range(first(), EXIT + 1):
		var pos := origin + _stop(i) - _axis
		if i > first():
			if i == START and saves.is_empty():
				draw_dashed_line(last, pos, Color(Color("b8a078"), dim), 2, 7)
			else:
				draw_line(last, pos, Color(Color("d7b879"), dim), 2)
		last = pos
	if last.y < size.y:
		draw_line(last, Vector2(last.x, size.y), Color(Color("887955"), dim), 2)
	# 화면 아래쪽의 선로만 흐리게 한다. 노선도와 조작 버튼은 원래 대비를 유지한다.
	var fade := size.y * 0.26
	for n in range(32):
		draw_rect(
			Rect2(origin.x - 2, size.y - fade + n * fade / 32, 4, fade / 32 + 0.5),
			Color(0, 0, 0, float(n) / 32)
		)
	for i in range(first(), EXIT + 1):
		_draw_stop(i, origin + _stop(i) - _axis)


func _draw_stop(i: int, pos: Vector2) -> void:
	var closed := i == LOAD and saves.is_empty()
	var accent := TitleStyle.RED if i == START else TitleStyle.BLUE
	var spur := i == START or (i == LOAD and not closed)
	var dim := 1.0
	if branch and i != selected:
		dim = 0.68 if editing and i == SETTINGS else _track_alpha()
	if spur and (i != selected or not branch):
		var end := pos + Vector2(_stub, 0)
		draw_line(pos, end, Color(accent, dim), 2)
		draw_line(end, end - Vector2(0, 6), Color(accent, dim), 1)
	if i == selected:
		if branch:
			_dot(pos, 15, accent, false, 1)
			_text(NAMES[i], pos - Vector2(0, 31), _small_size(), accent, _bold, true)
		else:
			var focused := keyboard and keys.entry.has_focus()
			_dot(
				pos, 34, TitleStyle.GOLD if focused else Color("cda75f"), false, 3 if focused else 2
			)
		return
	var color := Color("a7a396") if closed else Color("e7d6b4")
	var label := TitleStyle.MUTED if closed else Color("d2cfc6")
	if (closed and blocked) or (not branch and _lit("previous" if i < selected else "next")):
		color = TitleStyle.GOLD
		label = TitleStyle.GOLD
	_dot(pos, 8, Color(color, dim), closed)
	if absi(i - selected) == 1:
		if moving and not branch and i == target and not blocked:
			dim *= 1 - smoothstep(0.48, 0.78, smoothstep(0, 1, progress))
		var offset := _stub + 6 if spur else 22.0
		if i == SETTINGS and branch and selected == START and size.x <= 950:
			offset = -18 - _width(NAMES[i], _small_size(), _bold)
		_text(NAMES[i], pos + Vector2(offset, 0), _small_size(), Color(label, dim), _bold)


func _transfer(origin: Vector2) -> void:
	var company := selected == START
	var color := TitleStyle.RED if company else TitleStyle.BLUE
	var count := 2 if company else saves.size()
	var first_stop := origin + Vector2(_line_gap, 0)
	var last := origin + Vector2(_line_gap * count, 0)
	draw_line(origin + Vector2(15, 0), first_stop, color, 2)
	if company and not unlocked:
		draw_dashed_line(first_stop, last, color, 2, 7)
	elif count > 1:
		draw_line(first_stop, last, color, 2)
	for i in range(1, count + 1):
		var pos := origin + Vector2(_line_gap * i, 0)
		var active := i == step and not moving
		var key := "company" if i == 1 else "region"
		var highlight := _lit(key if company else "save")
		_dot(
			pos,
			26 if active else 7.5,
			color,
			company and i == 2 and not unlocked,
			3 if highlight else 2
		)
		if company:
			var distance := 46 if active else 26
			if editing and i == 1:
				distance = -47
			_text(
				"회사 정보" if i == 1 else "지역 선택",
				pos - Vector2(0, distance),
				18 if active else 13,
				color,
				_bold,
				true
			)
		elif not active:
			_text(
				_fit(saves[i - 1].title, _line_gap - 8, 12, _plain),
				pos - Vector2(0, 26),
				12,
				color,
				_plain,
				true
			)


func _fit(value: String, width: float, pixels: int, face: Font) -> String:
	if _width(value, pixels, face) <= width:
		return value
	var end := mini(value.length(), ceili(width))
	while end > 0 and _width(value.left(end) + "…", pixels, face) > width:
		end -= 1
	return value.left(end) + "…"


func _branding() -> void:
	var height := clampf(size.x * 0.038, 34, 67)
	var pixels := roundi(clampf(size.x * 0.0445, 36, 85))
	var pos := Vector2(_edge, clampf(size.y * 0.07, 24, 75) + pixels * 0.51)
	if size.x <= 680:
		pos = Vector2(_axis.x + 22, 40)
		pixels = roundi(clampf(size.x * 0.065, 27, 36))
		height = 30
	draw_texture_rect(MARK, Rect2(pos - Vector2(0, height / 2), Vector2.ONE * height), false)
	pos.x += height + clampf(size.x * 0.01, 9, 17)
	# 시스템 대체 글꼴에서도 두 색의 로고 폭과 심벌의 세로 중심을 맞춘다.
	var split := _width("Metro", pixels, _brand) - 4
	var width := split + _width("Manager", pixels, _brand)
	var stretch := clampf(7.04 * pixels / width, 0.85, 1.15)
	draw_set_transform((pos - Vector2(0, pixels * 0.06)).round(), 0, Vector2(stretch, 1))
	_text("Metro", Vector2.ZERO, pixels, TitleStyle.PAPER, _brand)
	_text("Manager", Vector2(split, 0), pixels, TitleStyle.GOLD, _brand)
	draw_set_transform(Vector2.ZERO)


func _menu() -> void:
	var dim := Color(1, 1, 1, 0.23 if moving and not blocked else 1.0)
	var dock := _axis + Vector2(clampf(size.x * 0.036, 44, 72), 0)
	var color := TitleStyle.GOLD if keys.entry.is_hovered() and not moving else TitleStyle.PAPER
	_text(NAMES[selected], dock, _name_size, color * dim, _heavy)
	var caption := ""
	match selected:
		RESUME:
			caption = saves[0].company + " · " + saves[0].day
		LOAD:
			caption = "저장본 %d개 · 오른쪽 환승" % saves.size()
		START:
			caption = "새 회사 설립"
		SETTINGS:
			caption = "표시 · 소리 · 조작"
		EXIT:
			caption = "Windows로 돌아갑니다."
	var small := _small_size()
	var pos := dock + Vector2(0, _name_size * 0.55 + 6 + small * 0.775)
	_text(caption, pos, small, Color("c9c4b9") * dim, _plain)
	if selected == RESUME:
		_text(
			"마지막 저장 " + saves[0].time,
			pos + Vector2(0, small * 1.55),
			small - 1,
			TitleStyle.MUTED * dim,
			_plain
		)
	if selected == START:
		var start := Vector2(keys.guide.position.x, pos.y)
		var pixels := clampi(roundi(size.x * 0.0095), 12, 15)
		var length := _width("플레이 안내", pixels, _bold)
		_text(
			"플레이 안내",
			start,
			pixels,
			(TitleStyle.GOLD if _lit("guide") else Color("e4c791")) * dim,
			_bold
		)
		draw_line(start + Vector2(0, 11), start + Vector2(length, 11), Color("8a724b") * dim)
		if keyboard and keys.guide.has_focus():
			var focus := Rect2(start - Vector2(5, 14), Vector2(length + 10, 28))
			draw_rect(focus, TitleStyle.GOLD, false, 2)
	_arrow("up", 0)
	_arrow("down", PI)
	if not note.is_empty():
		_text(note, Vector2(dock.x, keys.down.position.y + 61), 13, TitleStyle.GOLD, _plain)


func _branch_labels() -> void:
	var back := keys.back.position + Vector2(10, 18)
	var tint := TitleStyle.GOLD if _lit("back") else Color("e4c791")
	draw_polyline(
		PackedVector2Array([back + Vector2(3, -5), back - Vector2(2, 0), back + Vector2(3, 5)]),
		tint,
		1.8,
		true
	)
	_text("메인으로", back + Vector2(15, 0), 13, tint, _plain)
	if selected != LOAD:
		return
	if moving:
		_text(note, back + Vector2(96, 0), 12, TitleStyle.MUTED, _plain)
		return
	var record := saves[step - 1]
	var at := _save_center()
	var pressed := phase == SavePhase.PRESSING
	var pixels := _save_size()
	var title := _fit(record.title, minf(280, size.x * 0.66), pixels, _bold)
	_text(
		"저장본 %d / %d" % [step, saves.size()], at - Vector2(0, 32), 12, Color("c3ad82"), _plain, true
	)
	var color := TitleStyle.GOLD if _lit("save") else TitleStyle.PAPER
	if pressed:
		var bounds := Vector2(_width(title, pixels, _bold) + 14, pixels + 10)
		draw_rect(Rect2(at - bounds * 0.5 + Vector2(0, 3), bounds), TitleStyle.GOLD)
		color = Color("17120b")
	_text(title, at + Vector2(0, 3 if pressed else 0), pixels, color, _bold, true)
	if saves.size() > 1:
		_arrow("left", -PI * 0.5)
		_arrow("right", PI * 0.5)
	_text(
		record.company + " · " + record.day, at + Vector2(0, 35), 13, Color("c9c4b9"), _plain, true
	)
	_text("마지막 저장 " + record.time, at + Vector2(0, 54), 12, TitleStyle.MUTED, _plain, true)
	_text(feedback, at + Vector2(0, 80), 13, TitleStyle.GOLD, _plain, true)


func _map_rect() -> Rect2:
	var gap := clampf(size.x * 0.0525, 62, 76)
	var height := 43 + clampf(size.x * 0.009, 12, 13) * 1.35
	var extent := Vector2(gap * (NAMES.size() - first()), height)
	return Rect2(size - Vector2(_edge, _bottom) - extent, extent)


func _map() -> void:
	var bounds := _map_rect()
	var corner := bounds.position
	var p := corner + Vector2(10, 10)
	draw_polyline(
		PackedVector2Array([p, p + Vector2(4, 0), p + Vector2(7, -6), p + Vector2(10, -6)]),
		TitleStyle.GOLD,
		1.5,
		true
	)
	_dot(p, 2.5, TitleStyle.GOLD, false, 1)
	_dot(p + Vector2(10, -6), 2.5, TitleStyle.GOLD, false, 1)
	_text("메뉴 노선도", corner + Vector2(27, 7), 11, Color("cbc4b6"), _bold)
	var count := NAMES.size() - first()
	var gap := bounds.size.x / count
	var pixels := roundi(clampf(size.x * 0.009, 12, 13))
	var begin := corner + Vector2(gap * 0.5, 30)
	for i in range(count - 1):
		var a := begin + Vector2(i * gap, 0)
		if i == 0 and saves.is_empty():
			draw_dashed_line(a, a + Vector2(gap, 0), Color("9c8c6c"), 2, 4)
		else:
			draw_line(a, a + Vector2(gap, 0), Color("82785f"), 2)
	for i in range(count):
		var spot := begin + Vector2(i * gap, 0)
		var active := selected == first() + i
		var closed := i == 0 and saves.is_empty()
		_dot(spot, 8 if active else 5, TitleStyle.GOLD if active else Color("a49c8d"), closed)
		var tint := TitleStyle.MUTED if closed else Color("d5d1c8")
		_text(
			NAMES[first() + i],
			spot + Vector2(0, 13 + pixels * 0.675),
			pixels,
			TitleStyle.GOLD if active else tint,
			_bold if active else _plain,
			true
		)
