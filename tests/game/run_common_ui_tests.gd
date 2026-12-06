extends SceneTree
## DEV-031. 실제 main의 공통 UI와 기존 게임 공급을 검사한다.

const Main = preload("res://scenes/main.tscn")
const WordWrapLabel = preload("res://scripts/ui/word_wrap_label.gd")

var _checks := 0
var _failures := 0
var _host: Control
var _output := ""


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	var maximized := "--maximized" in OS.get_cmdline_user_args()
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--output="):
			_output = argument.trim_prefix("--output=")
	if not _output.is_empty():
		DirAccess.make_dir_recursive_absolute(_output)
	root.size = Vector2i(1280, 720)
	root.content_scale_size = Vector2i(1152, 648)
	root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND
	if maximized:
		root.mode = Window.MODE_MAXIMIZED
	var main := Main.instantiate()
	root.add_child(main)
	await _layout()
	_host = main.get_child(main.get_child_count() - 1)
	_host.set_process(false)
	var plan: Panel = _host._plan_window
	var map: Control = _host.map_view
	var authorities: Dictionary = _host.session.snapshot()
	var window_rect: Rect2 = plan.get_global_rect()
	var map_rect: Rect2 = map.get_global_rect()
	_check("approved graph", map.markers.size() == 12 and authorities.edges.size() == 17)
	_check("asset status", _host._labels.asset_status.text == "자산 평가 자료 미공급")
	_check("asset help hit area", _host.controls.open_assets.size >= Vector2(32, 32))
	var time_panel: Control = _host.find_child("TimePanel", true, false)
	_check("time panel reference span", time_panel != null and time_panel.size.x == 363.0)
	_check("DR02 map origin", is_equal_approx(map_rect.position.y, 108.0))
	for key: String in ["open_plan", "open_business", "open_company", "open_finance"]:
		var button: Button = _host.controls[key]
		_check("workbar target " + key, button.size == Vector2(42, 38))
	for station: String in ["S08", "S12"]:
		var marker: Button = map.markers[station]
		_check(
			"station hit box " + station,
			(
				marker.size == Vector2(32, 32)
				and marker.get_rect().get_center().is_equal_approx(map._point(station))
			)
		)
		_check(
			"station read identity " + station,
			marker.accessibility_name.contains(station) and marker.tooltip_text.contains("D08")
		)
	_check("layout trigger reference span", is_equal_approx(plan.settings.size.x, 97.0))
	_check("title 20", plan.title_label.get_theme_font_size("font_size") == 20)
	var title_font: Font = plan.title_label.get_theme_font("font")
	var title_advance: int = (
		roundi(title_font.get_height(20)) + plan.title_label.get_theme_constant("line_spacing")
	)
	_check("title line advance 25", title_advance == 25)
	_check("header controls 32", plan.settings.size.y == 32 and plan.close_button.size.y == 32)
	_check(
		"footer fixed after reading",
		plan.footer.position.y >= 0 and not plan.scroll.is_ancestor_of(plan.footer)
	)
	await _capture("00-S01")

	var left: Control = plan.get_node("ResizeLeft")
	var right: Control = plan.get_node("ResizeRight")
	var x: float = plan.position.x
	_drag(plan.title_label, Vector2(-32, 8))
	await _layout()
	_check("header drag", plan.position.x < x)
	var right_edge: float = plan.get_rect().end.x
	_drag(left, Vector2(-30, -28))
	await _layout()
	_check("left grip anchors right", is_equal_approx(plan.get_rect().end.x, right_edge))
	_check("left grip resizes", plan.size.x > window_rect.size.x)
	var left_edge: float = plan.position.x
	_drag(right, Vector2(-22, -12))
	await _layout()
	_check("right grip anchors left", is_equal_approx(plan.position.x, left_edge))
	_check("right grip resizes", plan.size.x < window_rect.size.x + 20)
	var y: float = plan.position.y
	_drag(plan.title_label, Vector2(0, 10))
	await _layout()
	_check("vertical header drag", plan.position.y > y)
	plan._apply_setting(4)
	plan._apply_setting(2)
	await _layout()
	_check("compact outer width", plan.size.x == 354.0)
	var compact_right: float = plan.get_rect().end.x
	print("DEV031_COMPACT ", str(plan.get_global_rect()))
	var slider: Rect2 = plan.transparency.get_global_rect()
	_click(Vector2(slider.end.x - 2.0, slider.get_center().y))
	await _layout()
	_check("slider accepts mouse", plan.transparency.value == 45)
	plan.transparency.value = 0
	plan.transparency.grab_focus()
	_key(KEY_RIGHT)
	await _layout()
	_check("slider uses DR02 steps", plan.transparency.value == 5)
	_key(KEY_END)
	await _layout()
	_check("slider maximum", plan.transparency.value == 45)
	_check("background alpha", is_equal_approx(plan.get_theme_stylebox("panel").bg_color.a, 0.55))
	_check("foreground remains opaque", plan.body.modulate.a == 1.0)
	await _opacity_matrix(plan, "354")
	await _capture("01-S01-354-opacity45")
	plan._apply_setting(3)
	await _layout()
	_check("wide outer width", plan.size.x == 720.0)
	print("DEV031_WIDE ", str(plan.get_global_rect()))
	_check(
		"presets preserve right alignment", is_equal_approx(plan.get_rect().end.x, compact_right)
	)
	await _opacity_matrix(plan, "720")
	_key(KEY_HOME)
	await _layout()
	_check("slider zero", plan.transparency.value == 0)
	await _capture("02-S01-720-opacity0")
	plan._apply_setting(4)
	await _layout()
	_check("default restores geometry", plan.get_global_rect().is_equal_approx(window_rect))
	_check("map projection unchanged by windows", map.get_global_rect().is_equal_approx(map_rect))

	_host.controls.open_company.grab_focus()
	_key(KEY_ENTER)
	await _layout()
	var company: Panel = _host._desktop.panels.company
	_check("independent company window", company.visible and plan.visible)
	company._apply_setting(1)
	company.transparency.value = 45
	await _layout()
	var covered: Button
	for marker: Button in map.markers.values():
		if company.get_global_rect().encloses(marker.get_global_rect()):
			covered = marker
			break
	_check("occluded marker", covered != null and covered.disabled)
	if covered != null:
		var selected: String = _host._selected_id
		for opacity: int in [0, 45]:
			company.transparency.value = opacity
			_click(covered.get_global_rect().get_center())
			await _layout()
			_check("no click through panel at %d%%" % opacity, _host._selected_id == selected)
	company.close_button.grab_focus()
	_key(KEY_TAB, true)
	await _layout()
	_check("shift tab reaches settings", root.gui_get_focus_owner() == company.settings)
	_key(KEY_TAB)
	await _layout()
	_check("tab reaches close", root.gui_get_focus_owner() == company.close_button)
	company.settings.grab_focus()
	_key(KEY_ENTER)
	await _layout()
	_check("settings popup opens", company.has_open_menu())
	var menu: PopupMenu = company.settings.get_popup()
	_check("layout menu uses light D surface", menu.get_theme_stylebox("panel").bg_color.a == 1.0)
	_check("layout menu caption minimum", menu.get_theme_font_size("font_size") == 12)
	var menu_font := menu.get_theme_font("font")
	var menu_row_height := (
		menu_font.get_height(menu.get_theme_font_size("font_size"))
		+ menu.get_theme_constant("v_separation")
	)
	_check("layout menu rows at least 32", menu_row_height >= 32.0)
	_check("layout menu legible ink", menu.get_theme_color("font_color").get_luminance() < 0.2)
	_check(
		"layout menu has distinct radio icons",
		menu.get_theme_icon("radio_checked") != menu.get_theme_icon("radio_unchecked")
	)
	_check("layout menu selected 45", menu.is_item_checked(menu.get_item_index(19)))
	_key(KEY_ESCAPE)
	await _layout()
	_check("first Escape dismisses only popup", company.visible and not company.has_open_menu())
	_key(KEY_ESCAPE)
	await _layout()
	_check("second Escape closes front window", not company.visible and plan.visible)
	_check("Escape restores launcher", root.gui_get_focus_owner() == _host.controls.open_company)
	var hint: Label = _host._desktop._work_hint
	var hud: Control = _host._labels.title
	_check("focus hint reads launcher state", hint.visible and hint.text == "회사 정보 · 닫힘")
	_check(
		"focus hint leaves HUD readable",
		(
			hint.get_global_rect().end.y <= 48.0
			and not hint.get_global_rect().intersects(hud.get_global_rect())
		)
	)
	var business: Control = _host.controls.open_business
	var hover := InputEventMouseMotion.new()
	hover.position = business.get_global_rect().get_center()
	hover.global_position = hover.position
	root.push_input(hover, true)
	await _layout()
	_check("hover hint reads business state", hint.visible and hint.text == "사업 관리 · 닫힘")
	_check("hover hint stays in workbar", hint.get_global_rect().end.y <= 48.0)
	_check("navigation has no simulation changes", _host.session.snapshot() == authorities)

	var clock: GameClock = _host.session.pipeline.clock
	var initial_pause: bool = clock.paused
	var time_button: Button = _host.controls.resume if initial_pause else _host.controls.pause
	_check(
		"only one time button visible",
		_host.controls.resume.visible != _host.controls.pause.visible
	)
	_click(time_button.get_global_rect().get_center())
	await _layout()
	_check("toggle dispatch changes actual pause", clock.paused != initial_pause)
	var time_next: Button = _host.controls.resume if clock.paused else _host.controls.pause
	_check("toggle focus remains on time action", root.gui_get_focus_owner() == time_next)
	for speed: int in [2, 4, 1]:
		var speed_button: Button = _host.controls["speed%d" % speed]
		_click(speed_button.get_global_rect().get_center())
		await _layout()
		_check("actual speed %d" % speed, clock.speed == speed and speed_button.button_pressed)
	time_next = _host.controls.resume if clock.paused else _host.controls.pause
	_click(time_next.get_global_rect().get_center())
	await _layout()
	_check("second toggle restores actual clock state", clock.paused == initial_pause)
	await _verify_wrap(plan)
	_print_fonts(plan.title_label)
	print(
		"DEV031_LAYOUT ",
		JSON.stringify(
			{
				"client": str(root.size),
				"viewport": str(root.get_visible_rect().size),
				"dpi": DisplayServer.screen_get_dpi(root.current_screen),
				"mode": str(root.mode),
				"map": str(map_rect),
				"window": str(window_rect)
			}
		)
	)
	print("DEV031_TEST_RESULT checks=%d failures=%d" % [_checks, _failures])
	quit(0 if _failures == 0 else 1)


