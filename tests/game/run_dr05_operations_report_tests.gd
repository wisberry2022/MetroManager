extends SceneTree
## 정상 명령으로 영업을 준비한 뒤 실제 Control의 입력과 표시를 대조한다.

const Host = preload("res://scenes/stage1.tscn")
const FX = preload("res://tests/game/operations_ui_fixtures.gd")
const Operations = preload("res://scripts/ui/operations_view.gd")
const Finance = preload("res://scripts/ui/finance_view.gd")
const AssetLedger = preload("res://scripts/model/company_asset_ledger.gd")

var _host: Control
var _session: RefCounted
var _checks := 0
var _failures := 0
var _capture_dir := ""
var _capture_mode := "ordinary"


func _initialize() -> void:
	_run.call_deferred()


func _run() -> void:
	root.size = Vector2i(1280, 720)
	for arg: String in OS.get_cmdline_user_args():
		if arg.begins_with("--captures="):
			_capture_dir = arg.trim_prefix("--captures=")
		if arg == "--maximized":
			root.mode = Window.MODE_MAXIMIZED
	_session = FX.opened(true).session
	_session.pipeline.clock.paused = true
	_host = Host.instantiate()
	_host.session = _session
	root.add_child(_host)
	_host.set_process(false)
	await _settle()
	_host._open_reading("operations")
	_expect("pre_close_first_disabled", _host.operations_view.controls.first_report.disabled, true)
	_expect("pre_close_finance_enabled", _host.operations_view.controls.finance.disabled, false)
	await _before_first_close()
	_set_time(5760)
	var closed: Dictionary = _host.shown.finance_ui.first_operations_report
	_expect("first_day", closed.get("day_id"), 4)
	_expect("close_phase", closed.asset_valuation.observation_phase, "PRE_EVENT_CLOSE")
	_expect("close_time", closed.asset_valuation.observed_at, 5760)
	_expect("first_enabled", _host.operations_view.controls.first_report.disabled, false)
	_expect("asset_hud_at_midnight", _host._labels.asset_status.text.contains("5760"), true)
	_set_time(5814)
	await _design_followup(closed)
	if "--only-design-followup" in OS.get_cmdline_user_args():
		_finish()
		return
	_asset_display(closed)
	_asset_boundaries()
	await _separate_availability(closed)
	var modes: Array[Window.Mode] = [root.mode]
	if "--both-window-modes" in OS.get_cmdline_user_args():
		modes = [Window.MODE_WINDOWED, Window.MODE_MAXIMIZED]
	for mode: Window.Mode in modes:
		root.mode = mode
		if mode == Window.MODE_WINDOWED:
			root.size = Vector2i(1280, 720)
		await _settle()
		_capture_mode = "maximized" if mode == Window.MODE_MAXIMIZED else "ordinary"
		print(
			"DEV036_WINDOW ",
			JSON.stringify(
				{
					"mode": _capture_mode,
					"client": str(root.size),
					"viewport": str(root.get_visible_rect()),
					"display": DisplayServer.get_name(),
					"dpi": DisplayServer.screen_get_dpi()
				}
			)
		)
		for width: int in [354, 720]:
			await _embedded(width, closed)
			for origin: String in ["operations", "proposal", ""]:
				await _independent(width, closed, origin, false)
				await _independent(width, closed, origin, true)
	await _rollover(closed)
	_finish()


func _finish() -> void:
	print("DEV036_RESULT checks=%d failures=%d" % [_checks, _failures])
	quit(0 if _failures == 0 else 1)


func _set_time(target: int) -> void:
	_session.pipeline.clock.paused = false
	FX.advance_to(_session, target)
	_session.pipeline.clock.paused = true
	_host.present(_session.snapshot())


