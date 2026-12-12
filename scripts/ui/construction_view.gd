extends VBoxContainer
## W05 권위 상태의 표시와 요청만 담당한다. 경제/시간/허용 조건은 모델이 판정한다.

signal command_requested(id: String, action: String, confirmed: Dictionary)
signal refresh_requested
signal exit_requested
signal operations_requested
signal focus_region_requested(region: Control)

const Operations = preload("res://scripts/ui/operations_view.gd")

const PHASES := ["업체 선택", "공사", "시범운행", "안전 검증", "개통"]
const ACTIONS := {
	"contract": "공사 계약 요청",
	"start": "착공 요청",
	"resume": "공정 재개 요청",
	"trial": "시범운행 요청",
	"safety": "안전검증 / 재시험 요청",
	"repair": "수리비 지급·수리 요청",
	"open": "개통 요청"
}
const STATES := {
	"CONTRACTED": "공사 계약 유효 · 착공 전",
	"BUILDING": "공사 진행 중",
	"SUSPENDED": "미지급 기성으로 공정 중단",
	"COMPLETED": "공사 완공 · 검증/개통과 별도",
	"OPEN": "개통 유효 · 같은 사업의 운영 관측을 확인할 수 있습니다",
	"NOT_STARTED": "미시작",
	"RUNNING": "진행 중",
	"PASSED": "통과",
	"FAILED": "실패",
	"trial": "시범운행",
	"safety": "안전검증 / 재시험",
	"repair": "수리"
}
const REASONS := {
	"PREREQUISITE_NOT_MET": "선행 상태 미충족",
	"CONSTRUCTION_PAYMENT_DUE": "공사 미지급 기성 · 자금 확보 후 재개 필요",
	"REPAIR_FUNDS_INSUFFICIENT": "수리비 20,000 전액 부족 · 부분 지급/착수 없음",
	"BUSINESS_PAYMENT_NOT_EFFECTIVE": "사업 계약·정부 지급 효력 확인 필요",
	"CONSTRUCTION_CONTRACT_EXISTS": "이미 체결된 공사 계약",
	"STATE_CHANGED": "확인한 대상 조건 변경 · 재조회 필요",
	"BUSINESS_CONTRACT_MISMATCH": "사업 계약 식별자 불일치",
	"UNKNOWN_CONSTRUCTION_PROJECT": "공사 사업 자료 없음",
	"MODE_RESERVATION_POLICY_REQUIRED": "해당 모드의 별도 약정 정책 필요",
	"CLOSED_EFFECTIVE_TIME": "이미 완료된 게임분 · 소급 실행 불가",
	"INVALID_COMMAND": "명령 형식 확인 필요",
	"INVALID_MODE": "공사 모드 확인 필요",
	"INVALID_ACTION": "지원하지 않는 명령",
	"FIXED_TERMS": "고정 조건 변경 불가",
	"CONSTRUCTION_NOT_ENABLED": "공사 공급 미활성"
}

const Wrap = preload("res://scripts/ui/word_wrap_label.gd")

var controls: Dictionary = {}
var labels: Dictionary = {}
var shown: Dictionary = {}
var selected_id: String = ""
var _mode := "STANDARD"
var _vendor_buttons: Dictionary = {}
var _vendor_details: Dictionary = {}
var _costs: GridContainer
var _vendor_group := ButtonGroup.new()
var _footer_rows: Dictionary = {}
var _action_rows: VBoxContainer
var _footer: HFlowContainer
var _primary: VBoxContainer
var _phases: GridContainer
var _phase_labels: Array[Label] = []
var _phase_styles: Array[StyleBoxFlat] = []
var _progress: ProgressBar
var _primary_id := ""
var _vendors: GridContainer
var _history: Dictionary = {}
var _view_revision: int = -1
var _snapshot_revision: int = -1
var _sequence: int = 0
var _ready_data: bool = false
var _last_observation: String = ""
var _focus_regions: Dictionary = {}
var _focus_signature: String = ""


