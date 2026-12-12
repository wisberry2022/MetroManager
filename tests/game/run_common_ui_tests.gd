extends SceneTree
## DEV-031. 실제 main의 공통 UI와 기존 게임 공급을 검사한다.

const Finance = preload("res://scripts/ui/finance_view.gd")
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
	var asset: Dictionary = authorities.asset_valuation
	_check("current asset supply is ready", asset.status == "READY")
	_check("HUD asset amount", _host._labels.asset.text == "총 자산 " + Finance.asset_value(asset))
	_check("HUD asset observation", _host._labels.asset_status.text == Finance.asset_status(asset))
	_check("HUD company title is readable", _host._labels.title.text == "시철 회사")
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
	await _verify_s01_brief(plan)
	await _verify_company_brief()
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


func _verify_s01_brief(plan: Panel) -> void:
	var ui: RefCounted = _host._plan_ui
	var controls: Dictionary = _host.controls
	var session: RefCounted = _host.session
	var clock: GameClock = session.pipeline.clock
	clock.paused = false
	session.advance_usec((411 - clock.minute) * 5000000 / 12)
	clock.paused = true
	var route: Array[String] = ["S01", "S02", "S03", "S04", "S08", "S07"]
	session.plan.replace(route)
	_host.reset_observation()
	await _layout()
	_check("S01 actual six-stop plan", _host.shown.plan.validation.valid)
	_check("S01 candidates closed at first read", not ui.candidates.visible)
	_check("S01 edit is explicit", not controls.add.is_visible_in_tree())
	var before: Dictionary = session.snapshot()
	await _activate(ui.candidate_disclosure)
	_check("S01 candidates open", ui.candidates.visible)
	for id: String in ["S08", "S12"]:
		await _activate(_host.candidate_buttons[id])
		var detail: String = _host.station_reader.detail.text
		var name := "푸른뜰역" if id == "S08" else "푸른뜰어울림역"
		_check(
			"S01 stable name and ward " + id, name in detail and id in detail and "D08" in detail
		)
	await _activate(ui.candidate_disclosure)
	_check("S01 read and disclosure do not change game state", session.snapshot() == before)
	print(
		"DEV032_PLAN_INPUT ",
		(
			JSON
			. stringify(
				{
					"clock": before.clock,
					"funds": before.current.funds,
					"plan": before.plan,
					"station": _host._selected_id,
				}
			)
		)
	)

	await _activate(controls.business_from_plan)
	_check("S01 next opens only chooser", _host._screen == "business")
	_check("S01 next does not issue a command", session.snapshot() == before)
	_key(KEY_ESCAPE)
	await _layout()
	_check("S01 next restores opener", root.gui_get_focus_owner() == controls.business_from_plan)

	for setting: int in [2, 3]:
		plan._apply_setting(setting)
		var width := 354 if setting == 2 else 720
		for opacity: int in [0, 45]:
			plan.transparency.value = opacity
			plan.scroll.scroll_vertical = 0
			await _layout()
			_check(
				"S01 compact or wide %d/%d" % [width, opacity], is_equal_approx(plan.size.x, width)
			)
			_check(
				"S01 footer reaches next action",
				plan.footer.get_global_rect().encloses(
					controls.business_from_plan.get_global_rect()
				)
			)
			var rows := _plan_row_count(_host.plan_list)
			_check(
				"S01 sequence line count %d/%d" % [width, opacity],
				rows == (2 if width == 354 else 1)
			)
			_check(
				"S01 sequence names preserve stable IDs",
				_host.plan_list.get_item_text(5) == "6. 여울역 · S07"
			)
			await _capture("DEV032-S01-%d-%d" % [width, opacity])

	await _activate(controls.edit_plan)
	_check("S01 explicit editing reveals actions", controls.add.is_visible_in_tree())
	await _activate(controls.add)
	_check("S01 add acts once", _host.shown.plan.station_ids == route + ["S12"])
	_check("S01 long stop text kept", _host.plan_list.get_item_text(6) == "7. 푸른뜰어울림역 · S12")
	await _activate(controls.undo)
	_check("S01 undo restores order", _host.shown.plan.station_ids == route)
	_host._read_station("S07", false)
	await _activate(controls.up)
	_check("S01 reorder moves selected ID", _host.shown.plan.station_ids[4] == "S07")
	await _activate(controls.undo)
	await _activate(controls.remove)
	_check(
		"S01 removal blocks invalid next and prediction",
		controls.business_from_plan.disabled and controls.predict.disabled
	)
	await _activate(controls.undo)
	session.plan.lock(true)
	_host.reset_observation()
	await _layout()
	_check(
		"S01 lock hides editing but permits a valid prediction",
		(
			not controls.add.is_visible_in_tree()
			and controls.edit_plan.disabled
			and not controls.predict.disabled
		)
	)
	var locked_revision: int = _host.shown.plan.plan_revision
	await _activate(controls.predict)
	_check(
		"S01 lock prediction used current plan",
		_host.shown.prediction.available and _host.shown.plan.plan_revision == locked_revision
	)
	session.plan.lock(false)
	_host.reset_observation()
	await _activate(controls.edit_plan)
	await _activate(controls.remove)
	_check(
		"S01 edit invalidates forecast but retains previous",
		not _host.shown.prediction.available and not _host.shown.prediction.previous.is_empty()
	)
	await _activate(ui.previous_disclosure)
	_check(
		"S01 past forecast includes epoch and range",
		(
			"이전 입력판" in _host._labels.previous.text
			and "생성 게임분" in _host._labels.previous.text
			and "예측 기간" in _host._labels.previous.text
		)
	)
	await _activate(controls.undo)