func _verify_wrap(plan: Panel) -> void:
	var example_title := "푸른뜰어울림역 및 다온마루역 장기 운영 상태와 회사 정산 자료 확인"
	var example_reason := "운영 상태 · 자료 확인 중 · 승인된 입력 조건을 충족할 때 다시 조회할 수 있습니다."
	var example_money := "정산 −123,456,789,012원"
	var heading: WordWrapLabel = plan.title_label
	heading.content = example_title
	var reason := WordWrapLabel.new()
	reason.theme_type_variation = &"StatusText"
	plan.body.add_child(reason)
	reason.content = example_reason
	var balance := WordWrapLabel.new()
	balance.theme_type_variation = &"ValueText"
	plan.body.add_child(balance)
	balance.content = example_money
	for setting: int in [2, 3]:
		plan._apply_setting(setting)
		await _layout()
		_check(
			"title keeps Hangul words %d" % setting,
			heading.text.replace("\n", " ") == example_title
		)
		_check(
			"reason keeps Hangul words %d" % setting,
			reason.text.replace("\n", " ") == example_reason
		)
		_check("money sign digits and unit %d" % setting, balance.text == example_money)
		_check(
			"title keeps accessible source %d" % setting,
			heading.accessibility_name == example_title
		)
		print(
			"DEV031_WRAP ",
			JSON.stringify(
				{
					"width": plan.size.x,
					"title": heading.text,
					"reason": reason.text,
					"money": balance.text
				}
			)
		)


