extends SceneTree
## TEST_ONLY: 제품 Host의 자동 소비 검사 또는 실제 GUI 관측용 초기화. 자동 PASS와 실GUI를 구분한다.

const FX = preload("res://tests/game/operations_ui_fixtures.gd")
const Host = preload("res://scenes/stage1.tscn")
const Operations = preload("res://scripts/ui/operations_view.gd")
const Main = preload("res://scenes/main.tscn")
const Finance = preload("res://scripts/ui/finance_view.gd")


class DisplaySession:
	extends "res://scripts/ui/stage1_session.gd"
	var display: Dictionary = {}
	var expected_report_day: int = -1

	func snapshot() -> Dictionary:
		return super.snapshot() if display.is_empty() else display.duplicate(true)

	func finance_report_day() -> int:
		return super.finance_report_day() if expected_report_day < 0 else expected_report_day


var _host: Control
var _session: FX.Session
var _checks: Array[Dictionary] = []
var _failures: int = 0
var _fixture: Dictionary = {}
var _kind: String = "MODEL_CHAIN_SETUP"
var _case_id: String = "first_report"
var _capture_index: int = 0
var _capture_run: String = str(Time.get_unix_time_from_system()).replace(".", "-")
var _dr04_capture_dir: String = ""


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	_fixture = _integers(
		JSON.parse_string(
			FileAccess.get_file_as_string("res://docs/engineering/gate3/DEV-023_UI_FIXTURES.json")
		)
	)
	root.size = (
		Vector2i(800, 600) if "--small" in OS.get_cmdline_user_args() else Vector2i(1100, 900)
	)
	if "--dr04-windowed" in OS.get_cmdline_user_args():
		root.size = Vector2i(1280, 720)
	root.title = "MetroManager · DEV023 TEST_ONLY"
	for arg: String in OS.get_cmdline_user_args():
		if arg.begins_with("--case="):
			_case_id = arg.trim_prefix("--case=")
		if arg.begins_with("--dr04-capture-dir="):
			_dr04_capture_dir = arg.trim_prefix("--dr04-capture-dir=")
	if "--dr04-maximized" in OS.get_cmdline_user_args():
		root.mode = Window.MODE_MAXIMIZED
	if "--verify-failure-exit" in OS.get_cmdline_user_args():
		_expect("intentional_failure", false, true)
		_finish()
		return
	if "--auto" in OS.get_cmdline_user_args():
		await _automatic()
		_finish()
		return
	if _case_id in ["first_report", "open"]:
		_session = FX.opened().session
		if _case_id == "first_report":
			FX.advance_to(_session, 5760)
	else:
		_kind = "CONSUMER_FIXTURE"
		var packet: Dictionary = (
			_fixture
			. scenarios
			. get("actual_open" if _case_id == "long" else _case_id, {})
			. duplicate(true)
		)
		if _case_id == "long":
			packet.operations_ui.snapshot.satisfaction = [9223372036854775807, 3]
			packet.finance_ui.current_funds.cash = 9223372036854775807
			packet.operations_ui.snapshot.source.construction_contract_id = "긴 공사 식별 정보 ".repeat(20)
		if _case_id.begins_with("l2_"):
			packet = _fixture.l2_supplement.scenarios[_case_id].get("packet", {})
		_session = _display_session(packet, _case_id)
	_session.pipeline.clock.paused = true
	_host = Host.instantiate()
	_host.session = _session
	root.add_child(_host)
	if _kind == "CONSUMER_FIXTURE":
		_host.set_process(false)
	await process_frame
	_host.controls.open_business.pressed.emit()
	_host._open_reading("operations")
	_host.finance_view.controls.query.pressed.connect(_capture.bind("QUERY_RESULT"))
	_host.tender_view.controls.exit.pressed.connect(_capture.bind("TENDER_EXIT"))
	root.window_input.connect(_input_log)
	root.close_requested.connect(_exit_gui)
	_capture("READY")


