extends VBoxContainer
## W04B 실제 소비자. 채택본과 읽기 선택은 이 Session의 View 수명에만 속한다.

signal command_requested(command: Dictionary)
signal construction_requested(project_id: String)
signal exit_requested
signal refresh_requested
signal focus_region_requested(region: Control)

const Contract = preload("res://scripts/ui/s01_observation_contract.gd")
const Text = preload("res://scripts/ui/proposal_presentation.gd")
const Operations = preload("res://scripts/ui/operations_view.gd")
const Finance = preload("res://scripts/ui/finance_view.gd")
const MapView = preload("res://scripts/ui/stage1_map.gd")
const ReadingScroll = preload("res://scripts/ui/stage1_reading_scroll.gd")
const STAGES := ["analysis", "submission", "review"]
const STAGE_NAMES := ["교통수요 분석", "제안서 확인", "심사·계약"]
const GOVERNMENT_ACTION := "submit_government_review"

var controls: Dictionary = {}
var labels: Dictionary = {}
var station_buttons: Dictionary = {}
var map_view: MapView
var plan_list: ItemList
var name_input: LineEdit
var selected_slot: String = ""
var selected_station: String = ""
var previous_packet: Dictionary = {}
var shown: Dictionary = {}
var row: Dictionary = {}
var available: bool = false
var _binding: RefCounted
var _scope: String = ""
var _root: Dictionary = {}
var _map_valid: bool = false
var _sequence: int = 0
var _station_box: HFlowContainer
var _listed: Array = []
var _name_dirty: bool = false
var _applying_name: bool = false
var _pending_feedback_id: String = ""
var _stage := "analysis"
var _sections: Dictionary = {}
var _prediction_cards: Dictionary = {}
var _summary: VBoxContainer
var _review_summary: VBoxContainer
var _review_states: Array[Label] = []
var _review_amounts: Array[Label] = []
var _stage_offsets: Dictionary = {}
var _stage_focus: Dictionary = {}
var _actions: HFlowContainer
var _scroll: ReadingScroll


func bind_session(value: RefCounted) -> void:
	if _binding == null:
		_binding = value
		_scope = value.observation_scope()