func _ready() -> void:
	var summary := _section()
	_label("identity", summary)
	labels.identity.theme_type_variation = &"CompactReadingText"
	_label("title", summary)
	labels.title.theme_type_variation = &"ClosingHeading"
	_label("status", summary)
	labels.status.theme_type_variation = &"CompactReadingText"
	_phases = GridContainer.new()
	_phases.columns = PHASES.size()
	_phases.add_theme_constant_override("h_separation", 4)
	_phases.add_theme_constant_override("v_separation", 4)
	add_child(_phases)
	for title: String in PHASES:
		var chip := PanelContainer.new()
		chip.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		var border := StyleBoxFlat.new()
		border.content_margin_left = 6
		border.content_margin_right = 6
		border.content_margin_top = 4
		border.content_margin_bottom = 4
		border.border_width_bottom = 2
		chip.add_theme_stylebox_override("panel", border)
		_phases.add_child(chip)
		var phase := Label.new()
		phase.text = title
		phase.theme_type_variation = &"CompactReadingText"
		phase.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		chip.add_child(phase)
		_phase_labels.append(phase)
		_phase_styles.append(border)
	_vendors = GridContainer.new()
	_vendors.add_theme_constant_override("h_separation", 8)
	_vendors.add_theme_constant_override("v_separation", 8)
	add_child(_vendors)
	for mode: String in ["STANDARD", "FAST"]:
		_button(_vendors, mode, "", _select_vendor.bind(mode))
		var button: Button = controls[mode]
		button.toggle_mode = true
		button.button_group = _vendor_group
		button.alignment = HORIZONTAL_ALIGNMENT_LEFT
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		button.custom_minimum_size.y = 66
		_vendor_buttons[mode] = button
		_build_vendor_card(button, mode)
	var detail := _section()
	_label("mode", detail)
	_progress = ProgressBar.new()
	_progress.name = "ConstructionProgress"
	_progress.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_progress.custom_minimum_size.y = 24
	_progress.add_theme_color_override("font_color", Color("#192940"))
	var empty := StyleBoxFlat.new()
	empty.bg_color = Color("#edf1f6")
	_progress.add_theme_stylebox_override("background", empty)
	var filled := StyleBoxFlat.new()
	filled.bg_color = Color("#92acc9")
	_progress.add_theme_stylebox_override("fill", filled)
	detail.add_child(_progress)
	_label("progress", detail)
	labels.progress.theme_type_variation = &"CompactReadingText"
	_build_costs(detail)
	for id: String in ["procedure", "contract", "funds", "source"]:
		_label(id, detail)
	labels.source.theme_type_variation = &"CompactReadingText"
	_action_rows = VBoxContainer.new()
	add_child(_action_rows)
	for action: String in ACTIONS:
		var row := VBoxContainer.new()
		row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_action_rows.add_child(row)
		_footer_rows[action] = row
		_button(row, action, ACTIONS[action], _request.bind(action))
		_label(action + "_reason", row)
		labels[action + "_reason"].theme_type_variation = &"CompactReadingText"
	_label("history")
	_footer = HFlowContainer.new()
	_footer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_child(_footer)
	_button(_footer, "back", "사업 인계로 복귀", func() -> void: exit_requested.emit())
	_button(_footer, "refresh", "재조회", func() -> void: refresh_requested.emit())
	_button(_footer, "operations", "같은 사업 운영 현황", _request_operations)
	controls.operations.theme_type_variation = &"PrimaryAction"
	controls.operations.disabled = true
	controls.operations.hide()
	_primary = VBoxContainer.new()
	_primary.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	add_child(_primary)
	visibility_changed.connect(_sync_footer)
	_render()


func _build_vendor_card(button: Button, mode: String) -> void:
	var card := VBoxContainer.new()
	card.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_theme_constant_override("separation", 4)
	button.add_child(card)
	card.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	card.offset_left = 10
	card.offset_right = -10
	card.offset_top = 8
	card.offset_bottom = -8
	var title := "표준 공사 업체" if mode == "STANDARD" else "빠른 공사 업체"
	var note := "표준 공기와 공사비를 적용합니다." if mode == "STANDARD" else "공기가 짧으며 결함 발생 시 수리와 재시험이 필요합니다."
	var heading := Label.new()
	heading.mouse_filter = Control.MOUSE_FILTER_IGNORE
	heading.text = title
	heading.theme_type_variation = &"ClosingHeading"
	card.add_child(heading)
	var terms := Wrap.new()
	terms.mouse_filter = Control.MOUSE_FILTER_IGNORE
	terms.theme_type_variation = &"ClosingText"
	card.add_child(terms)
	var explanation := Wrap.new()
	explanation.mouse_filter = Control.MOUSE_FILTER_IGNORE
	explanation.theme_type_variation = &"CompactReadingText"
	explanation.content = note
	card.add_child(explanation)
	_vendor_details[mode] = {"title": title, "terms": terms, "note": note}
	card.minimum_size_changed.connect(
		func() -> void: button.custom_minimum_size.y = maxf(66.0, card.get_minimum_size().y + 16)
	)