func _automatic() -> void:
	var main := Main.instantiate()
	root.add_child(main)
	await process_frame
	var product: Control = main.get_child(main.get_child_count() - 1)
	product.set_process(false)
	_expect("U01_product_opt_in", product.session.snapshot().operations_ui.status, "READY")
	_expect("U01_preopen", product.operations_view.labels.status.text.contains("개통 전"), true)
	_expect("U01_w04b_opt_in", product.session.snapshot().proposal_ui.available, true)
	var initial: Dictionary = product.session.snapshot()
	await _workbar_navigation(product)
	product.controls.open_business.pressed.emit()
	_key_activate(product.controls.open_proposals)
	await process_frame
	_expect("U01_w04b_real_view", product.proposal_view.visible, true)
	_expect("U01_w04b_selection_empty", product.proposal_view.selected_slot, "")
	_expect("U01_w04b_entry_no_effect", product.session.snapshot(), initial)
	product.proposal_view.controls.back.pressed.emit()
	await process_frame
	await process_frame
	_expect("U01_w04b_back_plan", product.map_view.is_visible_in_tree(), true)
	await _common_windows(product)
	await _tender_focus_return(product)
	main.queue_free()
	await process_frame
	_session = FX.opened().session
	FX.advance_to(_session, 5760)
	_session.pipeline.clock.paused = true
	_host = Host.instantiate()
	_host.session = _session
	root.add_child(_host)
	_host.set_process(false)
	await process_frame
	var effects := FX.effects(_session)
	_enter_p05()
	var tender_id: String = _host.tender_view.selected_id
	var history: Dictionary = _host.tender_view._history.duplicate(true)
	_host.tender_view.controls.construction.pressed.emit()
	_expect("U03_actual_completed", _host.shown.operations_ui.snapshot.daily.completed, 4)
	_expect("U04_fixed_completed", _host.finance_view.labels.report.text.contains("완료 4291"), true)
	_expect(
		"U04_current_transit",
		_host.operations_view.labels.totals.text.contains("현재 이동 중 1통행"),
		true
	)
	_expect(
		"U04_fixed_transit", _host.finance_view.labels.report.text.contains("마감 시점 이동 중 5통행"), true
	)
	_key_activate(_host.construction_view.controls.operations)
	_expect("U17_open_P06", _host.operations_view.visible, true)
	_host.operations_view.controls.finance.pressed.emit()
	_expect("U17_open_P07", _host.finance_view.visible, true)
	var operations_open: bool = _host.operations_view.is_visible_in_tree()
	_expect("DR05/operations_remains_open_under_report", operations_open, true)
	_expect("DR05/report_is_active", _host._active_window, _host._finance_window)
	_host.finance_view.report_requested.emit(1)
	_expect("U09_selected", _session.snapshot().finance_ui.report.day_id, 1)
	_expect("U13_other_report_blocks_query", _host.finance_view.controls.query.disabled, true)
	_host.finance_view.controls.first.pressed.emit()
	_expect("U13_first_report", _session.snapshot().finance_ui.report.day_id, 4)
	_expect("U13_display_confirmed", _host.finance_view.controls.query.disabled, false)
	var finance: Control = _host.finance_view
	var report_scroll: ScrollContainer = _host._finance_window.scroll
	var query: Button = finance.controls.query
	_expect("P07/initial_detail_collapsed", finance.labels.report.visible, false)
	finance.controls.detail.button_pressed = true
	query.grab_focus()
	await process_frame
	var query_position := query.global_position
	var reading := InputEventKey.new()
	reading.pressed = true
	reading.keycode = KEY_END
	_host._input(reading)
	_expect("U18_End_reads", report_scroll.scroll_vertical > 0, true)
	_expect("P07/query_fixed_on_scroll", query.global_position, query_position)
	reading.keycode = KEY_HOME
	_host._input(reading)
	_expect("U18_Home_reads", report_scroll.scroll_vertical, 0)
	reading.keycode = KEY_END
	_host._input(reading)
	var report_before: String = _host.finance_view.labels.report.text
	var report_packet: Dictionary = _host.shown.finance_ui.report.duplicate(true)
	var confirmed: Dictionary = _host.finance_view._confirmed.duplicate(true)
	var scroll_before := report_scroll.scroll_vertical
	var report_window_geometry: Rect2 = _host._finance_window.get_rect()
	var disclosed: bool = _host.finance_view.controls.detail.button_pressed
	_rejected_queries(confirmed, effects)
	_host.finance_view.controls.query.pressed.emit()
	_expect("U14_query_P01", _host.tender_view.visible, true)
	_expect("V05_immediate_page", _host.tender_view.page, "P01")
	_expect("V05_list_visible", _host.tender_view._list.is_visible_in_tree(), true)
	_expect("V05_row_visible", _host.tender_view._list.buttons.B01.is_visible_in_tree(), true)
	for key: String in ["back", "submit", "handoff", "construction"]:
		_expect("V05_hidden_" + key, _host.tender_view.controls[key].is_visible_in_tree(), false)
	_expect(
		"V05_query_focus", root.gui_get_focus_owner(), _host.tender_view._list.buttons[tender_id]
	)
	_expect("V05_focus_visible", root.gui_get_focus_owner().is_visible_in_tree(), true)
	_expect("V05_selected_tender_kept", _host.tender_view.selected_id, tender_id)
	_expect("V05_history_kept", _host.tender_view._history, history)
	_expect("V05_query_no_effect", FX.effects(_session), effects)
	_expect("DR05/report_remains_open_under_catalog", _host.finance_view.is_visible_in_tree(), true)
	_expect("DR05/catalog_is_active", _host._active_window, _host._business_window)
	_host.finance_view.query_requested.emit(confirmed)
	_expect("V05_hidden_report_no_effect", FX.effects(_session), effects)
	_key_activate(_host.tender_view._list.buttons[tender_id])
	_expect("V05_query_detail_no_effect", FX.effects(_session), effects)
	_key(KEY_ESCAPE)
	for index: int in 4:
		await process_frame
	_expect("U17_return_report", _host.finance_view.visible, true)
	_expect("DR05/business_page_after_query", _host._desktop.business_page, "operations")
	_expect("DR05/report_is_front_after_catalog", _host._active_window, _host._finance_window)
	_expect("U17_report_preserved", _host.finance_view.labels.report.text, report_before)
	_expect("V05_report_packet_preserved", _host.shown.finance_ui.report, report_packet)
	_expect("V05_confirmed_preserved", _host.finance_view._confirmed, confirmed)
	_expect("V05_return_consumed", _host._reports.query_return.is_empty(), true)
	await _capture_dr04("P07_report_return")

	_expect("U17_focus_restored", root.gui_get_focus_owner(), _host.finance_view.controls.query)
	_expect("U17_scroll_restored", report_scroll.scroll_vertical, scroll_before)
	var restored_geometry: Rect2 = _host._finance_window.get_rect()
	_expect("DR04/window_geometry_preserved", restored_geometry, report_window_geometry)
	_expect("DR04/report_disclosure_preserved", finance.controls.detail.button_pressed, disclosed)
	for key: String in ["current", "closed"]:
		var unavailable: bool = finance.labels[key + "_asset"].text.contains("자료 미공급")
		_expect("DR04/" + key + "_asset_unavailable", unavailable, true)
	await _finance_amounts()
	for index: int in 3:
		_host.finance_view.controls.refresh.pressed.emit()
	_expect("U12_read_only", FX.effects(_session), effects)
	var current: Dictionary = _host.shown.duplicate(true)
	var older: Dictionary = current.duplicate(true)
	older.current.snapshot_revision -= 1
	older.view_revision += 1
	_expect("U11_old_model_rejected", _host.present(older), false)
	_expect("U11_selected_retained", _host.shown.finance_ui.report.day_id, 4)
	older = current.duplicate(true)
	older.view_revision -= 1
	_expect("U11_old_view_rejected", _host.present(older), false)
	current.clock.remainder = 4999999
	_expect("U11_equal_revision_remainder", _host.present(current), true)
	_expect("U12_display_only", FX.effects(_session), effects)
	_host.finance_view.controls.back.pressed.emit()
	await process_frame
	await process_frame
	_expect("U17_finance_back_P06", _host.operations_view.visible, true)
	_host.operations_view.controls.back.pressed.emit()
	await process_frame
	await process_frame
	_enter_p05()
	_host.tender_view.controls.exit.pressed.emit()
	_host.controls.open_tenders.pressed.emit()
	_expect("V05_ordinary_open_keeps_P05", _host.tender_view.page, "P05")
	_host.tender_view.controls.construction.pressed.emit()
	_expect("U17_P05_entry", _host.construction_view.visible, true)
	_host._business_window._apply_setting(2)
	await _capture_dr04("DR05_p05_354")
	var project_before: Dictionary = _host.construction_view.shown.duplicate(true)
	var go: Button = _host.construction_view.controls.operations
	_expect("DR05/open_operations_same_contract", go.disabled, false)
	_key_activate(go)
	_expect(
		"DR05/operations_stays_in_business_window",
		_host._business_window.is_ancestor_of(_host.operations_view),
		true
	)
	_host.operations_view.controls.back.pressed.emit()
	for index: int in 4:
		await process_frame
	_expect("U17_P05_return", _host.construction_view.visible, true)
	_expect("U17_P05_preserved", _host.construction_view.shown, project_before)
	_expect("U17_P05_focus", root.gui_get_focus_owner(), go)
	_expect("U12_P05_no_effect", FX.effects(_session), effects)
	_host.construction_view.controls.back.pressed.emit()
	_expect("V05_construction_back_keeps_P05", _host.tender_view.page, "P05")
	_expect("V05_construction_back_visible", _host.tender_view.visible, true)
	await _consumer_cases()
	_map_cases()
	_host.queue_free()
	await process_frame