func _plan_row_count(list: ItemList) -> int:
	var row_starts := PackedInt32Array()
	var found := {}
	for y: int in range(int(list.size.y)):
		for x: int in range(4, int(list.size.x), 8):
			var item := list.get_item_at_position(Vector2(x, y), true)
			if item >= 0 and not found.has(item):
				found[item] = true
				if y not in row_starts:
					row_starts.append(y)
		if found.size() == list.item_count:
			break
	return row_starts.size() if found.size() == list.item_count else -1


func _verify_company_brief() -> void:
	var controls: Dictionary = _host.controls
	var desktop: RefCounted = _host._desktop
	var before: Dictionary = _host.session.snapshot()
	print(
		"DEV032_COMPANY_INPUT ",
		(
			JSON
			. stringify(
				{
					"clock": before.clock,
					"funds": before.current.funds,
					"plan": before.plan,
					"station": _host._selected_id,
					"previous": before.prediction.previous,
				}
			)
		)
	)
	await _activate(controls.open_company)
	var company: Panel = desktop.panels.company
	var assets: Panel = desktop.panels.assets
	var fields: Dictionary = desktop._company_fields.company
	_check(
		"company uses current time",
		("T%d" % before.current.simulation_minute) in fields.status.content
	)
	_check(
		"company cash uses authority",
		fields.cash.content.replace(",", "") == str(before.current.funds.cash)
	)
	_check("company real zero is visible", fields.rows.unpaid.content == "0")
	var finance: Button = company.find_child("CompanyFinance", true, false)
	_check("company fits a shorter default window", is_equal_approx(company.size.y, 390.0))
	_check("company fixed action starts on the left", is_equal_approx(finance.position.x, 0.0))
	_check("company reads empty project buckets", fields.breakdown.content == "사업별 제한현금·예약금 없음")
	var company_rect := company.get_global_rect()
	await _activate(finance)
	_check("company opens existing P07", _host._finance_window.visible)
	_key(KEY_ESCAPE)
	await _layout()
	_check(
		"P07 returns to company action", company.visible and root.gui_get_focus_owner() == finance
	)
	_check(
		"P07 preserves company geometry", company.get_global_rect().is_equal_approx(company_rect)
	)

	for setting: int in [2, 3]:
		company._apply_setting(setting)
		await _layout()
		var width := 354 if setting == 2 else 720
		for opacity: int in [0, 45]:
			company.transparency.value = opacity
			await _layout()
			_check(
				"company amount row fits %d/%d" % [width, opacity],
				company.scroll.get_global_rect().end.x >= fields.rows.unpaid.get_global_rect().end.x
			)
			await _capture("DEV032-company-%d-%d" % [width, opacity])

	await _activate(controls.open_assets)
	_check("assets has its own height", is_equal_approx(assets.size.y, 480.0))
	var asset_fields: Dictionary = desktop._company_fields.assets
	_check(
		"assets separate and share the same observation",
		(
			assets.visible
			and company.visible
			and asset_fields.cash.content == fields.cash.content
			and asset_fields.status.content == fields.status.content
		)
	)
	for setting: int in [2, 3]:
		assets._apply_setting(setting)
		var width := 354 if setting == 2 else 720
		for opacity: int in [0, 45]:
			assets.transparency.value = opacity
			await _layout()
			_check(
				"assets wide or compact %d/%d" % [width, opacity],
				is_equal_approx(assets.size.x, width)
			)
			await _capture("DEV032-assets-%d-%d" % [width, opacity])
	var asset_back: Button = assets.find_child("AssetsBack", true, false)
	_check("assets fixed action starts on the left", is_equal_approx(asset_back.position.x, 0.0))
	await _activate(asset_back)
	_check(
		"assets returns to HUD help",
		(
			not assets.visible
			and company.visible
			and root.gui_get_focus_owner() == controls.open_assets
		)
	)
	_check("company and P07 navigation leave game state alone", _host.session.snapshot() == before)

	_host._activate_window(company)
	company._apply_setting(2)
	var fixture := before.duplicate(true)
	fixture.current.funds.cash = 123456789012
	fixture.current.funds.available_cash = 123456789012
	_host.present(fixture)
	await _layout()
	_check("company TEST_ONLY long supplied amount", fields.cash.content == "123,456,789,012")
	fields.rows.available_cash.content = Finance.amount_text(-123456789012)
	await _layout()
	_check(
		"company TEST_ONLY signed formatting",
		fields.rows.available_cash.content == "−123,456,789,012"
	)
	_check(
		"company TEST_ONLY amount fits narrow row", fields.rows.available_cash.get_line_count() == 1
	)
	await _capture("DEV032-company-354-TEST_ONLY")
	fixture.current.funds.available_cash = -123456789012
	_host.present(fixture)
	_check("company contract refuses negative current funds", fields.cash.content == "—")
	fixture.current.funds = {}
	_host.present(fixture)
	_check(
		"company missing is not zero",
		fields.cash.content == "—" and fields.rows.unpaid.content == "—"
	)
	_host.present(before)
	_host._close_work("company")
	_host._show_reading("plan")


func _activate(button: Control) -> void:
	button.grab_focus()
	await _layout()
	_key(KEY_ENTER)
	await _layout()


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