func _design_followup(closed: Dictionary) -> void:
	_host._open_tenders()
	_layout(_host._business_window, 354, 45)
	var tender: Control = _host.tender_view
	await _click(tender._list.buttons.B01)
	await _click(tender.controls.handoff)
	await _click(tender.controls.construction)
	await _click(_host.construction_view.controls.operations)
	_expect("design_origin_operations", _host._screen, "operations")
	_host._open_reading("finance")
	_host._select_report(1)
	_host._activate_window(_host._business_window)
	await _settle()
	var scroll: ScrollContainer = _host._business_window.scroll
	_host.operations_view.controls.detail.button_pressed = true
	await _settle()
	_scroll_bottom(scroll)
	scroll.mark_reading_move()
	var prior := scroll.scroll_vertical
	_expect("design_origin_scrolled", prior > 0, true)
	var motion: Array[float] = []
	var record := func(offset: float) -> void: motion.append(offset)
	scroll.get_v_scroll_bar().value_changed.connect(record)
	var opener: Button = _host.operations_view.controls.first_report
	var heading: Label = _host._reports.embedded.labels.title
	# TEST_ONLY: the hidden heading can still have a pre-sort rectangle when the button opens it.
	opener.button_down.connect(
		func() -> void: heading.position.y = prior + scroll.size.y + 24.0, CONNECT_ONE_SHOT
	)
	await _click(opener)
	scroll.get_v_scroll_bar().value_changed.disconnect(record)
	var report: Finance = _host._reports.embedded
	var title: Label = report.labels.title
	print(
		"DEV036_FIRST_ENTRY ",
		JSON.stringify(
			{
				"minute": _session.pipeline.clock.minute,
				"prior_scroll": prior,
				"events": motion,
				"scroll": scroll.scroll_vertical,
				"title": str(title.get_global_rect()),
				"body": str(scroll.get_global_rect())
			}
		)
	)
	_expect("design_first_summary_at_top", scroll.scroll_vertical, 0)
	_expect("design_first_summary_focus", root.gui_get_focus_owner(), title)
	_expect(
		"design_first_summary_visible",
		scroll.get_global_rect().intersects(title.get_global_rect()),
		true
	)
	_expect("design_first_report", report.displayed_report, closed)
	_capture("design-first-report-354")
	await _click(report.controls.detail)
	_scroll_bottom(scroll)
	await _settle()
	var before_query := scroll.scroll_vertical
	await _click(report.controls.query)
	_expect("design_query_exit_label", tender.controls.exit.text, "재무·보고로 돌아가기")
	await _click(tender._list.buttons.B01)
	await _click(tender.controls.back)
	await _click(tender.controls.exit)
	_expect("design_same_report_after_return", report.displayed_report, closed)
	_expect("design_saved_scroll_after_query", scroll.scroll_vertical, before_query)
	_expect("design_saved_expansion_after_query", report.controls.detail.button_pressed, true)
	_expect("design_saved_query_focus", root.gui_get_focus_owner(), report.controls.query)
	await _click(report.controls.back)
	_expect("design_p06_scroll_restored", scroll.scroll_vertical, prior)
	await _click(_host.operations_view.controls.back)
	_expect("design_back_to_p05", _host._screen, "construction")
	await _click(_host.construction_view.controls.back)
	_expect("design_tender_handoff_restored", tender.page, "P05")
	await _click(tender.controls.back)
	_expect("design_regular_p02", tender.page, "P02")
	await _click(tender.controls.back)
	_expect("design_regular_p01", tender.page, "P01")
	_expect("design_regular_exit_label", tender.controls.exit.text, "사업 유형으로")
	_capture("design-ordinary-p01-after-query")
	await _click(tender.controls.exit)
	_expect("design_ordinary_exit_destination", _host._screen, "business")


func _asset_display(closed: Dictionary) -> void:
	var current: Dictionary = _host.shown.asset_valuation
	_expect("current_phase", current.observation_phase, "T_COMPLETE")
	_expect("current_time", current.observed_at, 5814)
	_expect("report_pinned", _host.shown.finance_ui.first_operations_report, closed)
	_expect(
		"actual_asset_changed",
		current.value.total_assets != closed.asset_valuation.value.total_assets,
		true
	)
	_expect(
		"hud_total",
		_host._labels.asset.text,
		"총 자산 " + Finance.amount_text(current.value.total_assets)
	)
	_host._open_reading("company")
	_host.present(_session.snapshot())
	_expect(
		"company_value",
		_host._desktop._company_fields.company.assets.content,
		Finance.asset_text("현재 총 자산", current)
	)
	_capture("company-current")
	_host._close_work("company")
	_host._open_reading("assets")
	_host.present(_session.snapshot())
	_expect(
		"assets_help_value",
		_host._desktop._company_fields.assets.assets.content,
		Finance.asset_text("현재 총 자산", current)
	)
	_host._close_work("assets")
	print("DEV036_ASSETS ", JSON.stringify({"current": current, "report": closed}))