func _build_costs(parent: Control) -> void:
	var caption := Label.new()
	caption.text = "공사비 · 게임 통화"
	caption.theme_type_variation = &"CompactReadingText"
	labels.cost_caption = caption
	parent.add_child(caption)
	_costs = GridContainer.new()
	_costs.columns = 3
	parent.add_child(_costs)
	for entry: Array in [
		["accrued", "발생 기성"], ["paid", "실제 지급"], ["construction_payable", "공사 미지급"]
	]:
		var surface := PanelContainer.new()
		surface.theme_type_variation = &"ReportMetric"
		surface.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		_costs.add_child(surface)
		var metric := VBoxContainer.new()
		metric.add_theme_constant_override("separation", 1)
		surface.add_child(metric)
		var heading := Label.new()
		heading.text = entry[1]
		heading.theme_type_variation = &"CompactReadingText"
		heading.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		metric.add_child(heading)
		_label(entry[0], metric)
		labels[entry[0]].horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT


func _section() -> VBoxContainer:
	var surface := PanelContainer.new()
	surface.theme_type_variation = &"ClosingSummary"
	add_child(surface)
	var body := VBoxContainer.new()
	body.add_theme_constant_override("separation", 8)
	surface.add_child(body)
	return body


func mount_actions(footer: HBoxContainer) -> void:
	var stack := VBoxContainer.new()
	stack.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	footer.add_child(stack)
	_footer.reparent(stack, false)
	_primary.reparent(stack, false)
	_sync_footer()


func _sync_footer() -> void:
	var host: Control = _footer.get_parent()
	if host != self:
		host.visible = is_visible_in_tree()


func _select_vendor(mode: String) -> void:
	if _vendor_buttons[mode].disabled or not _vendors.is_visible_in_tree():
		return
	_mode = mode
	_render()


func _label(id: String, parent: Node = null) -> void:
	var label := Label.new()
	label.name = "Construction_" + id
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	(self if parent == null else parent).add_child(label)
	labels[id] = label


func _button(parent: Node, id: String, text: String, callback: Callable) -> void:
	var button := Button.new()
	button.name = "Construction_" + id
	button.text = text
	button.pressed.connect(callback)
	parent.add_child(button)
	controls[id] = button
	_focus_regions[id] = parent if id in ACTIONS else button
	button.focus_entered.connect(_request_focus_visibility)


func set_compact(compact: bool) -> void:
	_vendors.columns = 1 if compact else 2
	_phases.columns = 3 if compact else PHASES.size()


func can_open_operations(state: Dictionary) -> bool:
	var project := _selected("projects")
	var operation := Operations.operation(state)
	if project.get("status") != "OPEN" or not operation.get("service_ready", false):
		return false
	var source: Dictionary = operation.source
	return (
		source.get("project_id") == selected_id
		and source.get("construction_contract_id") == project.construction_contract_id
	)


func refresh_operations(state: Dictionary) -> void:
	var ready := can_open_operations(state)
	controls.operations.disabled = not ready
	controls.operations.visible = _selected("projects").get("status") == "OPEN"
	controls.operations.tooltip_text = "" if ready else "같은 사업의 유효한 개통·운영 관측 필요"


func _request_operations() -> void:
	if not controls.operations.disabled:
		operations_requested.emit()


func select_project(id: String) -> void:
	if selected_id != id:
		_mode = "STANDARD"
		selected_id = id
	controls.operations.disabled = true
	_render()