func _common_windows(host: Control) -> void:
	var before: Dictionary = host.session.snapshot()
	var plan: Panel = host._plan_window
	var finance: Panel = host._finance_window
	var map_bounds: Rect2 = host.map_view.get_global_rect()
	_expect("DR04/same_theme_resource", plan.theme == finance.theme, true)
	_expect("DR04/same_panel_scene", plan.scene_file_path, finance.scene_file_path)
	host._show_reading("plan")
	await _capture_dr04("S01_initial")
	var original_position := plan.position
	var original_size := plan.size
	_drag_panel(plan.title_label.get_global_rect().get_center(), Vector2(-50, 0), false)
	_expect("DR04/drag_moves_window", plan.position.x < original_position.x, true)
	var handle: Control = plan.get_node("ResizeRight")
	_drag_panel(handle.get_global_rect().get_center(), Vector2(-40, -54))
	_expect("DR04/resize_changes_window", plan.size.x < original_size.x, true)
	_expect("DR04/resize_preserves_map", host.map_view.get_global_rect(), map_bounds)
	plan._apply_setting(1)
	host.controls.open_finance.pressed.emit()
	await process_frame
	_expect("DR04/windows_independent", plan.visible and finance.visible, true)
	_expect("DR04/stable_map_rect", host.map_view.get_global_rect(), map_bounds)
	_theme_states(host, plan, finance)
	_expect(
		"DR04/background_window_skipped_by_tab", plan.close_button.focus_mode, Control.FOCUS_CLICK
	)
	_expect("DR04/front_window_tab_reachable", finance.close_button.focus_mode, Control.FOCUS_ALL)
	finance._apply_setting(1)
	finance._apply_setting(19)
	_expect("DR04/overlap", plan.get_global_rect().intersects(finance.get_global_rect()), true)
	var background: StyleBoxFlat = finance.get_theme_stylebox("panel")
	_expect("DR04/background_transparency", is_equal_approx(background.bg_color.a, 0.55), true)
	_expect("DR04/content_remains_opaque", finance.body.modulate.a, 1.0)
	var covered := ""
	for id: String in host.map_view.markers:
		var marker: Button = host.map_view.markers[id]
		_expect("DR04/map_hit_size:" + id, marker.size, Vector2(32, 32))
		if finance.get_global_rect().encloses(marker.get_global_rect()):
			covered = id
	_expect("DR04/covered_station_fixture", not covered.is_empty(), true)
	if not covered.is_empty():
		_expect(
			"DR04/covered_station_blocks_focus",
			host.map_view.markers[covered].focus_mode,
			Control.FOCUS_NONE
		)
		var selected: String = host._selected_id
		host._read_station(covered, true)
		_expect("DR04/covered_station_blocks_read", host._selected_id, selected)
	await _capture_dr04("S01_P07_overlap")
	await _overlapping_settings_menu(plan, finance)
	var escape := InputEventKey.new()
	escape.keycode = KEY_ESCAPE
	escape.pressed = true
	root.push_input(escape)
	await process_frame
	_expect("DR04/escape_closes_active_window_only", plan.visible and not finance.visible, true)
	_expect("DR04/window_reads_no_effect", host.session.snapshot(), before)