func _asset_boundaries() -> void:
	var state: Dictionary = _session.snapshot()
	var source: Dictionary = state.asset_valuation
	var company: String = _session.asset_company_id()
	var zero := source.duplicate(true)
	for key: String in AssetLedger.COMPONENTS + ["total_assets"]:
		zero.value[key] = 0
	var actual := Finance.current_assets(state, zero, company, state.current, 0)
	_expect("asset_zero_is_visible", Finance.asset_value(actual), "0")
	for status: String in ["NOT_PROVIDED", "INCOMPLETE", "FAILED"]:
		var unavailable := source.duplicate(true)
		unavailable.merge(AssetLedger.status_packet(status, "TEST_ONLY"), true)
		var result := Finance.current_assets(
			state, unavailable, company, state.current, state.current.funds.cash
		)
		_expect("asset_status_" + status, result.status, status)
		_expect("asset_value_" + status, Finance.asset_value(result), "—")
	var foreign := source.duplicate(true)
	foreign.company_id = "OTHER"
	var rejected := Finance.current_assets(
		state, foreign, company, state.current, state.current.funds.cash
	)
	_expect("asset_foreign_rejected", rejected.status, "FAILED")
	var legacy: Dictionary = state.finance_ui.report.duplicate(true)
	legacy.erase("asset_valuation")
	var historic := Finance.closing_assets(legacy, state.run_scope, company)
	_expect("legacy_asset_no_backfill", historic.status, "NOT_PROVIDED")


func _separate_availability(closed: Dictionary) -> void:
	var packet: Dictionary = _session.snapshot()
	packet.next_business_ui.status = "FAILED"
	packet.next_business_ui.available = false
	packet.next_business_ui.reason_codes = ["TENDER_SUPPLY_UNAVAILABLE"]
	_host._open_reading("operations")
	_host._reports.open_first()
	_host.present(packet)
	await _settle()
	var view: Finance = _host._reports.embedded
	_expect("report_available_without_query", view.displayed_report, closed)
	_expect("query_unavailable", view.controls.query.disabled, true)
	_expect("query_reason", view.labels.query.text.contains("공고 자료를 확인할 수 없습니다"), true)
	_host._reports.back_to_operations()
	_host.present(_session.snapshot())
	await _settle()


func _before_first_close() -> void:
	_layout(_host._business_window, 354, 45)
	await _settle()
	_check_operations_summary("opening")
	_capture("operations-354-just-opened")
	_set_time(4835)
	await _settle()
	_check_operations_summary("operating")
	_capture("operations-354-active")
	_host._open_reading("finance")
	_layout(_host._finance_window, 354, 45)
	await _settle()
	var view: Finance = _host.finance_view
	var reason: Label = view.labels.query
	var footer: HBoxContainer = _host._finance_window.footer
	_expect("preclose_query_disabled", view.controls.query.disabled, true)
	_expect("preclose_reason_words", reason.text, "첫 영업 마감 보고가 필요합니다.\n마감 후 공고를 조회할 수 있습니다.")
	_expect("preclose_reason_visible", reason.is_visible_in_tree(), true)
	_expect("preclose_reason_lines", reason.get_line_count(), 2)
	_expect("preclose_reason_full", reason.size.y >= reason.get_combined_minimum_size().y, true)
	_expect(
		"preclose_reason_in_footer",
		footer.get_global_rect().encloses(reason.get_global_rect()),
		true
	)
	_expect(
		"preclose_reason_no_overlap",
		reason.get_global_rect().end.y <= view.controls.query.get_global_rect().position.y,
		true
	)
	for id: String in ["query", "refresh", "back"]:
		var button: Button = view.controls[id]
		_expect(
			"preclose_footer_" + id,
			footer.get_global_rect().encloses(button.get_global_rect()),
			true
		)
		_expect("preclose_target_" + id, button.size.x >= 32.0 and button.size.y >= 32.0, true)
	await _click(view.controls.refresh)
	_capture("independent-354-query-unavailable")
	_host._open_reading("operations")