func _opacity_matrix(plan: Panel, width: String) -> void:
	var control: HSlider = plan.transparency
	var left := control.get_global_rect().position + Vector2(6.5, control.size.y / 2.0)
	var right := left + Vector2(control.size.x - 13.0, 0)
	var middle := left.lerp(right, 20.0 / 45.0)
	_click(right)
	await _layout()
	_check_opacity(plan, width + "/track-max", 45)
	_drag_opacity(right, left, false)
	await _layout()
	_check_opacity(plan, width + "/release-only-decrease", 0)
	_drag_opacity(left, right, false)
	await _layout()
	_check_opacity(plan, width + "/release-only-increase", 45)
	_drag_opacity(right, middle, true)
	await _layout()
	_check_opacity(plan, width + "/drag-with-motion-to-middle", 20)
	_click(left)
	await _layout()
	_check_opacity(plan, width + "/track-min", 0)
	control.grab_focus()
	_key(KEY_END)
	await _layout()
	_check_opacity(plan, width + "/keyboard-end", 45)
	_drag_opacity(right, left - Vector2(22, 0), false)
	await _layout()
	_check_opacity(plan, width + "/release-outside-while-held", 0)
	_key(KEY_END)
	await _layout()


func _check_opacity(plan: Panel, id: String, expected: int) -> void:
	var slider: HSlider = plan.transparency
	var value: Label = plan.get_node("Inset/Stack/Header/Tools/Value")
	var menu: PopupMenu = plan.settings.get_popup()
	var opacity_item := menu.get_item_index(10 + expected / 5)
	var labelled := value.text == "%d%%" % expected
	var surface: StyleBoxFlat = plan.get_theme_stylebox("panel")
	_check(id + "/value", int(slider.value) == expected)
	_check(id + "/label", labelled)
	_check(id + "/background", is_equal_approx(surface.bg_color.a, 1.0 - expected / 100.0))
	for index: int in menu.item_count:
		if menu.get_item_id(index) >= 10:
			_check(id + "/menu:%d" % index, menu.is_item_checked(index) == (index == opacity_item))