func _overlapping_settings_menu(plan: Panel, finance: Panel) -> void:
	var settings: MenuButton = finance.settings
	_expect("DR04/settings_background_drawn", settings.flat, false)
	for state: String in ["normal", "hover", "pressed", "hover_pressed"]:
		var surface: StyleBoxFlat = settings.get_theme_stylebox(state)
		_expect("DR04/settings_opaque_" + state, surface.bg_color.a, 1.0)
		_expect(
			"DR04/settings_theme_" + state, surface, finance.close_button.get_theme_stylebox(state)
		)
	finance._apply_setting(2)
	await process_frame
	var rear_title: Label = plan.title_label
	var corner: Control = finance.get_node("ResizeRight")
	_drag_panel(corner.get_global_rect().get_center(), Vector2(0, -90))
	var aim := rear_title.get_global_rect().position + Vector2(24, 12)
	var shift := aim - settings.get_global_rect().get_center()
	_drag_panel(finance.title_label.get_global_rect().get_center(), shift)
	await process_frame
	_expect("DR04/settings_window_width", finance.size.x, 354.0)
	var position := settings.get_global_rect()
	_expect(
		"DR04/settings_overlaps_rear_title", position.intersects(rear_title.get_global_rect()), true
	)
	await _capture_dr04("P07_settings_overlap_45")
	finance._apply_setting(10)
	await process_frame
	_expect("DR04/settings_0_retains_position", settings.get_global_rect(), position)
	await _capture_dr04("P07_settings_overlap_0")

	finance._apply_setting(19)
	var mouse := InputEventMouseMotion.new()
	mouse.position = position.get_center()
	mouse.global_position = mouse.position
	root.push_input(mouse, true)
	finance.close_button.grab_focus()
	var previous_item := InputEventKey.new()
	previous_item.keycode = KEY_TAB
	previous_item.shift_pressed = true
	previous_item.pressed = true
	root.push_input(previous_item)
	await process_frame
	_expect("DR04/settings_hovered", settings.is_hovered(), true)
	_expect("DR04/settings_shift_tab_focus", root.gui_get_focus_owner(), settings)
	await _capture_dr04("P07_settings_overlap_focus")
	var open_menu := InputEventKey.new()
	open_menu.keycode = KEY_ENTER
	open_menu.pressed = true
	root.push_input(open_menu)
	var popup := settings.get_popup()
	await process_frame
	_expect("DR04/settings_popup_opens", popup.visible, true)
	_expect(
		"DR04/settings_opacity_menu_retained", popup.is_item_checked(popup.get_item_index(19)), true
	)
	popup.hide()
	await process_frame


func _theme_states(host: Control, plan: Panel, finance: Panel) -> void:
	var panel_style: StyleBoxFlat = plan.get_theme_stylebox("panel")
	var candidate: Button = host.candidate_buttons["S12"]
	var detail: Button = host.finance_view.controls.detail
	for button: Button in [candidate, detail]:
		var ink := button.get_theme_color("font_hover_pressed_color")
		var hovered_selection: StyleBoxFlat = button.get_theme_stylebox("hover_pressed")
		_expect("DR04/toggle_ink_" + button.name, ink.is_equal_approx(Color("192940")), true)
		_expect(
			"DR04/toggle_background_" + button.name,
			hovered_selection.bg_color.is_equal_approx(Color("E9EEF5")),
			true
		)
		_expect("DR04/toggle_square_" + button.name, hovered_selection.corner_radius_top_left, 0)
	var focus: StyleBoxFlat = finance.close_button.get_theme_stylebox("focus")
	var primary: StyleBoxFlat = host.finance_view.controls.query.get_theme_stylebox("normal")
	for side: int in [SIDE_LEFT, SIDE_TOP, SIDE_RIGHT, SIDE_BOTTOM]:
		_expect("DR04/focus_width_" + str(side), focus.get_border_width(side), 3)
		_expect("DR04/primary_focus_separation_" + str(side), primary.get_border_width(side), 2)
	_expect("DR04/panel_square", panel_style.corner_radius_top_left, 0)
	_expect("DR04/primary_square", primary.corner_radius_top_left, 0)