## 이전 관측·늦은 실패는 현재 상태와 행동을 덮지 않는다.
func present(packet: Dictionary) -> bool:
	var envelope: Dictionary = packet.get("snapshot", {})
	var view_rev: int = packet.get("view_revision", -1)
	var snap_rev: int = envelope.get("snapshot_revision", -1)
	if view_rev < _view_revision or (snap_rev >= 0 and snap_rev < _snapshot_revision):
		return false
	if packet.get("status") == "READY" and not _valid_envelope(envelope):
		return false
	_view_revision = view_rev
	_snapshot_revision = maxi(_snapshot_revision, snap_rev)
	shown = packet.duplicate(true)
	_ready_data = packet.get("status") == "READY" and envelope.get("available", false)
	for record: Dictionary in packet.get("requests", []):
		accept_result(record)
	_render()
	return true


## 원명령 이력만 갱신한다. 최신 권위 snapshot/버튼은 건드리지 않는다.
func accept_result(record: Dictionary) -> bool:
	var command: Dictionary = record.get("command", {})
	var result: Dictionary = record.get("result", {})
	var id: String = command.get("command_id", "")
	if id.is_empty() or result.get("command_id") != id:
		return false
	if _history.has(id):
		var old: Dictionary = _history[id].result
		if not old.get("pending", false) and result.get("pending", false):
			return false
		if _result_rank(result) < _result_rank(old):
			return false
	_history[id] = record.duplicate(true)
	return true


func _result_rank(result: Dictionary) -> int:
	var value: Variant = result.get("result_revision")
	return value if value is int else -1


func _valid_envelope(value: Dictionary) -> bool:
	return (
		value.get("ui_contract_revision") == "DEV020-W05-UI-1"
		and value.get("rules_version") == "RFC-DEV-020-01-OWNER-20261108"
		and value.get("data_version") == "1.3"
		and value.get("observation_phase") == "T_COMPLETE"
		and value.get("snapshot_revision") is int
		and value.get("simulation_minute") is int
		and value.get("projects") is Array
		and value.get("contract_candidates") is Array
		and value.get("funds") is Dictionary
	)


func _selected(key: String) -> Dictionary:
	if _ready_data:
		for row: Dictionary in shown.snapshot.get(key, []):
			if row.project_id == selected_id:
				return row
	return {}


func _pending() -> bool:
	for record: Dictionary in _history.values():
		if record.command.project_id == selected_id and record.result.get("pending", false):
			return true
	return false


func _request(action: String) -> void:
	if controls[action].disabled or not _ready_data:
		return
	var row := _selected("projects")
	if action == "contract":
		row = _selected("contract_candidates")
	if row.is_empty():
		return
	_sequence += 1
	var confirmed := {
		"project_id": selected_id,
		"business_contract_id": row.business_contract.business_contract_id,
		"snapshot_revision": shown.snapshot.snapshot_revision,
		"target_revision": row.get("condition_revision", row.get("target_revision", -1)),
		"mode": _mode
	}
	command_requested.emit(
		"construction-ui-%d-%d" % [get_instance_id(), _sequence], action, confirmed
	)


func _render() -> void:
	if labels.is_empty():
		return
	for label: Label in labels.values():
		label.text = ""
	labels.title.text = "공사 상태를 확인하세요"
	labels.identity.text = "P05 · " + (selected_id if not selected_id.is_empty() else "공사·검증·개통")
	if not shown.get("fixture_label", "").is_empty():
		labels.identity.text += " · TEST_ONLY " + shown.fixture_label
	var project := _selected("projects")
	var candidate := _selected("contract_candidates")
	_vendors.visible = project.is_empty() and not candidate.is_empty()
	_progress.visible = not project.is_empty()
	_costs.visible = not project.is_empty()
	_phases.visible = not project.is_empty() or not candidate.is_empty()
	if not _ready_data:
		labels.status.text = (
			"공사 조회 실패: " + str(shown.get("reason", "자료 없음"))
			if shown.get("status") == "FAILED"
			else "공사 자료 없음 · 미활성/미수신을 정상 0으로 처리하지 않습니다."
		)
	else:
		_render_state(project, candidate)
	_render_actions(project, candidate)
	_set_primary(_progress_action(project, candidate))
	_render_history()
	for label: Label in labels.values():
		label.visible = not label.text.is_empty()
	_primary.visible = not _primary_id.is_empty()
	_refresh_focus_visibility()