func _check_operations_summary(phase: String) -> void:
	var view: Control = _host.operations_view
	var current := Operations.operation(_host.shown)
	var finance: Dictionary = _host.shown.finance_ui.current_activity
	_expect(
		phase + "_completed",
		view.labels.completed.text,
		Finance.amount_text(current.daily.completed) + " 통행"
	)
	_expect(phase + "_fare", view.labels.fare.text, Finance.amount_text(finance.fare))
	_expect(phase + "_cost", view.labels.cost.text, Finance.amount_text(finance.operating_cost))
	_expect(
		phase + "_observation",
		view.labels.observation.text.contains("게임분 %d" % current.simulation_minute),
		true
	)
	_expect(
		phase + "_technical_reason_hidden",
		view.labels.status.text.contains("[OUTSIDE_SERVICE_HOURS]"),
		false
	)
	_expect(
		phase + "_metric_order",
		view._metrics.get_child(0).is_ancestor_of(view.labels.completed),
		true
	)
	_expect(
		phase + "_metric_order_fare",
		view._metrics.get_child(1).is_ancestor_of(view.labels.fare),
		true
	)
	_expect(
		phase + "_metric_order_cost",
		view._metrics.get_child(2).is_ancestor_of(view.labels.cost),
		true
	)


func _check_finance_summary(view: Finance, closed: Dictionary, width: int) -> void:
	_expect("summary_columns", view._metrics.columns, 1 if width == 354 else 3)
	_expect("summary_fare", view.labels.fare.text, Finance.amount_text(closed.value.fare))
	_expect(
		"summary_cost",
		view.labels.cost.text.contains(Finance.amount_text(closed.value.operating_cost)),
		true
	)
	_expect(
		"summary_cash",
		view.labels.closing_cash.text,
		Finance.amount_text(closed.value.closing_funds.cash)
	)
	_expect("summary_context", view.labels.report_context.text.contains("완료"), true)


func _embedded(width: int, closed: Dictionary) -> void:
	_host._open_reading("finance")
	_host._select_report(2)
	var independent: Dictionary = _host.finance_view.reading_context()
	_host._open_reading("operations")
	_layout(_host._business_window, width, 45)
	await _settle()
	var layout: Rect2 = _host._business_window.get_rect()
	_check_operations_summary("after_close")
	_capture("operations-%d-after-close" % width)
	var effects := FX.effects(_session)
	await _click(_host.operations_view.controls.first_report)
	_expect("embedded_business_window", _host._active_window, _host._business_window)
	_expect("embedded_view", _host._screen, "first_report")
	var view: Finance = _host._reports.embedded
	_expect("embedded_report", view.displayed_report, closed)
	_check_finance_summary(view, closed, width)
	_expect("embedded_independent_unchanged", _host.finance_view.reading_context(), independent)
	_expect("embedded_independent_day", _session.finance_report_day(), 2)
	_capture("embedded-%d-summary" % width)
	if not view.controls.detail.button_pressed:
		await _click(view.controls.detail)
	_expect("embedded_expand_before_query", view.controls.detail.button_pressed, true)
	view.controls.current_detail.button_pressed = true
	_scroll_bottom(_host._business_window.scroll)
	await _settle()
	var scroll: int = _host._business_window.scroll.scroll_vertical
	_capture("embedded-%d-expanded" % width)
	await _click(view.controls.query)
	_expect("embedded_P01", _host.tender_view.page, "P01")
	_expect("embedded_query_exit_label", _host.tender_view.controls.exit.text, "재무·보고로 돌아가기")
	await _click(_host.tender_view._list.buttons.B02)
	_expect("embedded_P02", _host.tender_view.page, "P02")
	await _escape()
	_expect("embedded_exact_report", view.displayed_report, closed)
	_expect("embedded_expand_restored", view.controls.detail.button_pressed, true)
	_expect(
		"embedded_current_expansion_restored", view.controls.current_detail.button_pressed, true
	)
	_expect("embedded_scroll_restored", _host._business_window.scroll.scroll_vertical, scroll)
	_expect("embedded_query_focus", root.gui_get_focus_owner(), view.controls.query)
	_expect("embedded_layout", _host._business_window.get_rect(), layout)
	_expect("embedded_opacity", _host._business_window.transparency.value, 45.0)
	await _click(view.controls.back)
	_expect("embedded_return_operations", _host._screen, "operations")
	_expect(
		"embedded_operations_focus",
		root.gui_get_focus_owner(),
		_host.operations_view.controls.first_report
	)
	_expect("embedded_effects", FX.effects(_session), effects)
	_capture("operations-%d-restored" % width)