func _ready() -> void:
	_summary = _card(self)
	_summary.add_theme_constant_override("separation", 4)
	var context := HFlowContainer.new()
	context.add_theme_constant_override("h_separation", 8)
	context.add_theme_constant_override("v_separation", 2)
	_summary.add_child(context)
	Operations.add_text(context, labels, "status", "")
	Operations.add_text(context, labels, "identity", "")
	for id: String in ["status", "identity"]:
		labels[id].theme_type_variation = &"CompactReadingText"
	labels.status.add_theme_stylebox_override("normal", get_theme_stylebox("panel", "ReportMetric"))
	labels.status.custom_minimum_size.x = 135
	labels.identity.custom_minimum_size.x = 150
	labels.status.size_flags_horizontal = Control.SIZE_SHRINK_BEGIN
	Operations.add_text(_summary, labels, "title", "")
	labels.title.theme_type_variation = &"ClosingHeading"
	labels.title.focus_mode = Control.FOCUS_ALL
	var steps := HBoxContainer.new()
	steps.add_theme_constant_override("separation", 4)
	add_child(steps)
	for index: int in STAGES.size():
		var stage: String = STAGES[index]
		_button(steps, stage, "%d %s" % [index + 1, STAGE_NAMES[index]], _show_stage.bind(stage))
		var tab: Button = controls[stage]
		tab.toggle_mode = true
		tab.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		tab.custom_minimum_size.y = 32
		tab.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		tab.add_theme_font_size_override("font_size", 12)
		var selected := StyleBoxFlat.new()
		selected.bg_color = Color("#eee8d9")
		selected.border_color = Color("#76664a")
		selected.border_width_bottom = 2
		selected.content_margin_left = 6
		selected.content_margin_right = 6
		var unselected := selected.duplicate() as StyleBoxFlat
		unselected.bg_color = Color("#fffcf6")
		unselected.border_color = Color("#deddd4")
		tab.add_theme_stylebox_override("normal", unselected)
		tab.add_theme_stylebox_override("pressed", selected)
		tab.add_theme_stylebox_override("hover_pressed", selected)
		_sections[stage] = _card(self)

	var analysis: VBoxContainer = _sections.analysis
	var submission: VBoxContainer = _sections.submission
	var review: VBoxContainer = _sections.review
	var slots := HFlowContainer.new()
	analysis.add_child(slots)
	for slot: String in ["P-A", "P-B"]:
		_button(slots, slot, "제안 슬롯 " + slot, _select_slot.bind(slot))
		controls[slot].toggle_mode = true
		controls[slot].custom_minimum_size.y = 32
	Operations.add_text(analysis, labels, "validation", "")
	labels.validation.theme_type_variation = &"CompactReadingText"
	_make_prediction_card("analysis", analysis)
	Operations.add_text(analysis, labels, "plan_section", "노선 초안 · 역 읽기와 편집")
	labels.plan_section.theme_type_variation = &"WindowTitle"
	Operations.add_text(analysis, labels, "names", "역 ID / 소속 동 표시 · 실제 역명 자료 미공급")
	map_view = MapView.new()
	map_view.station_requested.connect(_select_station)
	analysis.add_child(map_view)
	# 별도 지도는 좁은 사업 창의 가용 폭을 사용한다.
	map_view.custom_minimum_size.x = 0
	_station_box = HFlowContainer.new()
	analysis.add_child(_station_box)
	Operations.add_text(analysis, labels, "selection", "읽을 역을 선택하세요 (노선 변경 없음)")
	plan_list = ItemList.new()
	plan_list.name = "ProposalPlan"
	plan_list.custom_minimum_size = Vector2(0, 130)
	plan_list.item_selected.connect(_plan_selected)
	analysis.add_child(plan_list)
	var editor := HFlowContainer.new()
	analysis.add_child(editor)
	name_input = LineEdit.new()
	name_input.name = "ProposalName"
	name_input.placeholder_text = "제안 이름 · 적용 버튼으로 변경"
	name_input.text_changed.connect(func(_text: String) -> void: _name_dirty = true)
	name_input.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	editor.add_child(name_input)
	for entry: Array in [
		["add", "역 추가"], ["remove", "역 제거"], ["up", "위로"], ["down", "아래로"], ["name", "이름 적용"]
	]:
		_button(editor, entry[0], entry[1], _edit.bind(entry[0]))
	_button(editor, "predict", "예측 계산", _request.bind("predict_proposal"))
	_make_prediction_card("submission", submission)
	Operations.add_text(submission, labels, "submission_plan", "")
	_review_summary = VBoxContainer.new()
	_review_summary.add_theme_constant_override("separation", 6)
	review.add_child(_review_summary)
	var review_states := GridContainer.new()
	_review_summary.add_child(review_states)
	_review_states = _build_metrics(review_states, ["시청 판정", "정부 판정", "계약 효력"])
	var review_amounts := GridContainer.new()
	_review_summary.add_child(review_amounts)
	_review_amounts = _build_metrics(review_amounts, ["정부 허가액 · 게임 통화", "실제 지급 · 게임 통화"])
	for id: String in ["review", "requests", "decisions", "contract"]:
		Operations.add_text(review, labels, id, "")
	for action: String in Text.ACTIONS:
		if action != "submit_city_review":
			_button(review, action, Text.ACTIONS[action], _request.bind(action))
		var section := submission if action == "submit_city_review" else review
		Operations.add_text(section, labels, action, "")
	Operations.add_text(review, labels, "facts", "")
	Operations.add_text(_summary, labels, "feedback", "")
	labels.feedback.theme_type_variation = &"CompactReadingText"
	_actions = HFlowContainer.new()
	add_child(_actions)
	_button(_actions, "back", "사업 유형으로", func() -> void: exit_requested.emit())
	_button(_actions, "back_analysis", "교통수요 분석으로", _show_stage.bind("analysis"))
	_button(_actions, "refresh", "재조회", _refresh)
	_button(_actions, "next_submission", "제안서 확인", _show_stage.bind("submission"))
	_button(_actions, "next_review", "심사·계약 보기", _show_stage.bind("review"))
	_button(
		_actions,
		"submit_city_review",
		Text.ACTIONS.submit_city_review,
		_request.bind("submit_city_review")
	)
	_button(_actions, "construction", "같은 사업 공사·검증 (P05)", _construction)
	for key: String in ["next_submission", "submit_city_review", "construction"]:
		controls[key].theme_type_variation = &"PrimaryAction"
	visibility_changed.connect(_sync_actions)
	_sync_actions()
	for id: String in labels:
		labels[id].name = "Proposal_" + id