## 행동과 사유 행을 호스트에 전달하며 명령/허용값/시각은 변경하지 않는다.
func focus_region() -> Control:
	if not is_inside_tree():
		return null
	var owner := get_viewport().gui_get_focus_owner()
	for id: String in controls:
		if controls[id] == owner:
			return _focus_regions[id]
	return null


func _request_focus_visibility() -> void:
	var region := focus_region()
	if region != null and region.is_visible_in_tree():
		focus_region_requested.emit(region)


func _refresh_focus_visibility() -> void:
	var region := focus_region()
	if region == null:
		_focus_signature = ""
		return
	var owner := get_viewport().gui_get_focus_owner()
	var reason := ""
	for id: String in controls:
		if controls[id] == owner and labels.has(id + "_reason"):
			reason = labels[id + "_reason"].text
	var signature := "%s/%s/%s" % [owner.get_instance_id(), owner.get("disabled"), reason]
	if signature != _focus_signature:
		_focus_signature = signature
		_request_focus_visibility()


func _render_state(project: Dictionary, candidate: Dictionary) -> void:
	var envelope: Dictionary = shown.snapshot
	labels.source.text = (
		"완료 관측 T=%d / revision %d / %s · 다음 처리 대상 T=%d (공사 계약은 야간 이연 가능)"
		% [
			envelope.simulation_minute,
			envelope.snapshot_revision,
			envelope.observation_phase,
			shown.next_effective_at
		]
	)
	if _vendors.visible:
		for mode: String in _vendor_buttons:
			var terms: Array = candidate.modes[mode]
			var details: Dictionary = _vendor_details[mode]
			var button: Button = _vendor_buttons[mode]
			details.terms.content = (
				"공사비 %s 게임 통화 · 공기 %s 게임분" % [_grouped(terms[0]), _grouped(terms[1])]
			)
			button.accessibility_name = (
				"%s · %s · %s" % [details.title, details.terms.content, details.note]
			)
			button.disabled = _pending()
			button.set_pressed_no_signal(mode == _mode)
	var phase := _phase(project)
	var step := _progress_action(project, candidate)
	labels.title.text = _headline(project, candidate, step)
	for index: int in _phase_labels.size():
		var active := index == phase
		_phase_labels[index].text = (
			"%s %s" % ["✓" if index < phase else str(index + 1), PHASES[index]]
		)
		_phase_styles[index].bg_color = Color("#e7edf4") if active else Color.TRANSPARENT
		_phase_styles[index].border_color = Color("#254d7e") if active else Color("#d6d2c8")
	if project.is_empty() and candidate.is_empty():
		labels.status.text = "이 사업의 공사 계약/유효 인계 자료 없음"
		return
	var row: Dictionary = candidate if project.is_empty() else project
	var business: Dictionary = row.business_contract
	var payment: Dictionary = business.get("government_payment", {})
	labels.contract.text = (
		"사업 계약 %s / %s · 효력분 %s\n정부 지급 %s / 금액 %s · 효력분 %s"
		% [
			business.business_contract_id,
			business.status,
			str(business.effective_at),
			str(payment.get("transaction_id", "자료 없음")),
			str(payment.get("amount", "자료 없음")),
			str(payment.get("effective_at", "자료 없음"))
		]
	)
	if project.is_empty():
		labels.status.text = "공사 계약 NOT_CREATED · 착공/진행 없음"
		var terms: Array = candidate.modes[_mode]
		var title := "표준 공사" if _mode == "STANDARD" else "빠른 공사"
		labels.mode.text = (
			"%s · 공사비 %s 게임 통화 · 공기 %s 게임분 (실제 착공 효력부터)"
			% [title, _grouped(terms[0]), _grouped(terms[1])]
		)
	else:
		_render_project(project)
	_render_funds(envelope.funds)
	_log_observation(project)