func _tender_focus_return(host: Control) -> void:
	var plan_scroll: ScrollContainer = host._plan_window.scroll
	plan_scroll.scroll_vertical = int(plan_scroll.get_v_scroll_bar().max_value)
	var plan_offset := plan_scroll.scroll_vertical
	if not host._business_window.visible:
		host.controls.open_business.pressed.emit()
	var window: Panel = host._business_window
	window._apply_setting(2)
	window._apply_setting(1)
	var geometry := window.get_global_rect()
	_expect("DR05/business_preset_width", is_equal_approx(geometry.size.x, 354.0), true)
	_expect("DR05/business_choices_stack", host._desktop.chooser.columns, 1)
	_key_activate(host.controls.open_proposals)
	await process_frame
	_key_activate(host.proposal_view.controls["P-B"])
	await process_frame
	_expect(
		"DR05/proposal_354_fits",
		window.scroll.get_global_rect().encloses(
			Rect2(host.proposal_view.global_position, Vector2(host.proposal_view.size.x, 1))
		),
		true
	)
	_expect(
		"DR05/proposal_354_close_visible",
		window.get_global_rect().encloses(window.close_button.get_global_rect()),
		true
	)
	await _capture_dr04("DR05_proposal_354")
	_key(KEY_ESCAPE)
	_expect("DR05/proposal_escape_closes", window.visible, false)
	host.controls.open_business.pressed.emit()
	host.proposal_view.controls.back.pressed.emit()
	var entry: Button = host.controls.open_tenders
	_key_activate(entry)
	await process_frame
	var catalog: Control = host.tender_view._list
	_expect("DR05/compact_catalog", catalog.compact, true)
	for index: int in 2:
		var id := "B%02d" % (index + 1)
		var display: String = catalog.buttons[id].accessibility_name
		for field: String in [id + "-R1", "사업 P-" + ["A", "B"][index], "발주기관", "마감 게임분", "상태"]:
			_expect("DR05/catalog_field:" + id + ":" + field, field in display, true)
	await _capture_dr04("DR05_catalog_354")
	_key_activate(catalog.buttons.B01)
	host.tender_view.controls.back.pressed.emit()
	await process_frame
	_expect("DR05/P01_restore_selected", host.tender_view.selected_id, "B01")
	_expect("DR05/P01_restore_focus", root.gui_get_focus_owner(), catalog.buttons.B01)
	_key_activate(catalog.buttons.B01)
	_expect("DR04/p02_return_precondition", host.tender_view.page, "P02")
	_expect("DR05/P02_geometry", window.get_global_rect(), geometry)
	var active := root.gui_get_focus_owner()
	if active != null:
		active.release_focus()
	var tab := InputEventKey.new()
	tab.keycode = KEY_TAB
	tab.pressed = true
	root.push_input(tab)
	await process_frame
	var body: ScrollContainer = window.scroll
	var restored := root.gui_get_focus_owner()
	_expect(
		"DR05/business_tab_without_owner", restored != null and body.is_ancestor_of(restored), true
	)
	await process_frame
	await process_frame
	for index: int in 40:
		if root.gui_get_focus_owner() == host.controls.open_finance:
			break
		_key(KEY_TAB)
	_expect(
		"DR05/workbar_reachable_from_business",
		root.gui_get_focus_owner(),
		host.controls.open_finance
	)
	var focus_sequence: int = host._focus_sequence
	host.tender_view.controls.exit.pressed.emit()
	await process_frame
	await process_frame
	_expect("DR04/p02_return_focus", root.gui_get_focus_owner(), entry)
	_expect("DR05/after_tender_geometry", window.get_global_rect(), geometry)
	host.controls.open_business.pressed.emit()
	host.controls.open_business.pressed.emit()
	_expect("DR05/after_toggle_geometry", window.get_global_rect(), geometry)
	_key_activate(entry)
	_key_activate(catalog.buttons.B01)
	_key(KEY_ESCAPE)
	_expect("DR05/P02_escape_closes", window.visible, false)
	_expect("DR04/p02_return_scroll_preserved", plan_scroll.scroll_vertical, plan_offset)
	_expect("DR04/p02_return_no_foreign_scroll", host._focus_sequence, focus_sequence)
	await _capture_dr04("S01_return_from_P02")


func _key(code: Key, reverse: bool = false) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventKey.new()
		event.keycode = code
		event.shift_pressed = reverse
		event.pressed = pressed
		root.push_input(event)


func _key_activate(button: Button) -> void:
	button.grab_focus()
	_key(KEY_ENTER)


func _workbar_navigation(host: Control) -> void:
	var initial: Dictionary = host.session.snapshot()
	var work: Dictionary = host._desktop.buttons
	_expect("DR05/workbar_four_actions", work.size(), 4)
	for id: String in work:
		_expect("DR05/workbar_hit_width:" + id, work[id].size.x >= 42, true)
		_expect("DR05/workbar_name:" + id, not work[id].accessibility_name.is_empty(), true)
	_key_activate(host.controls.open_company)
	_expect("DR05/company_window", host._desktop.panels.company.visible, true)
	_key_activate(host.controls.open_assets)
	await process_frame
	var assets: Panel = host._desktop.panels.assets
	_expect(
		"DR05/assets_help_independent",
		assets.visible and host._desktop.panels.company.visible,
		true
	)
	var asset_text: String = host._desktop._company_fields.assets.assets.content
	_expect("DR05/assets_help_value", asset_text.begins_with("현재 총 자산 1,000,000"), true)
	_expect("DR05/read_funds", host._desktop._company_fields.company.cash.content, "1,000,000")
	assets.settings.grab_focus()
	_key(KEY_ENTER)
	await process_frame
	var menu: PopupMenu = assets.settings.get_popup()
	_expect("DR05/assets_menu_open", menu.visible, true)
	# Modal native windows handle Escape before Viewport.push_input. Exercise the host path here.
	var escape := InputEventKey.new()
	escape.keycode = KEY_ESCAPE
	escape.pressed = true
	host._input(escape)
	_expect(
		"DR05/escape_menu_only", assets.visible and not assets.settings.get_popup().visible, true
	)
	_key(KEY_TAB)
	_key(KEY_TAB, true)
	_key(KEY_ESCAPE)
	_expect(
		"DR05/escape_only_help", not assets.visible and host._desktop.panels.company.visible, true
	)
	_expect("DR05/help_focus_return", root.gui_get_focus_owner(), host.controls.open_assets)
	_key_activate(host.controls.open_company)
	_expect("DR05/workbar_reads_no_effect", host.session.snapshot(), initial)


