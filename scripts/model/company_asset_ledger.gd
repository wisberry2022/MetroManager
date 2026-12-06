extends RefCounted
## AR-01~05 평가. 현금은 같은 관측의 원장, 정상 기성은 계약의 발생 누계를 사용한다.

const Project = preload("res://scripts/model/construction_project.gd")
const VERSION := "PM027-ASSET-2026.12.03-approved.1"
const LIFE_MINUTES := 15552000
const REPAIR_COST := 20000
const MAX_AMOUNT := 9223372036854775807
const COMPONENTS := [
	"cash", "construction_advances", "construction_in_progress", "facility_book_value"
]

var _run_scope: String
var _company_id: String
var _contracts: Dictionary = {}
var _error := ""


func _init(run_scope: String, company_id: String) -> void:
	_run_scope = run_scope
	_company_id = company_id


func register(project: Project) -> void:
	var id: String = project.state.construction_contract_id
	if _contracts.has(id):
		if _contracts[id].project != project:
			_error = "CONSTRUCTION_ID_COLLISION"
		return
	_contracts[id] = {"project": project, "repair": {}, "eligible_at": null}


func check_accrual(accepted: bool) -> void:
	if not accepted:
		_error = "CONSTRUCTION_ACCRUAL_NOT_RECORDED"


## 현금 지급 성공 뒤, 같은 절차의 효력만 선급금으로 인식한다.
func repair_paid(project: Project, command_id: String, minute: int) -> void:
	var facility: Dictionary = _contracts[project.state.construction_contract_id]
	var repair: Dictionary = facility.repair
	if repair.get("command_id") == command_id:
		return
	if (
		project.state.mode != "FAST"
		or not project.state.first_defect_issued
		or project.state.repair_paid != REPAIR_COST
		or not repair.is_empty()
	):
		facility["incomplete"] = "UNSUPPORTED_REPAIR_HISTORY"
		return
	facility.repair = {
		"command_id": command_id,
		"paid_at": minute,
		"procedure_revision": project.state.procedure_revision,
		"amount": REPAIR_COST,
		"completed_at": null
	}


func repair_finished(project: Project, valid: bool, minute: int) -> void:
	var facility: Dictionary = _contracts[project.state.construction_contract_id]
	var repair: Dictionary = facility.repair
	if (
		not valid
		or repair.is_empty()
		or repair.paid_at != project.state.procedure_started_at
		or repair.procedure_revision != project.state.procedure_revision
	):
		facility["incomplete"] = "UNVERIFIED_REPAIR_COMPLETION"
	elif repair.completed_at == null:
		repair.completed_at = minute


## VALIDATION에서 개통 명령을 처리하기 전 최초 자격만 저장한다.
func qualify(project: Project, minute: int) -> void:
	var facility: Dictionary = _contracts[project.state.construction_contract_id]
	if facility.eligible_at == null and project.action_error("open").is_empty():
		facility.eligible_at = minute


## 조회는 사건을 발행하거나 상각 상태를 수정하지 않는다.
func observation(cash: Variant, minute: int, revision: int, close_day: int = 0) -> Dictionary:
	var packet := status_packet("READY", "")
	packet.merge(
		{
			"company_id": _company_id,
			"run_scope": _run_scope,
			"observed_at": minute,
			"snapshot_revision": revision,
			"day_id": close_day if close_day > 0 else minute / 1440 + 1,
			"observation_phase": "PRE_EVENT_CLOSE" if close_day > 0 else "T_COMPLETE",
			"report_key": "%s/day-%d" % [_run_scope, close_day] if close_day > 0 else ""
		}
	)
	if not _error.is_empty() or not cash is int:
		return _with_status(packet, "FAILED", "INVALID_CASH" if _error.is_empty() else _error)
	if cash < 0:
		return _with_status(packet, "INCOMPLETE", "NEGATIVE_CASH_CLASSIFICATION_UNAVAILABLE")
	var value := {
		"cash": cash,
		"construction_advances": 0,
		"construction_in_progress": 0,
		"facility_book_value": 0,
		"total_assets": cash,
		"other_assets_status": "NOT_APPLICABLE",
		"facilities": []
	}
	for entry: Dictionary in _contracts.values():
		var row := _facility(entry, minute)
		if row.has("error"):
			return _with_status(packet, "FAILED", row.error)
		if row.has("incomplete"):
			return _with_status(packet, "INCOMPLETE", row.incomplete)
		for key: String in COMPONENTS.slice(1):
			if row[key] > MAX_AMOUNT - value.total_assets:
				return _with_status(packet, "FAILED", "ASSET_TOTAL_OVERFLOW")
			value[key] += row[key]
			value.total_assets += row[key]
		value.facilities.append(row)
	packet.value = value
	return packet


