extends SceneTree
## DEV-033: 제품 Host와 두 권위 공고의 화면 입력을 고정 시점에서 검사한다.

const Main = preload("res://scenes/main.tscn")
const Catalog = preload("res://scripts/ui/tender_catalog.gd")

var _host: Control
var _output := ""
var _rows: Array[Dictionary] = []
var _checks := 0
var _failures := 0


func _initialize() -> void:
	call_deferred("_run")


func _run() -> void:
	for argument: String in OS.get_cmdline_user_args():
		if argument.begins_with("--output="):
			_output = argument.trim_prefix("--output=")
	if not _output.is_empty():
		DirAccess.make_dir_recursive_absolute(_output)
	root.size = Vector2i(1280, 720)
	root.content_scale_size = Vector2i(1152, 648)
	root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	root.content_scale_aspect = Window.CONTENT_SCALE_ASPECT_EXPAND
	if "--maximized" in OS.get_cmdline_user_args():
		root.mode = Window.MODE_MAXIMIZED
	var main := Main.instantiate()
	root.add_child(main)
	await _layout()
	_host = main.get_child(main.get_child_count() - 1)
	_host.set_process(false)
	var clock: GameClock = _host.session.pipeline.clock
	_host.session.advance_usec(ceili((411 - clock.minute) * 5000000.0 / 12.0))
	clock.paused = true
	_host.reset_observation()
	var before: Dictionary = _host.session.snapshot()
	_check("real run at T411", before.clock.simulation_minute == 411 and before.clock.paused)
	await _activate(_host.controls.open_business, false)
	var window: Panel = _host._business_window
	for width: int in [354, 720]:
		window._apply_setting(2 if width == 354 else 3)
		window.transparency.value = 45 if width == 354 else 0
		await _layout()
		_check(
			"chooser two cards %d" % width,
			(
				_host._desktop.chooser.get_child_count() == 2
				and _host._desktop.chooser.is_visible_in_tree()
			)
		)
		_check(
			"chooser layout %d" % width,
			_host._desktop.chooser.columns == (1 if width == 354 else 2)
		)
		await _capture("chooser-%d" % width)
		await _check_proposal_card(window, width, before)
		await _activate(_host.controls.open_tenders, width == 720)
		var catalog: Catalog = _host.tender_view._list
		_check("catalog layout %d" % width, catalog.compact == (width == 354))
		_check("catalog real ids %d" % width, catalog.buttons.keys() == ["B01", "B02"])
		await _capture("P01-%d" % width)
		for id: String in ["B01", "B02"]:
			for keyboard: bool in [false, true]:
				await _round_trip(window, catalog, id, keyboard, width, before)
		_key(KEY_ESCAPE)
		await _layout()
		_check("P02 Escape closes window %d" % width, not window.visible)
		_check(
			"P02 Escape restores workbar %d" % width,
			root.gui_get_focus_owner() == _host.controls.open_business
		)
		_check("Escape no effect %d" % width, _host.session.snapshot() == before)
		await _activate(_host.controls.open_business, false)
		_host.tender_view.controls.back.pressed.emit()
		await _layout()
		await _activate(_host.tender_view.controls.exit, true)
		await _layout()
	_host._close_work("business")
	var evidence := {
		"clock": before.clock,
		"tenders":
		before.tender_ui.snapshot.tenders.map(
			func(row: Dictionary) -> Dictionary: return {"terms": row.terms, "state": row.state}
		),
		"client": [root.size.x, root.size.y],
		"viewport": [root.get_visible_rect().size.x, root.get_visible_rect().size.y],
		"dpi": DisplayServer.screen_get_dpi(root.current_screen),
		"checks": _checks,
		"failures": _failures,
		"round_trips": _rows,
	}
	if not _output.is_empty():
		var file := FileAccess.open(_output.path_join("result.json"), FileAccess.WRITE)
		file.store_string(JSON.stringify(evidence, "\t") + "\n")
	print("DEV033_CATALOG_RESULT ", JSON.stringify(evidence))
	quit(0 if _failures == 0 else 1)