func _drag_opacity(start: Vector2, finish: Vector2, motion_delivered: bool) -> void:
	_button(start, true)
	if motion_delivered:
		var motion := InputEventMouseMotion.new()
		motion.button_mask = MOUSE_BUTTON_MASK_LEFT
		motion.position = finish
		motion.global_position = finish
		motion.relative = finish - start
		root.push_input(motion, true)
	_button(finish, false)


func _print_fonts(label: Label) -> void:
	var font := label.get_theme_default_font()
	var pixels := label.get_theme_font_size("font_size")
	var server := TextServerManager.get_primary_interface()
	var text := server.create_shaped_text()
	server.shaped_text_add_string(text, "노선 계획 · S01 − 1,234원", font.get_rids(), pixels)
	server.shaped_text_shape(text)
	var fonts: Dictionary = {}
	var missing := 0
	for glyph: Dictionary in server.shaped_text_get_glyphs(text):
		var handle: RID = glyph.font_rid
		if handle.is_valid():
			fonts[server.font_get_name(handle)] = true
		else:
			missing += 1
	print(
		"DEV031_FONTS ",
		JSON.stringify(
			{
				"primary": font.get_font_name(),
				"glyph_fonts": fonts.keys(),
				"missing": missing,
				"font_pixels": pixels,
				"font_height": font.get_height(pixels),
				"line_height": label.get_line_height()
			}
		)
	)
	server.free_rid(text)
	_check("Korean and numeric glyphs shaped", missing == 0 and not fonts.is_empty())


func _check(label: String, result: bool) -> void:
	_checks += 1
	if not result:
		_failures += 1
		print("FAIL DEV031/" + label)


func _layout() -> void:
	await process_frame
	await process_frame


func _capture(name: String) -> void:
	if _output.is_empty() or DisplayServer.get_name() == "headless":
		return
	await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	_check("capture " + name, image.save_png(_output.path_join(name + ".png")) == OK)


func _key(code: Key, shift := false) -> void:
	var event := InputEventKey.new()
	event.keycode = code
	event.shift_pressed = shift
	event.pressed = true
	root.push_input(event, true)
	var release := event.duplicate() as InputEventKey
	release.pressed = false
	root.push_input(release, true)


func _click(point: Vector2) -> void:
	_button(point, true)
	_button(point, false)


func _drag(control: Control, delta: Vector2) -> void:
	var point := control.get_global_rect().get_center()
	_button(point, true)
	var motion := InputEventMouseMotion.new()
	motion.button_mask = MOUSE_BUTTON_MASK_LEFT
	motion.position = point + delta
	motion.global_position = motion.position
	motion.relative = delta
	root.push_input(motion, true)
	_button(point + delta, false)


func _button(point: Vector2, pressed: bool) -> void:
	var event := InputEventMouseButton.new()
	event.button_index = MOUSE_BUTTON_LEFT
	event.pressed = pressed
	event.position = point
	event.global_position = point
	root.push_input(event, true)