func _finance_amounts() -> void:
	var finance: Control = _host.finance_view
	var window: Panel = _host._finance_window
	var positive := Finance.amount_text(123456789012)
	var negative := Finance.amount_text(-123456789012)
	_expect("DR04/amount_positive", positive, "123,456,789,012")
	_expect("DR04/amount_negative", negative, "−123,456,789,012")
	_expect("DR04/amount_zero", Finance.amount_text(0), "0")
	_expect(
		"DR04/amount_exact_int_min",
		Finance.amount_text(-9223372036854775807 - 1),
		"−9,223,372,036,854,775,808"
	)
	var closing: Dictionary = _host.shown.finance_ui.report.value.closing_funds
	var current: Dictionary = _host.shown.finance_ui.current_funds
	_expect(
		"DR04/current_funds_formatted",
		finance.labels.current.text.contains("총현금 " + Finance.amount_text(current.cash)),
		true
	)
	_expect(
		"DR04/closing_funds_formatted",
		finance.labels.report.text.contains("총현금 " + Finance.amount_text(closing.cash)),
		true
	)
	window._apply_setting(2)
	await process_frame
	await process_frame
	_expect("DR04/amount_window_width", window.size.x, 354.0)
	finance.labels.fare.text = positive
	finance.labels.closing_cash.text = negative
	await process_frame
	await process_frame
	_expect("DR04/full_positive_amount_line", finance.labels.fare.get_line_count(), 1)
	_expect("DR04/full_negative_amount_line", finance.labels.closing_cash.get_line_count(), 1)
	window.scroll.scroll_vertical = 0
	var footer: Control = window.footer
	for id: String in ["query", "back"]:
		var button: Button = finance.controls[id]
		_expect("P07/fixed_" + id, footer.is_ancestor_of(button), true)
		_expect(
			"P07/reachable_" + id, window.get_global_rect().encloses(button.get_global_rect()), true
		)
		_expect("P07/target_" + id, button.size.x >= 32.0 and button.size.y >= 32.0, true)
	await _capture_dr04("P07_signed_amounts_354")
	finance.present(_host.shown)
	finance.controls.detail.button_pressed = false
	await _capture_dr04("P07_closing_summary_354")


func _drag_panel(origin: Vector2, delta: Vector2, send_motion: bool = true) -> void:
	var press := InputEventMouseButton.new()
	press.button_index = MOUSE_BUTTON_LEFT
	press.position = origin
	press.global_position = origin
	press.pressed = true
	root.push_input(press, true)
	var motion := InputEventMouseMotion.new()
	motion.position = origin + delta
	motion.global_position = origin + delta
	motion.relative = delta
	motion.button_mask = MOUSE_BUTTON_MASK_LEFT
	if send_motion:
		root.push_input(motion, true)
	var release := InputEventMouseButton.new()
	release.button_index = MOUSE_BUTTON_LEFT
	release.position = motion.position
	release.global_position = motion.global_position
	root.push_input(release, true)


func _capture_dr04(id: String) -> void:
	if _dr04_capture_dir.is_empty() or DisplayServer.get_name() == "headless":
		return
	await RenderingServer.frame_post_draw
	var image := root.get_texture().get_image()
	var path := _dr04_capture_dir.path_join(id + ".png")
	_expect("DR04/capture:" + id, image.save_png(path), OK)
	print(
		"DR04_GUI ",
		JSON.stringify(
			{
				"id": id,
				"window_size": str(root.size),
				"viewport_size": str(root.get_visible_rect().size),
				"window_mode": root.mode,
				"dpi": DisplayServer.screen_get_dpi(root.current_screen),
				"renderer": RenderingServer.get_current_rendering_driver_name()
			}
		)
	)


func _enter_p05() -> void:
	_host.controls.open_tenders.pressed.emit()
	_host.tender_view.show_list()
	_key_activate(_host.tender_view._list.buttons.B01)
	_expect("V05_detail_precondition", _host.tender_view.page, "P02")
	_host.tender_view.controls.handoff.pressed.emit()
	_expect("V05_P05_precondition", _host.tender_view.page, "P05")
	_expect("V05_P05_visible", _host.tender_view.controls.construction.is_visible_in_tree(), true)


func _rejected_queries(confirmed: Dictionary, effects: String) -> void:
	var wrong_key := confirmed.duplicate(true)
	wrong_key.report_key = "invalid-report-key"
	var wrong_report := confirmed.duplicate(true)
	wrong_report.first_valid_report = {}
	for invalid: Dictionary in [wrong_key, wrong_report, {}]:
		_host.finance_view.query_requested.emit(invalid)
		_expect("V05_rejected_stays_report", _host.finance_view.visible, true)
		_expect("V05_rejected_no_tenders", _host.tender_view.visible, false)
		_expect("V05_rejected_keeps_P05", _host.tender_view.page, "P05")
		_expect("V05_rejected_feedback", _host.finance_view.labels.feedback.text.is_empty(), false)
		_expect("V05_rejected_no_return", _host._reports.query_return.is_empty(), true)
		_expect("V05_rejected_no_effect", FX.effects(_session), effects)