func _round_trip(
	window: Panel, catalog: Catalog, id: String, keyboard: bool, width: int, actual: Dictionary
) -> void:
	var prefix := "%d-%s-%s" % [width, id, "keyboard" if keyboard else "mouse"]
	var view: Control = _host.tender_view
	var button := catalog.buttons[id]
	var geometry := window.get_global_rect()
	var opacity: float = window.transparency.value
	var scroll: ScrollContainer = window.scroll
	var fields: String = button.accessibility_name
	var project := "P-A" if id == "B01" else "P-B"
	for field: String in [id + "-R1", project, "발주기관", "마감 게임분", "상태"]:
		_check(prefix + " field " + field, field in fields)

	# 사용자가 낮춘 창 높이에서도 잘린 행을 스크롤해서 읽을 수 있어야 한다.
	window._requested_size.y = 300
	window.fit_workspace()
	await _layout()
	geometry = window.get_global_rect()
	if keyboard:
		view.labels.title.grab_focus()
		for index: int in 6:
			if root.gui_get_focus_owner() == button:
				break
			_key(KEY_TAB)
			await _layout()
		_check(prefix + " Tab reaches exact notice", root.gui_get_focus_owner() == button)
	else:
		scroll.ensure_control_visible(button)
		await _layout()
	var offset := scroll.scroll_vertical
	if keyboard:
		_key(KEY_ENTER)
	else:
		var visible := button.get_global_rect().intersection(scroll.get_global_rect())
		_check(prefix + " pointer row accessible", visible.has_area())
		_mouse(visible.get_center())
	await _layout()
	_check(prefix + " opens exact P02 once", view.page == "P02" and view.selected_id == id)
	_check(
		prefix + " shows terms for that notice",
		id + "-R1" in view.labels.summary.text and project in view.labels.summary.text
	)
	_check(prefix + " no new commands on opening", _host.session.snapshot() == actual)
	_check(
		prefix + " preserves geometry on opening",
		window.get_global_rect().is_equal_approx(geometry) and window.transparency.value == opacity
	)
	_check(prefix + " back is fixed outside scroll", not scroll.is_ancestor_of(view.controls.back))
	await _capture("P02-" + prefix)
	await _activate(view.controls.back, keyboard)
	_check(
		prefix + " selected row restored",
		view.page == "P01" and view.selected_id == id and button.button_pressed
	)
	_check(prefix + " exact row focus restored", root.gui_get_focus_owner() == button)
	_check(prefix + " scroll restored", scroll.scroll_vertical == offset)
	_check(
		prefix + " window restored",
		window.get_global_rect().is_equal_approx(geometry) and window.transparency.value == opacity
	)
	_check(prefix + " no game effect after return", _host.session.snapshot() == actual)
	await _capture("P01-return-" + prefix)
	_rows.append(
		{
			"id": id,
			"fields": fields,
			"project": project,
			"width": width,
			"opacity": opacity,
			"input": "keyboard" if keyboard else "mouse",
			"offset": offset,
			"restored": scroll.scroll_vertical
		}
	)
	# 다음 비교를 기본 높이에서 시작하고 마지막 Escape는 P02에서 검증한다.
	window._requested_size.y = 452
	window.fit_workspace()
	await _layout()
	if id == "B02" and keyboard:
		_key(KEY_ENTER)
		await _layout()
		_check(prefix + " Escape starts in P02", view.page == "P02")
		await _capture("P02-%d" % width)


func _check_proposal_card(window: Panel, width: int, before: Dictionary) -> void:
	var proposal: Button = _host.controls.open_proposals
	var chooser: GridContainer = _host._desktop.chooser
	var prefix := "proposal card %d " % width
	for card: Button in chooser.get_children():
		var content: Control = _host._desktop._job_cards[card]
		_check(
			prefix + "content fits " + card.name,
			card.get_global_rect().encloses(content.get_global_rect())
		)
		_check(prefix + "target " + card.name, card.size.y >= 32 and card.size.x >= 32)
	window.scroll.ensure_control_visible(proposal)
	await _layout()
	_check(
		prefix + "reachable",
		window.scroll.get_global_rect().has_point(proposal.get_global_rect().get_center())
	)
	await _capture("chooser-%d-actions" % width)
	await _activate(proposal, width == 720)
	_check(prefix + "opens analysis", _host._screen == "proposal")
	_check(prefix + "entry is read only", _host.session.snapshot() == before)
	await _activate(_host.proposal_view.controls.back, width == 354)
	_check(prefix + "returns to the chooser", _host._screen == "business")
	_check(prefix + "restores its launcher", root.gui_get_focus_owner() == proposal)
	_check(prefix + "return is read only", _host.session.snapshot() == before)
	window.scroll.scroll_vertical = 0
	await _layout()


func _activate(control: Control, keyboard: bool) -> void:
	if keyboard:
		control.grab_focus()
		await _layout()
		_key(KEY_ENTER)
	else:
		_mouse(control.get_global_rect().get_center())
	await _layout()


func _key(code: Key) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventKey.new()
		event.keycode = code
		event.pressed = pressed
		root.push_input(event, true)


func _mouse(position: Vector2) -> void:
	for pressed: bool in [true, false]:
		var event := InputEventMouseButton.new()
		event.button_index = MOUSE_BUTTON_LEFT
		event.pressed = pressed
		event.position = position
		event.global_position = position
		root.push_input(event, true)


func _layout() -> void:
	for frame: int in 4:
		await process_frame


func _check(label: String, value: bool) -> void:
	_checks += 1
	if not value:
		_failures += 1
		print("FAIL DEV033/", label)


func _capture(name: String) -> void:
	if not _output.is_empty() and DisplayServer.get_name() != "headless":
		await RenderingServer.frame_post_draw
		var image := root.get_texture().get_image()
		_check("capture " + name, image.save_png(_output.path_join(name + ".png")) == OK)