func _facility(entry: Dictionary, minute: int) -> Dictionary:
	var project: Project = entry.project
	var state := project.state
	var normal: int = state.accrued
	var cap: int = Project.MODES[state.mode][0]
	if normal < 0 or normal > cap:
		return {"error": "INVALID_CONSTRUCTION_ACCRUAL"}
	if entry.has("incomplete"):
		return {"incomplete": entry.incomplete}
	var eligible: Variant = entry.eligible_at
	var repair: Dictionary = entry.repair
	var repair_cost: int = REPAIR_COST if repair.get("completed_at") != null else 0
	if (
		(state.opened_at != null and eligible == null)
		or (state.repair_paid > 0 and repair.is_empty())
	):
		return {"incomplete": "ASSET_EVENT_HISTORY_UNAVAILABLE"}
	var cost := normal + repair_cost
	var advance: int = REPAIR_COST if not repair.is_empty() and repair_cost == 0 else 0
	var depreciation := 0
	if eligible != null:
		if normal != cap or advance != 0 or (state.mode == "FAST" and repair_cost != REPAIR_COST):
			return {"incomplete": "FACILITY_COST_INCOMPLETE"}
		depreciation = cost * clampi(minute - int(eligible), 0, LIFE_MINUTES) / LIFE_MINUTES
	return {
		"project_id": state.project_id,
		"business_contract_id": state.business_contract.business_contract_id,
		"construction_contract_id": state.construction_contract_id,
		"contract_effective_at": state.contract_effective_at,
		"mode": state.mode,
		"status": "AVAILABLE_FOR_USE" if eligible != null else "UNDER_CONSTRUCTION",
		"normal_accrual": normal,
		"last_accrual_at":
		int(state.last_progress_at) - 1 if state.last_progress_at != null else null,
		"repair": repair.duplicate(true),
		"recognized_cost": cost,
		"first_open_eligible_at": eligible,
		"accumulated_depreciation": depreciation,
		"accumulated_impairment": 0,
		"construction_advances": advance,
		"construction_in_progress": cost if eligible == null else 0,
		"facility_book_value": cost - depreciation if eligible != null else 0
	}


static func status_packet(status: String, reason: String) -> Dictionary:
	return {
		"evaluation_version": VERSION,
		"status": status,
		"available": status == "READY",
		"reason_codes": [] if reason.is_empty() else [reason],
		"value": {}
	}


static func _with_status(packet: Dictionary, status: String, reason: String) -> Dictionary:
	packet.merge(status_packet(status, reason), true)
	return packet


## 기존 보고의 결측과 전달된 자료의 불일치를 구별한다.
static func bound_supply(
	source: Variant, identity: Dictionary, cash: Variant, missing: String
) -> Dictionary:
	if source == null:
		return status_packet("NOT_PROVIDED", missing).merged(identity)
	var invalid := status_packet("FAILED", "INVALID_ASSET_SUPPLY").merged(identity)
	if not source is Dictionary:
		return invalid
	if source.get("evaluation_version") != VERSION:
		return invalid
	for key: String in identity:
		if not is_same(source.get(key), identity[key]):
			return invalid
	if not source.get("snapshot_revision") is int or source.snapshot_revision < 0:
		return invalid
	var value: Variant = source.get("value")
	if source.get("status") in ["INCOMPLETE", "FAILED"]:
		if (
			is_same(source.get("available"), false)
			and value is Dictionary
			and value.is_empty()
			and source.get("reason_codes") is Array
		):
			var reasons: Array = source.reason_codes
			if (
				not reasons.is_empty()
				and reasons.all(func(reason: Variant) -> bool: return reason is String)
			):
				return source.duplicate(true)
		return invalid
	if (
		source.get("status") != "READY"
		or not is_same(source.get("available"), true)
		or not value is Dictionary
	):
		return invalid
	var total := 0
	for key: String in COMPONENTS:
		var amount: Variant = value.get(key)
		if not amount is int or amount < 0 or amount > MAX_AMOUNT - total:
			return invalid
		total += amount
	if not is_same(value.get("cash"), cash) or not is_same(value.get("total_assets"), total):
		return invalid
	return source.duplicate(true)