func _consumer_cases() -> void:
	for id: String in _fixture.scenarios:
		var pair := _consumer_pair(_fixture.scenarios[id], id)
		var op: Control = pair.operations
		var finance: Control = pair.finance
		var state: Dictionary = pair.session.snapshot()
		_expect("U19_render_" + id, op.present(state) and finance.present(state), true)
		if id == "preopen":
			_expect("U05_preopen_reason", op.labels.status.text.contains("개통 전"), true)
		if id == "zero_demand":
			_expect("U05_real_zero", op.labels.totals.text.contains("요청 0"), true)
			_expect("U10_unclosed", op.labels.satisfaction.text.contains("마감 후 산출"), true)
		if id == "satisfaction_unavailable":
			_expect("U10_arithmetic", op.labels.satisfaction.text.begins_with("현재 만족도 산출 오류"), true)
		if id == "unknown_source_failure":
			_expect("U19_outer_failure", op.labels.status.text.contains("신규 탑승 가능"), false)
		if id == "next_supply_unavailable":
			_expect("U13_query_failure", finance.controls.query.disabled, true)
		if id == "report_failure":
			_expect("U09_report_error", finance.labels.report.text.contains("확인할 수 없습니다"), true)
			_expect("U09_current_kept", finance.labels.current.text.contains("총현금"), true)
		if id == "zero_fixed_report":
			_expect("U10_zero_report", finance.labels.report.text.contains("운영비 발생 0"), true)
		for key: String in finance.labels:
			var mode := TextServer.AUTOWRAP_WORD_SMART
			if key in ["query", "feedback"]:
				mode = TextServer.AUTOWRAP_WORD
			_expect("U18_wrap_" + id + "_" + key, finance.labels[key].autowrap_mode, mode)
		op.queue_free()
		finance.queue_free()
	_restriction_cases()
	var pair := _consumer_pair(_fixture.scenarios.actual_open, "invalid_recovery")
	var op: Control = pair.operations
	var finance: Control = pair.finance
	var state: Dictionary = pair.session.snapshot()
	op.present(state)
	var invalid: Dictionary = state.duplicate(true)
	invalid.operations_ui.snapshot = "wrong"
	op.present(invalid)
	_expect("U19_bad_type_clears", op.labels.totals.text, "")
	_expect("U19_bad_type_failure", op.labels.status.text.contains("확인할 수 없습니다"), true)
	invalid.erase("operations_ui")
	op.present(invalid)
	_expect("U19_missing_clears", op.labels.totals.text, "")
	op.present(state)
	_expect("U19_recovery", op.labels.status.text.contains("신규 탑승 가능"), true)
	var failure := state.duplicate(true)
	failure.operations_ui.status = "FAILED"
	failure.operations_ui.available = false
	op.present(failure)
	_expect("U19_no_stale_allow", op.labels.status.text.contains("신규 탑승 가능"), false)
	_expect("U10_fraction_integer", Operations.fraction([55, 1]), "55점")
	_expect(
		"U10_fraction_exact",
		Operations.fraction([9223372036854775807, 3]),
		"9223372036854775807/3점"
	)
	_expect("U10_no_rounding", Operations.fraction([151, 3]), "151/3점")
	op.queue_free()
	finance.queue_free()
	_consumer_boundaries()
	await process_frame


func _restriction_cases() -> void:
	var recovery: Dictionary = _fixture.l2_supplement.scenarios.l2_restriction_recovery
	var pair := _consumer_pair(recovery.before, "restriction_recovery")
	var op: Control = pair.operations
	var finance: Control = pair.finance
	for id: String in ["before", "restricted", "B0_still_insufficient", "resumed"]:
		var state := _state(recovery[id], pair.session.snapshot())
		op.present(state)
		finance.present(state)
		var expected: String = {
			"before": "신규 탑승 가능",
			"restricted": "미지급금으로",
			"B0_still_insufficient": "다음 구간 운영비 부족",
			"resumed": "신규 탑승 가능"
		}[id]
		_expect("U06_" + id, op.labels.status.text.contains(expected), true)
		_expect("U08_payment_label_" + id, finance.labels.activity.text.contains("운영비 지급 합계"), true)
	op.queue_free()
	finance.queue_free()


func _consumer_pair(packet: Dictionary, label: String) -> Dictionary:
	var value := _display_session(packet, label)
	var op := Operations.new()
	var finance := Finance.new()
	op.bind_session(value)
	finance.bind_session(value)
	root.add_child(op)
	root.add_child(finance)
	return {"session": value, "operations": op, "finance": finance}


func _display_session(packet: Dictionary, label: String) -> DisplaySession:
	var value := DisplaySession.new(FX.Loader.load_data().data, {})
	value.enable_operations_ui()
	value.fixture_label = "DEV023-CONSUMER_FIXTURE " + label
	# 과거 소비 표본의 선택 문맥을 고정하고 후속 이상 관측에서 기대일을 다시 읽지 않는다.
	value.expected_report_day = (
		packet.finance_ui.report.day_id
		if packet.finance_ui.report_selection == "FIXED_DAY"
		else packet.operations_ui.observation.day_id - 1
	)
	value.display = _state(packet, value.snapshot())
	value.display.fixture_label = value.fixture_label
	value.pipeline.clock.paused = true
	return value


func _consumer_boundaries() -> void:
	var original: Dictionary = _fixture.scenarios.actual_first_report.duplicate(true)
	var pair := _consumer_pair(original, "binding_boundaries")
	var op: Control = pair.operations
	var finance: Control = pair.finance
	var state: Dictionary = pair.session.snapshot()
	var effects := FX.effects(pair.session)
	op.present(state)
	finance.present(state)
	_expect("D26_fixture_unchanged", original, _fixture.scenarios.actual_first_report)
	_expect("D26_valid_report_query", finance.controls.query.disabled, false)
	_expect("D26_report_copy_current", finance.confirmation_current(finance._confirmed), true)
	for kind: String in ["foreign", "stale"]:
		var invalid := state.duplicate(true)
		if kind == "foreign":
			invalid.run_scope = "foreign-run"
			invalid.view_revision += 1000
		else:
			invalid.view_revision -= 1
		_expect("D26_reject_operations_" + kind, op.present(invalid), false)
		_expect("D26_reject_finance_" + kind, finance.present(invalid), false)
		_expect("D26_keep_operations_" + kind, op.shown, state)
		_expect("D26_keep_finance_" + kind, finance.shown, state)
	for kind: String in ["scope", "day", "value"]:
		var invalid := state.duplicate(true)
		match kind:
			"scope":
				invalid.finance_ui.report.display_key = "foreign/day-4"
			"day":
				invalid.finance_ui.report.day_id = 3
			"value":
				invalid.finance_ui.report.value.day_id = 3
		finance.present(invalid)
		_expect(
			"D26_bad_report_hidden_" + kind, finance.labels.report.text.contains("고정 과거"), false
		)
		_expect("D26_bad_report_query_" + kind, finance.controls.query.disabled, true)
		finance.present(state)
		_expect("D26_report_recovery_" + kind, finance.controls.query.disabled, false)
	_expect("D26_consumer_no_model_effect", FX.effects(pair.session), effects)
	op.queue_free()
	finance.queue_free()