func _card(parent: Control) -> VBoxContainer:
	var surface := PanelContainer.new()
	surface.theme_type_variation = &"ClosingSummary"
	parent.add_child(surface)
	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 8)
	surface.add_child(body)
	return body


func _make_prediction_card(stage: String, parent: VBoxContainer) -> void:
	var body := _card(parent)
	var heading := Label.new()
	heading.text = "예상 수요·비용"
	heading.theme_type_variation = &"ClosingHeading"
	body.add_child(heading)
	var grid := GridContainer.new()
	body.add_child(grid)
	var values := _build_metrics(grid, ["예상 승차", "완료 통행", "하루 사업성"])
	var id := "prediction" if stage == "analysis" else "submission_prediction"
	Operations.add_text(body, labels, id, "")
	labels[id].theme_type_variation = &"CompactReadingText"
	_prediction_cards[stage] = {"panel": body.get_parent(), "metrics": grid, "values": values}


func _build_metrics(metrics: GridContainer, titles: Array[String]) -> Array[Label]:
	metrics.columns = titles.size()
	metrics.add_theme_constant_override("h_separation", 6)
	var values: Array[Label] = []
	for title: String in titles:
		var metric := _card(metrics)
		var surface: PanelContainer = metric.get_parent()
		surface.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var fill := StyleBoxFlat.new()
		fill.bg_color = Color("#e7edf4")
		fill.content_margin_left = 6
		fill.content_margin_right = 6
		fill.content_margin_top = 4
		fill.content_margin_bottom = 4
		surface.add_theme_stylebox_override("panel", fill)
		metric.add_theme_constant_override("separation", 2)
		var caption := Label.new()
		caption.text = title
		caption.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		caption.theme_type_variation = &"CompactReadingText"
		metric.add_child(caption)
		var value := Label.new()
		value.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		value.theme_type_variation = &"ValueText"
		value.add_theme_font_size_override("font_size", 14)
		metric.add_child(value)
		values.append(value)
	return values


func _present_review_summary() -> void:
	_review_summary.visible = not row.is_empty()
	if row.is_empty():
		return
	var contract: Dictionary = row.business_contract
	var city: Dictionary = {}
	var authority: Dictionary = {}
	for decision: Dictionary in row.decisions:
		if decision.kind == "CITY":
			city = decision
		elif contract.is_empty() or decision.decision_id == contract.get("decision_id"):
			authority = decision

	var review_kind: String = row.review.get("kind", "")
	_review_states[0].text = _summary_decision(city, review_kind == "CITY")
	_review_states[1].text = _summary_decision(
		authority, review_kind in ["GOVERNMENT", "PERSUASION"]
	)
	_review_states[2].text = (
		"미효력" if contract.is_empty() else "유효" + _summary_minute(contract.get("effective_at"))
	)
	var permit_text := "허가 전"
	if authority.get("outcome") == "APPROVED":
		permit_text = (
			Finance.amount_text(authority.authorized_government)
			+ _summary_minute(authority.completed_at)
		)
	elif not contract.is_empty():
		permit_text = "허가 자료 미확인"
	_review_amounts[0].text = permit_text
	var payment: Dictionary = contract.get("government_payment", {})
	var amount: Variant = payment.get("amount")
	_review_amounts[1].text = "지급 전" if contract.is_empty() else "지급 자료 미확인"
	if payment.get("available", false) == true and amount is int:
		_review_amounts[1].text = (
			Finance.amount_text(amount) + _summary_minute(payment.get("effective_at"))
		)


func _summary_decision(decision: Dictionary, in_progress: bool) -> String:
	if in_progress:
		return "심사 중"
	if decision.is_empty():
		return "판정 전"
	var outcome: String = Text.OUTCOMES.get(decision.outcome, "미확인")
	if decision.kind == "PERSUASION":
		outcome = "설득 " + outcome
	return outcome + _summary_minute(decision.completed_at)


func _summary_minute(minute: Variant) -> String:
	return " T%d" % minute if minute is int and minute >= 0 else ""