func _log_observation(project: Dictionary) -> void:
	var key := JSON.stringify(
		{
			"project_id": selected_id,
			"status": project.get("status"),
			"procedure": project.get("procedure"),
			"trial": project.get("trial_status"),
			"safety": project.get("safety_status"),
			"defects": project.get("defects"),
			"requests": shown.get("requests", [])
		}
	)
	if key != _last_observation:
		_last_observation = key
		print(
			"DEV021_OBSERVATION ",
			JSON.stringify(
				{
					"project_id": selected_id,
					"actual": shown.snapshot,
					"requests": shown.get("requests", []),
					"fixture_label": shown.get("fixture_label", "")
				}
			)
		)


func _render_project(project: Dictionary) -> void:
	labels.status.text = STATES.get(project.status, project.status)
	labels.contract.text += (
		"\n공사 계약 %s / %s · 효력분 %s\n실제 착공 %s / 완공 %s / 개통 %s"
		% [
			project.construction_contract_id,
			project.construction_contract_status,
			str(project.contract_effective_at),
			_time(project.started_at),
			_time(project.completed_at),
			_time(project.opened_at)
		]
	)
	labels.mode.text = (
		"%s · 공사비 %s 게임 통화 · 공기 %s 게임분 (실제 착공 효력부터)"
		% [
			"표준 공사" if project.mode == "STANDARD" else "빠른 공사",
			_grouped(project.total_cost),
			_grouped(project.duration_minutes)
		]
	)
	_progress.max_value = project.duration_minutes
	_progress.value = project.elapsed_minutes
	labels.progress.text = (
		"수행 공정 %s / %s 게임분"
		% [_grouped(project.elapsed_minutes), _grouped(project.duration_minutes)]
	)
	labels.cost_caption.text = "공사비 · 게임 통화 (운영비 B와 별도)"
	for field: String in ["accrued", "paid", "construction_payable"]:
		labels[field].text = _grouped(project[field])
	labels.procedure.text = (
		(
			"시범운행 %s · 안전 검증 %s · 결함 %d개\n"
			+ "현재 절차 %s · 시작 %s / 완료 예정 %s\n"
			+ "수리 지급 총액 %s 게임 통화 · 해당 사업 제한자금 우선, 부족분 가용자금"
		)
		% [
			STATES.get(project.trial_status, project.trial_status),
			STATES.get(project.safety_status, project.safety_status),
			project.defects,
			STATES.get(project.procedure, "없음"),
			_time(project.procedure_started_at),
			_time(project.procedure_completes_at),
			_grouped(project.repair_paid)
		]
	)
	if project.procedure.is_empty():
		labels.procedure.text = labels.procedure.text.replace("현재 절차 없음", "현재 절차 없음 (시각은 최근 절차 기록)")


func _render_funds(funds: Dictionary) -> void:
	labels.funds.text = (
		"현재 자금 C %d / R %d / F %d / K %d / A %d / 운영비 B %d\n해당 사업 R %d / K %d"
		% [
			funds.cash,
			funds.restricted,
			funds.free_cash,
			funds.reserved,
			funds.available_cash,
			funds.unpaid,
			funds.restricted_by_project.get(selected_id, 0),
			funds.reserved_by_project.get(selected_id, 0)
		]
	)


func _phase(project: Dictionary) -> int:
	match project.get("status", ""):
		"CONTRACTED", "BUILDING", "SUSPENDED":
			return 1
		"COMPLETED":
			if project.get("trial_status") != "PASSED":
				return 2
			if project.get("safety_status") != "PASSED":
				return 3
			return 4
		"OPEN":
			return 4
	return 0


func _headline(project: Dictionary, candidate: Dictionary, action: String) -> String:
	if _pending():
		return "요청 처리 결과를 확인하세요"
	if project.is_empty():
		return "공사 업체를 선택하세요" if not candidate.is_empty() else "공사 인계 자료를 확인하세요"
	if not project.procedure.is_empty():
		return "%s 진행 중" % STATES.get(project.procedure, project.procedure)
	var state_headlines := {
		"BUILDING": "공사가 진행 중입니다", "SUSPENDED": "미지급 기성으로 공정이 중단됐습니다", "OPEN": "같은 사업의 운영 현황을 확인하세요"
	}
	var action_headlines := {
		"start": "착공을 요청할 수 있습니다",
		"trial": "시범운행을 확인하세요",
		"safety": "안전 검증을 확인하세요",
		"repair": "결함 수리와 재시험을 준비하세요",
		"open": "개통을 요청할 수 있습니다"
	}
	return state_headlines.get(project.status, action_headlines.get(action, "공사 상태를 확인하세요"))


