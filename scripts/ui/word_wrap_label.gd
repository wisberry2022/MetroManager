extends Label
## 문구의 기존 공백을 우선 사용해 한글 어절과 숫자·단위를 한 줄에 둔다.

var content: String:
	set(value):
		if content == value:
			return
		content = value
		accessibility_name = value
		_fit_lines()


func _ready() -> void:
	autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	resized.connect(_fit_lines)
	theme_changed.connect(_fit_lines)
	_fit_lines()


func _fit_lines() -> void:
	if not is_inside_tree():
		return
	var font := get_theme_font("font")
	var pixels := get_theme_font_size("font_size")
	var width := floorf(size.x - get_theme_stylebox("normal").get_minimum_size().x)
	if width <= 0.0:
		text = content
		return
	var lines := PackedStringArray()
	for paragraph: String in content.split("\n"):
		var line := ""
		for word: String in paragraph.split(" "):
			var next := word if line.is_empty() else line + " " + word
			var ink := font.get_string_size(next, HORIZONTAL_ALIGNMENT_LEFT, -1, pixels).x
			if not line.is_empty() and ink > width:
				lines.append(line)
				line = word
			else:
				line = next
		lines.append(line)
	# 한 어절 자체가 폭보다 긴 경우에는 Label의 기본 줄바꿈으로 끝 글자를 보존한다.
	var display := "\n".join(lines)
	if display != text:
		text = display