func _map_cases() -> void:
	var state := _state(_fixture.scenarios.actual_open, FX.session().snapshot())
	var map: Control = _host.map_view
	map.present(state)
	_expect("U16_actual_route", map.operating_stops.size(), 6)
	_expect("U16_cohort_markers", map.flow_markers.size(), 3)
	var before: Array = map.flow_markers.duplicate(true)
	for index: int in 5:
		map.queue_redraw()
		map.present(state)
	_expect("U16_draw_no_advance", map.flow_markers, before)
	state.clock.remainder = 2500000
	map.present(state)
	_expect("U16_authoritative_interpolation", map.flow_markers[0].progress, 0.5)
	for speed: int in [1, 2, 4]:
		state.clock.speed = speed
		map.present(state)
		_expect("U16_same_time_speed_" + str(speed), map.flow_markers[0].progress, 0.5)
	state.operations_ui.available = false
	state.operations_ui.status = "FAILED"
	map.present(state)
	_expect("U19_failed_map_clears", map.flow_markers.size(), 0)


func _state(packet: Dictionary, base: Dictionary) -> Dictionary:
	var state := base.duplicate(true)
	for key: String in ["operations_ui", "finance_ui", "next_business_ui"]:
		state[key] = packet.get(key, {}).duplicate(true)
	var observation: Dictionary = packet.operations_ui.observation
	state.view_revision = packet.operations_ui.view_revision
	for key: String in observation:
		state.current[key] = observation[key]
	state.clock.simulation_minute = observation.simulation_minute
	state.clock.day_id = observation.day_id
	state.clock.paused = true
	state.clock.remainder = 0
	# 보관 표본은 불변이다. 복제본의 일치하는 보고/조회 키만 시험 Session에 귀속한다.
	var report: Dictionary = state.finance_ui.report
	var suffix := "/day-%d" % report.day_id
	if report.display_key.begins_with("run-") and report.display_key.ends_with(suffix):
		var recorded_scope: String = report.display_key.trim_suffix(suffix)
		report.display_key = state.run_scope + suffix
		var next: Dictionary = state.next_business_ui
		var next_day: int = next.get("first_valid_report", {}).get("day_id", -1)
		if next.get("report_key") == "%s/day-%d" % [recorded_scope, next_day]:
			next.report_key = "%s/day-%d" % [state.run_scope, next_day]
	return state


func _integers(value: Variant) -> Variant:
	if value is float and value == floor(value):
		return int(value)
	if value is Array:
		return value.map(_integers)
	if value is Dictionary:
		for key: Variant in value:
			value[key] = _integers(value[key])
	return value


func _expect(label: String, actual: Variant, expected: Variant) -> void:
	var passed: bool = actual == expected
	_checks.append(
		{"label": label, "passed": passed, "actual": str(actual), "expected": str(expected)}
	)
	if not passed:
		_failures += 1
		print("FAIL ", label, " actual=", actual, " expected=", expected)


func _finish() -> void:
	var path := "res://.local/validation/dev023-ui-integration.json"
	if not _dr04_capture_dir.is_empty():
		path = _dr04_capture_dir.path_join("automatic-checks.json")
	if "--verify-failure-exit" in OS.get_cmdline_user_args():
		path = "res://.local/validation/dev023-ui-integration-failure.json"
	var file := FileAccess.open(path, FileAccess.WRITE)
	file.store_string(
		(
			JSON.stringify(
				{
					"kind": "AUTO_UI",
					"checks": _checks,
					"failures": _failures,
					"real_gui": "NOT_INFERRED_FROM_AUTO"
				},
				"\t"
			)
			+ "\n"
		)
	)
	print("DEV023_UI_TEST_RESULT checks=", _checks.size(), " failures=", _failures)
	quit(0 if _failures == 0 else 1)


func _input_log(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		print("DEV023_REAL_INPUT ", event.as_text())
		_capture("F12" if event.keycode == KEY_F12 else "KEY")
	if event is InputEventMouseButton and event.pressed:
		print("DEV023_REAL_INPUT ", event.as_text())
		_capture("MOUSE")


func _capture(label: String) -> void:
	for index: int in 3:
		await process_frame
	_capture_index += 1
	var path := (
		"res://.local/validation/DEV023_GUI_%s_%s_%02d.png"
		% [_case_id, _capture_run, _capture_index]
	)
	root.get_texture().get_image().save_png(path)
	var focus := root.gui_get_focus_owner()
	print(
		"DEV023_GUI_CAPTURE ",
		JSON.stringify(
			{
				"case": _case_id,
				"kind": _kind,
				"label": label,
				"file": path,
				"screen": _host._reading_context().screen,
				"window": str(root.size),
				"viewport": str(root.get_visible_rect()),
				"minute": _host.shown.current.simulation_minute,
				"backing_pipeline_minute": _session.pipeline.clock.minute,
				"effects": FX.effects(_session),
				"tender_page": _host.tender_view.page,
				"tender_visible": _host.tender_view.visible,
				"tender_list_visible": _host.tender_view._list.is_visible_in_tree(),
				"selected_tender": _host.tender_view.selected_id,
				"focus": str(focus.get_path()) if focus != null else "",
				"focus_visible": focus.is_visible_in_tree() if focus != null else false,
				"scroll": _host._scroll.scroll_vertical,
				"selected_report": _host.shown.finance_ui.report,
				"confirmed_query": _host.finance_view._confirmed,
				"operations_text": _host.operations_view.labels.status.text,
				"report_text": _host.finance_view.labels.report.text
			}
		)
	)


func _exit_gui() -> void:
	await _capture("EXIT")
	quit(0)
