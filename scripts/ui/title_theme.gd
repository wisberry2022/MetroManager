extends RefCounted
## DSG-013/014의 타이틀 전용 색상·글꼴. 기존 S01 테마는 변경하지 않는다.

const PAPER := Color("fff4dd")
const GOLD := Color("ffd17c")
const RED := Color("ff665f")
const BLUE := Color("75b9e9")
const MUTED := Color("b2aea5")


static func face(
	weight: int = 400, spacing: int = 0, latin: bool = false, strength: float = 0.0
) -> FontVariation:
	var system := SystemFont.new()
	system.font_names = PackedStringArray(
		(
			["Archivo Black", "Arial Black", "Segoe UI"]
			if latin
			else ["Noto Sans KR", "Malgun Gothic", "Segoe UI"]
		)
	)
	system.font_weight = weight
	var result := FontVariation.new()
	result.base_font = system
	result.spacing_glyph = spacing
	result.variation_embolden = strength
	return result


static func box(fill: Color, edge: Color, width: int = 1) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = edge
	style.set_border_width_all(width)
	style.set_corner_radius_all(2)
	return style


static func panel(fill: Color, edge: Color, top: Color, x: int, y: int) -> StyleBoxFlat:
	var style := box(fill, edge)
	style.border_width_top = 2
	style.border_color = top
	style.border_width_bottom = 0
	style.border_width_left = 0
	style.border_width_right = 0
	style.set_content_margin_all(y)
	style.content_margin_left = x
	style.content_margin_right = x
	style.shadow_color = edge
	style.shadow_size = 1
	return style


static func label(value: String, pixels: int, color: Color = PAPER, bold: bool = false) -> Label:
	var item := Label.new()
	item.text = value
	item.mouse_filter = Control.MOUSE_FILTER_IGNORE
	item.add_theme_font_size_override("font_size", pixels)
	item.add_theme_color_override("font_color", color)
	if bold:
		item.add_theme_font_override("font", face(700, 0, false, 0.3))
	return item


static func action(value: String, primary: bool = false, plain: bool = false) -> Button:
	var button := Button.new()
	button.text = value
	button.custom_minimum_size = Vector2(0, 36)
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.add_theme_font_override("font", face(650, 0, false, 0.3))
	button.add_theme_font_size_override("font_size", 13)
	var edge := Color.TRANSPARENT if plain else Color("766b54")
	var normal := box(GOLD if primary else Color.TRANSPARENT, GOLD if primary else edge)
	normal.content_margin_left = 0 if plain else 15
	normal.content_margin_right = normal.content_margin_left
	var hover := normal.duplicate() as StyleBoxFlat
	hover.bg_color = Color("ffe4aa") if primary else Color("30291b")
	button.add_theme_stylebox_override("normal", normal)
	button.add_theme_stylebox_override("hover", hover)
	button.add_theme_stylebox_override("pressed", hover)
	var disabled := normal.duplicate() as StyleBoxFlat
	disabled.bg_color = Color("292b29")
	disabled.border_color = Color("454642")
	button.add_theme_stylebox_override("disabled", disabled)
	var ring := box(Color.TRANSPARENT, Color("563907") if primary else GOLD, 2)
	ring.set_expand_margin_all(-2 if primary else 0)
	button.add_theme_stylebox_override("focus", ring)
	for state in ["font_color", "font_focus_color", "font_hover_color", "font_pressed_color"]:
		button.add_theme_color_override(state, Color("171308") if primary else Color("e4c791"))
	button.add_theme_color_override("font_disabled_color", Color("a09e96"))
	return button
