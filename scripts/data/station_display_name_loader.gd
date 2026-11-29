extends RefCounted
## 승인 표시명은 W01 역 ID에만 연결한다.

const DATA_PATH := "res://assets/data/station_display_names_ko_v1.json"
const SCHEMA_VERSION := "PM023-F03-NAMES-DRAFT-1"
const LOCALE := "ko-KR"


static func empty_names(status: String, reason_code: String) -> Dictionary:
	return {
		"schema_version": "",
		"content_version": "",
		"locale": "",
		"status": status,
		"reason_code": reason_code,
		"by_id": {}
	}


static func load_names(stations: Array, path: String = DATA_PATH) -> Dictionary:
	if not FileAccess.file_exists(path):
		return empty_names("UNAVAILABLE", "STATION_NAMES_MISSING")
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return empty_names("FAILED", "STATION_NAMES_INVALID")
	return validate(JSON.parse_string(file.get_as_text()), stations)


static func validate(data: Variant, stations: Array) -> Dictionary:
	var failed := empty_names("FAILED", "STATION_NAMES_INVALID")
	if (
		not data is Dictionary
		or not has_identity(data)
		or not _has_provenance(data)
		or not data.get("stations") is Array
	):
		return failed
	var by_id := {}
	for row: Variant in data.stations:
		if not row is Dictionary or not row.get("id") is String or by_id.has(row.id):
			return failed
		by_id[row.id] = row.get("display_name")
	if not valid_mapping(by_id, stations):
		return failed
	return {
		"schema_version": data.schema_version,
		"content_version": data.content_version,
		"locale": data.locale,
		"status": "READY",
		"reason_code": "",
		"by_id": by_id
	}


static func has_identity(data: Dictionary) -> bool:
	return (
		_text(data.get("schema_version"))
		and data.schema_version == SCHEMA_VERSION
		and _text(data.get("content_version"))
		and _text(data.get("locale"))
		and data.locale == LOCALE
	)


static func valid_mapping(by_id: Dictionary, stations: Array) -> bool:
	if stations.size() != 12 or by_id.size() != stations.size():
		return false
	var seen := {}
	for row: Variant in stations:
		if not row is Dictionary or not _text(row.get("id")) or seen.has(row.id):
			return false
		if not _text(by_id.get(row.id)):
			return false
		seen[row.id] = true
	return true


static func _has_provenance(data: Dictionary) -> bool:
	var source: Variant = data.get("source_ref")
	var approval: Variant = data.get("approval_ref")
	return (
		_text(data.get("author_ref"))
		and source is Dictionary
		and _text(source.get("document"))
		and _text(source.get("commit"))
		and _text(source.get("w01_blob"))
		and _text(source.get("data_spec_blob"))
		and approval is Dictionary
		and _text(approval.get("status"))
		and approval.status == "OWNER_CONTENT_APPROVED"
		and _text(approval.get("date"))
		and _text(approval.get("record"))
		and _text(approval.get("handoff"))
	)


static func _text(value: Variant) -> bool:
	return (
		value is String
		and not value.strip_edges().is_empty()
		and not "\n" in value
		and not "\r" in value
	)