func _present_predictions(prediction: Dictionary) -> void:
	var current: Dictionary = (
		prediction.get("current", {}) if prediction.get("available", false) else {}
	)
	var totals: Dictionary = current.get("value", {}).get("totals", {})
	var known := Operations.numbers(
		totals, ["boarded", "completed", "predicted_fare", "operating_cost"]
	)
	var details := "" if prediction.is_empty() else Text.prediction(prediction)
	for stage: String in _prediction_cards:
		var card: Dictionary = _prediction_cards[stage]
		card.panel.visible = not details.is_empty()
		card.metrics.visible = known
		if known:
			card.values[0].text = Finance.amount_text(totals.boarded) + "회"
			card.values[1].text = Finance.amount_text(totals.completed) + "건"
			var balance: int = totals.predicted_fare - totals.operating_cost
			card.values[2].text = ("+" if balance > 0 else "") + Finance.amount_text(balance)
	labels.prediction.text = details
	labels.submission_prediction.text = details


func _present_heading() -> void:
	labels.title.text = ["교통수요 분석", "제출할 제안서 확인", "심사·사업계약"][STAGES.find(_stage)]
	labels.identity.text = ""
	if row.is_empty():
		labels.status.text = "슬롯 선택" if available else "제안 자료 미공급"
		return
	labels.identity.text = "제안 슬롯 " + selected_slot
	if not row.name.is_empty():
		labels.identity.text += " · " + row.name
	if not row.business_contract.is_empty():
		labels.status.text = "사업계약 효력"
		if _stage == "review":
			labels.title.text = "사업 계약과 정부 지급을 확인하세요"
	elif not row.review.is_empty():
		labels.status.text = Text.KINDS.get(row.review.kind, "심사") + " 진행 중 · 편집 잠금"
		if _stage == "review":
			labels.title.text = "심사 진행 상태를 확인하세요"
	elif _stage == "review" and not row.decisions.is_empty():
		var last: Dictionary = row.decisions.back()
		labels.status.text = (
			"%s %s"
			% [Text.KINDS.get(last.kind, "심사"), Text.OUTCOMES.get(last.outcome, last.outcome)]
		)
	else:
		var forecast: Dictionary = row.draft.prediction
		labels.status.text = ("예측 확인" if forecast.get("available", false) else "노선·예측 확인 필요")


func mount_actions(footer: HBoxContainer, scroll: ReadingScroll) -> void:
	_scroll = scroll
	_actions.reparent(footer, false)
	_actions.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	_sync_actions()


func _sync_actions() -> void:
	_actions.visible = is_visible_in_tree()
	var feedback_parent: VBoxContainer = _sections.review if _stage == "review" else _summary
	if labels.feedback.get_parent() != feedback_parent:
		labels.feedback.reparent(feedback_parent, false)
		if _stage == "review":
			feedback_parent.move_child(labels.feedback, _review_summary.get_index() + 1)
	for stage: String in STAGES:
		_sections[stage].get_parent().visible = stage == _stage
		controls[stage].set_pressed_no_signal(stage == _stage)
	controls.back.visible = _stage == "analysis"
	controls.back_analysis.visible = _stage != "analysis"
	controls.next_submission.visible = _stage == "analysis"
	controls.next_review.visible = _stage == "submission"
	controls.submit_city_review.visible = _stage == "submission"
	controls.construction.visible = _stage == "review"


func _show_stage(stage: String) -> void:
	if stage == _stage or (stage != "analysis" and row.is_empty()):
		controls[stage].set_pressed_no_signal(stage == _stage)
		return
	if _scroll != null:
		_stage_offsets[_stage] = _scroll.scroll_vertical
	_stage_focus[_stage] = get_viewport().gui_get_focus_owner()
	_stage = stage
	_render()
	var target: Control = _stage_focus.get(stage, controls[stage])
	if (
		not is_instance_valid(target)
		or not target.is_visible_in_tree()
		or target.get("disabled") == true
	):
		target = controls[stage]
	target.grab_focus()
	if _scroll == null:
		return
	_scroll.mark_reading_move()
	var generation: int = _scroll.reading_generation
	await get_tree().process_frame
	if _stage == stage and is_visible_in_tree() and _scroll.reading_generation == generation:
		_scroll.scroll_vertical = _stage_offsets.get(stage, 0)


func _button(parent: Node, id: String, text: String, callback: Callable) -> void:
	Operations.add_action(parent, controls, id, text, callback)
	controls[id].name = "Proposal_" + id
	controls[id].focus_entered.connect(func() -> void: focus_region_requested.emit(controls[id]))