func _progress_action(project: Dictionary, candidate: Dictionary) -> String:
	match project.get("status", ""):
		"CONTRACTED":
			return "start"
		"SUSPENDED":
			return "resume"
		"COMPLETED":
			if project.trial_status != "PASSED":
				return "trial"
			if project.defects > 0:
				return "repair"
			return "open" if project.safety_status == "PASSED" else "safety"
	return "contract" if project.is_empty() and not candidate.is_empty() else ""


func _set_primary(action: String) -> void:
	if action == _primary_id:
		return
	var focused := get_viewport().gui_get_focus_owner()
	var restore: bool = not _primary_id.is_empty() and focused == controls[_primary_id]
	if not _primary_id.is_empty():
		var old_row: VBoxContainer = _footer_rows[_primary_id]
		controls[_primary_id].reparent(old_row, false)
		old_row.move_child(controls[_primary_id], 0)
		labels[_primary_id + "_reason"].reparent(old_row, false)
		old_row.show()
		_focus_regions[_primary_id] = old_row
		controls[_primary_id].theme_type_variation = &""
	_primary_id = action
	if not action.is_empty():
		_footer_rows[action].hide()
		controls[action].reparent(_footer, false)
		labels[action + "_reason"].reparent(_primary, false)
		_focus_regions[action] = controls[action]
		controls[action].theme_type_variation = &"PrimaryAction"
	if restore and focused != null and focused.is_visible_in_tree():
		focused.grab_focus()


func _render_actions(project: Dictionary, candidate: Dictionary) -> void:
	for action: String in ACTIONS:
		var row: Dictionary = candidate if action == "contract" else project
		var allowed: bool = row.get("allowed_actions", {}).get(action, false)
		controls[action].disabled = not allowed or _pending()
		var codes: Array = (
			row.get("reason_codes", [])
			if action == "contract"
			else row.get("action_reason_codes", {}).get(action, [])
		)
		labels[action + "_reason"].text = (
			"선행 요청 최종 결과 대기 · 성공 미확정"
			if _pending()
			else (
				"권위 자료 없음"
				if row.is_empty()
				else ("요청 가능 · 실제 효력에서 최종 판정" if allowed else _reasons(codes))
			)
		)
		if action == "contract" and allowed:
			labels[action + "_reason"].text = "계약 효력 06:00~24:00 · 야간 요청은 다음 06:00 효력"


func _render_history() -> void:
	var lines: Array[String] = []
	for record: Dictionary in _history.values():
		if record.command.project_id != selected_id:
			continue
		var result: Dictionary = record.result
		lines.append(
			(
				"%s · %s · 요청 T=%s / 효력%s %s · %s / %s / 판 %s"
				% [
					record.command.command_id,
					ACTIONS.get(record.command.action, record.command.action),
					str(record.command.requested_at),
					"예정" if result.get("pending", false) else "",
					_time(result.get("effective_at")),
					(
						"처리 대기 · 성공 미확정"
						if result.get("pending", false)
						else (
							"처리 수용"
							if result.get("accepted", false)
							else _reasons(result.get("reason_codes", []))
						)
					),
					str(result.get("decision_phase", "대기")),
					_time(result.get("result_revision"))
				]
			)
		)
	labels.history.text = "명령 이력\n" + "\n".join(lines) if not lines.is_empty() else "명령 이력 없음"


func _reasons(codes: Array) -> String:
	var lines: Array[String] = []
	for code: String in codes:
		lines.append(REASONS.get(code, "행동 제한 사유 확인 필요 (코드: %s)" % code))
	return " / ".join(lines) if not lines.is_empty() else "해당 단계의 권위 허용 없음"


func _time(value: Variant) -> String:
	return "자료 없음/미시작" if value == null else str(value)


func _grouped(value: int) -> String:
	var digits := str(value)
	var index := digits.length() - 3
	while index > 0:
		digits = digits.insert(index, ",")
		index -= 3
	return digits
