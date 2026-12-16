extends ColorRect
## 본선 안내와 작성값 확인창. 취소를 항상 첫 번째 초점으로 사용한다.

signal answered(intent: String, accepted: bool)

const TitleStyle = preload("res://scripts/ui/title_theme.gd")
const FOCUS_SPACE := 6
const GUIDE := [
	"도시의 교통수요를 확인합니다.",
	"공공입찰에 참여하거나 회사가 직접 노선을 제안합니다.",
	"노선을 시공하고 시험운행과 안전검증을 거칩니다.",
	"개통한 뒤 첫 결산을 확인합니다."
]

var cancel: Button
var confirm: Button
var intent := ""
var keyboard := false:
	set(value):
		keyboard = value
		_close.add_theme_stylebox_override("focus", _focus_style if value else _empty_style)
var _panel := PanelContainer.new()
var _header := HBoxContainer.new()
var _focus_style := TitleStyle.box(Color.TRANSPARENT, TitleStyle.GOLD, 2)
var _empty_style := StyleBoxEmpty.new()
var _inset := MarginContainer.new()
var _body := VBoxContainer.new()
var _heading := TitleStyle.label("", 20, TitleStyle.PAPER, true)
var _details := TitleStyle.label("", 14, Color("dfdcd3"))
var _actions := HBoxContainer.new()
var _close := TitleStyle.action("×", false, true)
var _return := TitleStyle.action("‹  메인으로", false, true)
var _scroll := ScrollContainer.new()


func _ready() -> void:
	set_anchors_and_offsets_preset(PRESET_FULL_RECT)
	add_child(_panel)
	_panel.add_child(_scroll)
	_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
	_scroll.follow_focus = true
	# 바깥쪽 초점선이 스크롤 영역 경계에서 잘리지 않게 한다.
	_focus_style.set_expand_margin_all(FOCUS_SPACE)
	_inset.size_flags_horizontal = SIZE_EXPAND_FILL
	for side in ["left", "right", "top", "bottom"]:
		_inset.add_theme_constant_override("margin_" + side, FOCUS_SPACE)
	_scroll.add_child(_inset)
	_inset.add_child(_body)
	_body.add_child(_header)
	var marker := Control.new()
	marker.size_flags_horizontal = SIZE_EXPAND_FILL
	marker.draw.connect(_draw_marker.bind(marker))
	_header.add_child(marker)
	_close.custom_minimum_size = Vector2(34, 34)
	_close.accessibility_name = "타이틀로 돌아가기"
	_close.add_theme_font_size_override("font_size", 23)
	_close.size_flags_horizontal = SIZE_SHRINK_END
	_close.pressed.connect(answer.bind(false))
	_header.add_child(_close)
	_heading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_heading.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_body.add_child(_heading)
	_details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_details.add_theme_font_override("font", TitleStyle.face(500, 0, false, 0.18))
	_details.add_theme_constant_override("line_spacing", 11)
	_body.add_child(_details)
	_actions.alignment = BoxContainer.ALIGNMENT_END
	_actions.add_theme_constant_override("separation", 9)
	_body.add_child(_actions)
	cancel = TitleStyle.action("취소")
	cancel.pressed.connect(answer.bind(false))
	_actions.add_child(cancel)
	confirm = TitleStyle.action("확인", true)
	confirm.pressed.connect(answer.bind(true))
	_actions.add_child(confirm)
	var ring := _focus_style.duplicate() as StyleBoxFlat
	ring.set_corner_radius_all(7)
	cancel.add_theme_stylebox_override("focus", ring)
	confirm.add_theme_stylebox_override("focus", ring)
	_return.pressed.connect(answer.bind(false))
	add_child(_return)
	resized.connect(_arrange)
	_inset.minimum_size_changed.connect(_arrange)
	hide()


func _draw_marker(marker: Control) -> void:
	var at := Vector2(7, marker.size.y / 2)
	marker.draw_circle(at, 6.5, TitleStyle.GOLD, false, 1, true)
	marker.draw_circle(at, 3, TitleStyle.GOLD, true, -1, true)


func ask(kind: String, draft: bool) -> void:
	intent = kind
	match kind:
		"fold":
			_heading.text = "작성한 내용을 유지하고 회사 정보 역으로 돌아갈까요?"
			cancel.text = "취소"
			confirm.text = "확인"
		"edit":
			_heading.text = "회사 정보 입력 단계로 돌아갈까요?"
			cancel.text = "계속 작성"
			confirm.text = "회사 정보 입력 단계로 돌아가기"
		"leave":
			_heading.text = "작성한 회사 정보를 버리고 게임 시작 역으로 돌아갈까요?" if draft else "게임 시작 역으로 돌아갈까요?"
			cancel.text = "계속 작성" if draft else "취소"
			confirm.text = "작성 내용 버리고 나가기" if draft else "메인으로"
	_open(false)


func explain(title: String, content: String = "") -> void:
	intent = "info"
	_heading.text = title
	_details.text = content
	if title == "플레이 안내":
		var lines := PackedStringArray()
		for i in range(GUIDE.size()):
			lines.append("  %d. %s" % [i + 1, GUIDE[i]])
		_details.text = "\n".join(lines)
	_open(true)


func _open(info: bool) -> void:
	# 안내는 본선과 노선도 사이에 배경을 그려 노선도 대비를 유지한다.
	color = Color.TRANSPARENT if info else Color(0, 0, 0, 0.65)
	var style := TitleStyle.panel(Color("131515"), Color("555349"), TitleStyle.GOLD, 17, 17)
	if info:
		style = TitleStyle.panel(Color("141414"), Color("615b4d"), TitleStyle.GOLD, 21, 18)
		style.content_margin_bottom = 34
	_panel.add_theme_stylebox_override("panel", style)
	_body.add_theme_constant_override("separation", 13 if info else 22)
	_header.visible = info
	_return.visible = info
	_details.visible = info
	_actions.visible = not info
	_heading.custom_minimum_size.y = 0 if info else 30
	_heading.add_theme_constant_override("line_spacing", 5)
	_heading.add_theme_font_size_override("font_size", 28 if info else 20)
	accessibility_name = _heading.text
	show()
	_arrange()
	_scroll.scroll_vertical = 0
	if info:
		_close.grab_focus()
	else:
		cancel.grab_focus()


func _arrange() -> void:
	var info := intent == "info"
	var width := minf(440 if info else 410, size.x - 32)
	var top := size.y * 0.49 - clampf(size.y * 0.15, 82, 140) + 44 if info else 16.0
	var bottom := size.y - (110 if info else 16)
	var required := (
		_inset.get_combined_minimum_size().y
		+ _panel.get_theme_stylebox("panel").get_minimum_size().y
	)
	_panel.size = Vector2(width, minf(required, maxf(0, bottom - top)))
	_panel.position = Vector2((size.x - width) * 0.5, (top + bottom - _panel.size.y) * 0.5).round()
	if info:
		_return.position = Vector2(size.x * 0.45 + 12, top - 44)


func focus_list() -> Array:
	return [_close, _return] if intent == "info" else [cancel, confirm]


func answer(accepted: bool) -> void:
	if not visible:
		return
	hide()
	answered.emit(intent, accepted)