func _independent(width: int, closed: Dictionary, origin: String, keyboard: bool) -> void:
	if origin.is_empty():
		_host._close_work("business")
	else:
		_host._open_reading(origin)
		_layout(_host._business_window, width, 45)
		_scroll_bottom(_host._business_window.scroll)
		await _settle()
	var rect: Rect2 = _host._business_window.get_rect()
	var prior_scroll: int = _host._business_window.scroll.scroll_vertical
	_host._open_reading("finance")
	var opacity := 45 if origin == "proposal" else 0
	_layout(_host._finance_window, width, opacity)
	_host._select_report(4)
	var view: Finance = _host.finance_view
	await _settle()
	_check_finance_summary(view, closed, width)
	_check_report_day_picker(view, width)
	_capture("independent-%d-summary" % width)
	view.controls.detail.button_pressed = true
	view.controls.current_detail.button_pressed = true
	_scroll_bottom(_host._finance_window.scroll)
	await _settle()
	var report_scroll: int = _host._finance_window.scroll.scroll_vertical
	var effects := FX.effects(_session)
	var source := origin if not origin.is_empty() else "temporary"
	_capture("independent-%d-%s-%s" % [width, source, "escape" if keyboard else "back"])
	if keyboard:
		await _key_activate(view.controls.query)
	else:
		await _click(view.controls.query)
	_expect("independent_P01", _host._screen, "tenders")
	_expect("independent_query_exit_label", _host.tender_view.controls.exit.text, "재무·보고로 돌아가기")
	if keyboard:
		await _key_activate(_host.tender_view._list.buttons.B02)
		_expect("independent_P02", _host.tender_view.page, "P02")
		await _escape()
	else:
		await _click(_host.tender_view.controls.exit)
	_expect("independent_active", _host._active_window, _host._finance_window)
	_expect("independent_same_report", view.displayed_report, closed)
	_expect("independent_expanded", view.controls.detail.button_pressed, true)
	_expect("independent_current_expanded", view.controls.current_detail.button_pressed, true)
	_expect("independent_scroll", _host._finance_window.scroll.scroll_vertical, report_scroll)
	_expect("independent_query_focus", root.gui_get_focus_owner(), view.controls.query)
	_expect("independent_report_opacity", _host._finance_window.transparency.value, float(opacity))
	_expect(
		"independent_business_visibility", _host._business_window.visible, not origin.is_empty()
	)
	if not origin.is_empty():
		_expect("independent_business_page", _host._desktop.business_page, origin)
		_expect("independent_business_geometry", _host._business_window.get_rect(), rect)
		_expect("independent_business_opacity", _host._business_window.transparency.value, 45.0)
		_expect(
			"independent_business_scroll",
			_host._business_window.scroll.scroll_vertical,
			prior_scroll
		)
	_expect("independent_effects", FX.effects(_session), effects)