func present(state: Variant) -> bool:
	var check := Contract.inspect(state, _scope, int(previous_packet.get("view_revision", -1)))
	if (
		check.discard_observation
		or (check.global_current_valid and Operations.is_older(state, _root))
	):
		return false
	var guard := Contract.proposal_region(state, _scope, previous_packet)
	available = _binding != null and guard.available and _consumer_fields_valid(state.proposal_ui)
	_root = state.duplicate(true) if check.global_current_valid else {}
	_map_valid = available and check.regions.map
	shown = {}
	row = {}
	if available:
		previous_packet = state.proposal_ui.duplicate(true)
		shown = previous_packet.duplicate(true)
		row = _selected_row()
		if row.is_empty():
			selected_slot = ""
			selected_station = ""
	else:
		print("DEV027_PROPOSAL_REJECT ", guard.reason)
		name_input.text = ""
		_name_dirty = false
	_render()
	return available


func _consumer_fields_valid(packet: Dictionary) -> bool:
	for item: Dictionary in packet.snapshot.proposals:
		if (
			not item.get("name") is String
			or not Contract.strings(item.get("persuasion_used_for"))
			or not Contract.strings(item.get("business_alias_slots"))
		):
			return false
	for record: Variant in packet.snapshot.commands:
		if not record is Dictionary or not record.get("command") is Dictionary:
			return false
		if not record.get("command_id") is String or not record.get("pending") is bool:
			return false
		if not record.get("accepted") is bool or not record.get("reason") is String:
			return false
		if record.command.get("slot_id") not in ["P-A", "P-B"]:
			return false
	return true


func _selected_row() -> Dictionary:
	for item: Dictionary in shown.get("snapshot", {}).get("proposals", []):
		if item.identity.slot_id == selected_slot:
			return item.duplicate(true)
	return {}


func _select_slot(slot: String) -> void:
	if not available or not is_visible_in_tree() or slot not in ["P-A", "P-B"]:
		return
	if slot != selected_slot:
		_pending_feedback_id = ""
		_stage_offsets.clear()
		_stage_focus.clear()
	selected_slot = slot
	selected_station = ""
	row = _selected_row()
	name_input.text = row.get("name", "")
	_name_dirty = false
	labels.feedback.text = "슬롯 선택 · 명령 효과 없음"
	_render()


func _select_station(id: String) -> void:
	if not _map_valid or row.is_empty() or not station_buttons.has(id):
		return
	selected_station = id
	_render()


func _plan_selected(index: int) -> void:
	if index >= 0 and index < _listed.size():
		_select_station(_listed[index])


func _render() -> void:
	_present_heading()
	_present_review_summary()
	labels.facts.text = "" if available else "추가 사실 자료 확인 불가"
	controls[GOVERNMENT_ACTION].text = Text.ACTIONS[GOVERNMENT_ACTION]
	for id: String in ["validation", "prediction", "review", "requests", "decisions", "contract"]:
		labels[id].text = ""
	for slot: String in ["P-A", "P-B"]:
		controls[slot].disabled = not available
		controls[slot].set_pressed_no_signal(slot == selected_slot)
	labels.submission_plan.text = ""
	if row.is_empty():
		for id: String in ["add", "remove", "up", "down", "name", "predict", "construction"]:
			controls[id].disabled = true
		name_input.editable = false
		for action: String in Text.ACTIONS:
			controls[action].disabled = true
			labels[action].text = "상태를 확인할 수 없습니다" if not available else "슬롯 선택 필요"
	controls.submission.disabled = row.is_empty()
	controls.review.disabled = row.is_empty()
	controls.next_submission.disabled = row.is_empty()
	controls.next_review.disabled = row.is_empty()
	_sync_actions()
	if not row.is_empty():
		labels.validation.text = (
			"노선 조건 충족"
			if row.draft.plan.validation.valid
			else Text.reasons(row.draft.plan.validation.reason_codes)
		)
		var route: Array = row.draft.plan.station_ids
		labels.submission_plan.text = (
			"제안 노선 · %d역\n%s" % [route.size(), " → ".join(route)]
			if not route.is_empty()
			else "제안 노선 없음"
		)
		labels.review.text = Text.review_text(row)
		labels.requests.text = Text.request_text(shown.snapshot.commands, selected_slot)
		labels.decisions.text = Text.decisions_text(row)
		labels.contract.text = Text.contract_text(row)
		labels.facts.text = Text.fact_text(shown.snapshot.fact_supply, row.business_alias_slots)
	_present_predictions(row.draft.prediction if not row.is_empty() else {})
	_render_map()
	if not row.is_empty():
		_render_actions()
	_refresh_pending_feedback()
	for label: Label in labels.values():
		label.visible = not label.text.is_empty()


