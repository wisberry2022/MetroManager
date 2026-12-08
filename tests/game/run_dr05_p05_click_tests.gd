extends "res://tests/game/run_construction_ui_tests.gd"
## TEST_ONLY. Delivers normal completed observations between native Control input events.


func _run() -> void:
	await _test_click_refresh()
	print("DEV034_CLICK_REFRESH_RESULT checks=", _checks, " failures=", _failures)
	quit(0 if _failures == 0 else 1)


func _test_click_refresh() -> void:
	root.size = Vector2i(1280, 720)
	for speed: int in [1, 4]:
		for scenario: String in ["handoff", "open", "keyboard", "blocked"]:
			await _click_refresh_case(speed, scenario)


func _click_refresh_case(speed: int, scenario: String) -> void:
	var fixture := "CONTRACT" if scenario == "handoff" else "FOCUS_OPEN_READY"
	if scenario == "blocked":
		fixture = "FOCUS_POST_REPAIR"
	var session := FX.create(fixture)
	var host = Stage.instantiate()
	host.session = session
	root.add_child(host)
	host.set_process(false)
	host.controls.open_business.pressed.emit()
	host.controls.open_tenders.pressed.emit()
	host.tender_view._list.buttons.B01.pressed.emit()
	host.tender_view.controls.handoff.pressed.emit()
	if scenario != "handoff":
		host.tender_view.controls.construction.pressed.emit()
	var clock: GameClock = session.pipeline.clock
	clock.set_speed(speed)
	clock.paused = false
	host.present(host._session_observation())
	var button: Button = (
		host.tender_view.controls.construction
		if scenario == "handoff"
		else host.construction_view.controls.open
	)
	await _layout_frames()
	button.grab_focus()
	await _layout_frames()
	var id := "click_refresh/%sx/%s/" % [speed, scenario]
	var calls: Array[String] = []
	host.tender_view.construction_requested.connect(
		func(project: String) -> void: calls.append(project)
	)
	host.construction_view.command_requested.connect(
		func(command: String, action: String, _binding: Dictionary) -> void:
			if action == "open":
				calls.append(command)
	)
	_expect(id + "enabled_before", not button.disabled, scenario != "blocked")
	_expect(id + "visible_target", _inside_business(host, button), true)
	var position := button.get_global_rect().get_center()
	var before := clock.minute
	_click_event(position, scenario == "keyboard", true)
	FX.BidFX.advance_to(session, before + 1)
	host.present(host._session_observation())
	await _layout_frames()
	_expect(id + "minute_advanced", clock.minute, before + 1)
	_expect(id + "enabled_after_refresh", not button.disabled, scenario != "blocked")
	_click_event(position, scenario == "keyboard", false)
	await _layout_frames()
	_expect(id + "exactly_once", calls.size(), 0 if scenario == "blocked" else 1)
	if scenario == "handoff":
		_expect(
			id + "transition",
			[host._screen, host.construction_view.selected_id],
			["construction", "P-A"]
		)
	elif scenario == "blocked":
		_expect(id + "still_closed", FX.row(session).status, "COMPLETED")
	elif calls.size() == 1:
		var effective_at := before + 2
		FX.BidFX.advance_to(session, effective_at)
		host.present(host._session_observation())
		var result: Dictionary = session.pipeline.construction_result(calls[0])
		_expect(id + "accepted", result.get("accepted", false), true)
		_expect(
			id + "effective",
			[result.get("effective_at"), FX.row(session).opened_at],
			[effective_at, effective_at]
		)
		_click_event(position, scenario == "keyboard", false)
		_expect(id + "repeated_release_no_command", calls.size(), 1)
	print(
		"DEV034_CLICK_REFRESH ",
		JSON.stringify(
			{
				"case": id,
				"before": before,
				"refresh": before + 1,
				"calls": calls,
				"screen": host._screen,
				"opened_at": FX.row(session).get("opened_at")
			}
		)
	)
	host.free()
	await _layout_frames()


func _click_event(position: Vector2, keyboard: bool, down: bool) -> void:
	if keyboard:
		var key := InputEventKey.new()
		key.keycode = KEY_ENTER
		key.pressed = down
		root.push_input(key, true)
	else:
		var mouse := InputEventMouseButton.new()
		mouse.button_index = MOUSE_BUTTON_LEFT
		mouse.position = position
		mouse.global_position = position
		mouse.pressed = down
		root.push_input(mouse, true)