func _check_report_day_picker(view: Finance, width: int) -> void:
	var caption: Label = view.labels.selection
	var day: OptionButton = view.controls.day
	var first: Button = view.controls.first
	var panel: Panel = _host._finance_window
	var row := day.get_global_rect()
	var label := caption.get_global_rect()
	_expect("report_picker_full_caption", caption.text, "마감 보고일 선택")
	_expect("report_picker_one_caption_line", caption.get_line_count(), 1)
	_expect("report_picker_stable_selection", day.get_selected_id(), 4)
	_expect(
		"report_picker_one_action_row",
		is_equal_approx(row.position.y, first.global_position.y),
		true
	)
	_expect("report_picker_compact_label_above", row.position.y >= label.end.y, width == 354)
	for action: Control in [day, first]:
		_expect("report_picker_hit_area", action.size.x >= 32 and action.size.y >= 32, true)
		_expect(
			"report_picker_in_reading_width",
			action.get_global_rect().end.x <= panel.scroll.get_global_rect().end.x,
			true
		)
	_expect("report_picker_query_in_footer", panel.footer.is_ancestor_of(view.controls.query), true)


func _rollover(closed: Dictionary) -> void:
	_session._finance_day = -1
	_host.present(_session.snapshot())
	_host._open_reading("finance")
	await _settle()
	await _click(_host.finance_view.controls.query)
	_set_time(7200)
	_expect("latest_advanced_during_query", _host.finance_view.displayed_report.day_id, 5)
	await _escape()
	_expect("rollover_same_report", _host.finance_view.displayed_report, closed)
	_expect("rollover_pinned_day", _session.finance_report_day(), 4)


func _layout(panel: Panel, width: int, transparency: int) -> void:
	panel._requested_size = Vector2(width, 420)
	panel._height_adjusted = true
	panel._layout_side = -1.0
	panel._requested_position = Vector2(24, 32)
	panel.transparency.value = transparency
	panel.fit_workspace()


func _click(button: Button) -> void:
	await _settle()
	var parent := button.get_parent()
	while parent != null and not parent is ScrollContainer:
		parent = parent.get_parent()
	if parent is ScrollContainer:
		var scroll := parent as ScrollContainer
		if not scroll.get_global_rect().has_point(button.get_global_rect().get_center()):
			scroll.ensure_control_visible(button)
			await _settle()
	var point := button.get_global_rect().get_center()
	print(
		"DEV036_INPUT ",
		JSON.stringify(
			{
				"button": str(button.name),
				"screen": _host._screen,
				"position": str(point),
				"enabled": not button.disabled,
				"minute": _session.pipeline.clock.minute
			}
		)
	)
	for pressed: bool in [true, false]:
		var input := InputEventMouseButton.new()
		input.position = point
		input.global_position = point
		input.button_index = MOUSE_BUTTON_LEFT
		input.pressed = pressed
		root.push_input(input, true)
	await _settle()


func _escape() -> void:
	await _key(KEY_ESCAPE)


func _key_activate(button: Button) -> void:
	button.grab_focus()
	await _settle()
	await _key(KEY_ENTER)


func _key(code: Key) -> void:
	print(
		"DEV036_KEY ",
		JSON.stringify(
			{
				"screen": _host._screen,
				"key": OS.get_keycode_string(code),
				"focus": str(root.gui_get_focus_owner()),
				"minute": _session.pipeline.clock.minute
			}
		)
	)
	for pressed: bool in [true, false]:
		var input := InputEventKey.new()
		input.keycode = code
		input.pressed = pressed
		root.push_input(input)
	await _settle()


func _scroll_bottom(scroll: ScrollContainer) -> void:
	scroll.follow_focus = false
	scroll.scroll_vertical = int(scroll.get_v_scroll_bar().max_value)


func _settle() -> void:
	for index: int in 4:
		await process_frame


func _capture(label: String) -> void:
	if not _capture_dir.is_empty() and DisplayServer.get_name() != "headless":
		var image := root.get_texture().get_image()
		if image != null and not image.is_empty():
			var target := _capture_dir.path_join(_capture_mode + "-" + label + ".png")
			_expect("capture_" + label, image.save_png(target), OK)


func _expect(label: String, actual: Variant, expected: Variant) -> void:
	_checks += 1
	if actual != expected:
		_failures += 1
		printerr(
			(
				"FAIL %s actual=%s expected=%s"
				% [label, str(actual).left(200), str(expected).left(200)]
			)
		)