func _render_actions() -> void:
	var stops: Array = row.draft.plan.station_ids
	var edit: bool = row.edit_state.allowed
	var index: int = stops.find(selected_station)
	name_input.editable = edit
	if not _name_dirty and not name_input.has_focus():
		name_input.text = row.name
	controls.name.disabled = not edit
	controls.add.disabled = not edit or not _map_valid or selected_station.is_empty() or index >= 0
	controls.remove.disabled = not edit or not _map_valid or index < 0
	controls.up.disabled = not edit or not _map_valid or index <= 0
	controls.down.disabled = not edit or not _map_valid or index < 0 or index >= stops.size() - 1
	controls.predict.disabled = not row.predict_state.allowed
	controls.predict.tooltip_text = Text.reasons(row.predict_state.reason_codes)
	if row.government_retry_state.applicable:
		controls[GOVERNMENT_ACTION].text = Text.GOVERNMENT_RETRY_LABEL
	for action: String in Text.ACTIONS:
		var allowed := _action_state(action)
		controls[action].disabled = not allowed.allowed
		labels[action].text = "현재 요청 가능" if allowed.allowed else Text.reasons(allowed.reason_codes)
	controls.construction.disabled = row.business_contract.is_empty()


func _render_map() -> void:
	var stops: Array = row.get("draft", {}).get("plan", {}).get("station_ids", [])
	if stops != _listed:
		_listed = stops.duplicate()
		plan_list.clear()
		for id: String in stops:
			plan_list.add_item(id)
	var ids: Array = (
		_root.stations.map(func(value: Dictionary) -> String: return value.id)
		if _map_valid and not row.is_empty()
		else []
	)
	if selected_station not in ids:
		selected_station = ""
	for id: String in station_buttons.keys():
		if id not in ids:
			var button: Button = station_buttons[id]
			_station_box.remove_child(button)
			button.queue_free()
			station_buttons.erase(id)
	labels.selection.text = "읽을 역을 선택하세요 (노선 변경 없음)"
	for id: String in ids:
		var station: Dictionary = _root.stations[ids.find(id)]
		if not station_buttons.has(id):
			var button := Button.new()
			button.name = "ProposalStation_" + id
			button.toggle_mode = true
			button.pressed.connect(_select_station.bind(id))
			_station_box.add_child(button)
			station_buttons[id] = button
		station_buttons[id].text = "%s / %s" % [id, station.neighborhood_id]
		station_buttons[id].button_pressed = id == selected_station
		if id == selected_station:
			labels.selection.text = "정보 선택 %s / %s · 노선 변경 없음" % [id, station.neighborhood_id]
	if not ids.is_empty():
		var render := _root.duplicate(true)
		render.plan = row.draft.plan.duplicate(true)
		render.plan.allowed_actions = {"edit": row.edit_state.allowed}
		map_view.present(render, selected_station)
	else:
		map_view.clear_observation()
	if selected_station in stops:
		var index: int = stops.find(selected_station)
		# Keep the keyboard's pending ensure-visible request for an unchanged selection.
		if not plan_list.is_selected(index):
			plan_list.select(index)
	else:
		plan_list.deselect_all()


func _edit(operation: String) -> void:
	if not _can_request("edit_proposal") or controls[operation].disabled:
		return
	var stops: Array = row.draft.plan.station_ids.duplicate()
	var index: int = stops.find(selected_station)
	match operation:
		"add":
			stops.append(selected_station)
		"remove":
			stops.remove_at(index)
		"up", "down":
			stops.remove_at(index)
			stops.insert(index + (-1 if operation == "up" else 1), selected_station)
	_applying_name = operation == "name"
	_emit_command(
		"edit_proposal",
		{"station_ids": stops, "name": name_input.text if _applying_name else row.name}
	)


func _can_request(action: String) -> bool:
	if not available or row.is_empty() or not is_visible_in_tree():
		return false
	if action == "edit_proposal":
		return row.edit_state.allowed
	if action == "predict_proposal":
		return row.predict_state.allowed
	return _action_state(action).get("allowed", false)


func _action_state(action: String) -> Dictionary:
	var retry: Dictionary = row.government_retry_state
	if action != GOVERNMENT_ACTION or not retry.applicable:
		return row.action_states.get(action, {})
	if not retry.fact_id.is_empty():
		# 관련 슬롯이 달라도 같은 사실의 미처리 요청은 한 번만 받는다.
		for record: Dictionary in shown.snapshot.commands:
			if (
				record.pending
				and record.command.get("action") == GOVERNMENT_ACTION
				and record.command.get("fact_id") == retry.fact_id
			):
				return {"allowed": false, "reason_codes": ["RETRY_ADMISSION_PENDING"]}
	return retry


func _request(action: String) -> void:
	if not _can_request(action):
		return
	var payload := {}
	if action == GOVERNMENT_ACTION and row.government_retry_state.applicable:
		payload["fact_id"] = row.government_retry_state.fact_id
	_emit_command(action, payload)


func _emit_command(action: String, payload: Dictionary = {}) -> void:
	var command := payload.duplicate(true)
	command.merge(
		{
			"run_scope": _scope,
			"slot_id": selected_slot,
			"action": action,
			"binding": row.binding.duplicate(true)
		}
	)
	if action in [GOVERNMENT_ACTION, "submit_persuasion", "sign_proposal_contract"]:
		for index: int in range(row.decisions.size() - 1, -1, -1):
			var decision: Dictionary = row.decisions[index]
			var kind := "CITY" if action == GOVERNMENT_ACTION else "GOVERNMENT"
			if (
				decision.kind == kind
				or (action == "sign_proposal_contract" and decision.kind != "CITY")
			):
				command.decision_id = decision.decision_id
				break
	_sequence += 1
	command.command_id = "proposal-ui-%d-%d" % [get_instance_id(), _sequence]
	for record: Dictionary in shown.snapshot.commands:
		var prior: Dictionary = record.command.duplicate(true)
		prior.erase("command_id")
		var current := command.duplicate(true)
		current.erase("command_id")
		if record.pending and prior == current:
			command.command_id = record.command_id
			break
	command_requested.emit(command)


func show_result(result: Dictionary) -> void:
	if _applying_name and result.get("accepted", false):
		_name_dirty = false
		name_input.text = row.get("name", "")
	_applying_name = false
	if result.get("pending", false):
		_pending_feedback_id = result.get("command_id", "")
	labels.feedback.text = _request_feedback_text(result)
	labels.feedback.show()


func _refresh_pending_feedback() -> void:
	if _pending_feedback_id.is_empty():
		return
	if row.is_empty():
		labels.feedback.text = ""
		return
	for record: Dictionary in shown.snapshot.commands:
		if record.command_id != _pending_feedback_id or record.command.slot_id != selected_slot:
			continue
		labels.feedback.text = _request_feedback_text(record)
		if not record.pending:
			_pending_feedback_id = ""
		return
	_pending_feedback_id = ""
	labels.feedback.text = ""


func _request_feedback_text(result: Dictionary) -> String:
	if result.get("pending", false):
		return "당시 요청: 접수 대기 (성공 보장 아님)"
	var prefix := "당시 요청: "
	if result.get("accepted", false):
		if result.get("admitted_at") is int:
			return prefix + "실제 접수 " + Text.time_text(result.admitted_at)
		return prefix + "처리됨"
	if result.get("effective_at") is int:
		prefix += "접수 실패 · "
	return prefix + Text.reason(result.get("reason", ""))


func _construction() -> void:
	if (
		available
		and is_visible_in_tree()
		and not row.is_empty()
		and not row.business_contract.is_empty()
	):
		construction_requested.emit(row.business_contract.project_id)


func _refresh() -> void:
	if is_visible_in_tree():
		refresh_requested.emit()


func reading_context() -> Dictionary:
	return {"slot": selected_slot, "station": selected_station, "stage": _stage}


func restore_context(context: Dictionary) -> void:
	_stage = context.get("stage", "analysis")
	if _stage not in STAGES:
		_stage = "analysis"
	selected_slot = context.get("slot", "")
	selected_station = context.get("station", "")
	row = _selected_row() if available else {}
	if row.is_empty() and available:
		selected_slot = ""
	_render()
