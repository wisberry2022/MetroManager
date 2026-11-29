extends Control
## DATA 좌표의 추상 지도. 버튼과 목록은 동일 안정 ID를 요청한다.

signal station_requested(station_id: String)

const Operations = preload("res://scripts/ui/operations_view.gd")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")

var markers: Dictionary = {}
var flow_markers: Array[Dictionary] = []
var operating_stops: Array = []
var station_flow: Dictionary = {}
var _stations: Array = []
var _edges: Array = []
var _stops: Array = []
var _enabled: bool = true


func clear_observation() -> void:
	_enabled = false
	_stations = []
	_edges = []
	_stops = []
	flow_markers.clear()
	operating_stops = []
	station_flow.clear()
	for button: Button in markers.values():
		button.disabled = true
		remove_child(button)
		button.queue_free()
	markers.clear()
	queue_redraw()


func _ready() -> void:
	custom_minimum_size = Vector2(390, 230)
	resized.connect(_layout_markers)


func present(state: Dictionary, focused_id: String = "", names: Dictionary = {}) -> void:
	_stations = state.stations
	_edges = state.edges
	_stops = state.plan.station_ids
	_enabled = state.plan.allowed_actions.edit
	var ids: Array = _stations.map(func(row: Dictionary) -> String: return row.id)
	for id: String in markers.keys():
		if id not in ids:
			markers[id].queue_free()
			markers.erase(id)
	for station: Dictionary in _stations:
		var id: String = station.id
		if not markers.has(id):
			var button := Button.new()
			button.name = "Map_" + id
			button.toggle_mode = true
			button.pressed.connect(func() -> void: station_requested.emit(id))
			add_child(button)
			markers[id] = button
		var number: int = _stops.find(id)
		markers[id].text = "%d. %s" % [number + 1, id] if number >= 0 else id
		markers[id].tooltip_text = (
			"%s / %s · 목록에서도 선택 가능" % [Contract.station_title(id, names), station.neighborhood_id]
		)
		markers[id].disabled = not _enabled and id not in _stops
		markers[id].button_pressed = id == focused_id
	_present_flow(state)
	_layout_markers()
	queue_redraw()


func sync_candidate_buttons(grid: GridContainer, buttons: Dictionary, stations: Array) -> void:
	var ids := stations.map(func(row: Dictionary) -> String: return row.id)
	for id: String in buttons.keys():
		if id not in ids:
			var old: Button = buttons[id]
			old.disabled = true
			grid.remove_child(old)
			old.queue_free()
			buttons.erase(id)
	for index: int in ids.size():
		var id: String = ids[index]
		if not buttons.has(id):
			var button := Button.new()
			button.name = "List_" + id
			button.toggle_mode = true
			button.pressed.connect(func() -> void: station_requested.emit(id))
			grid.add_child(button)
			buttons[id] = button
		if buttons[id].get_index() != index:
			grid.move_child(buttons[id], index)


class StationNameReader:
	extends VBoxContainer

	var picker := OptionButton.new()
	var detail := Label.new()
	var context_valid: Callable
	var selected_id: String = ""
	var status: String = "UNAVAILABLE"
	var _scope: String = ""
	var _ids: Array = []
	var _stations: Dictionary = {}
	var _names: Dictionary = {}
	var _accepted: Dictionary = {}
	var _popup_current: bool = false

	func _ready() -> void:
		name = "StationNameReader"
		var title := Label.new()
		title.text = "후보역 이름 읽기"
		add_child(title)
		picker.name = "ReadStationName"
		picker.fit_to_longest_item = false
		picker.clip_text = true
		picker.get_popup().about_to_popup.connect(_begin_selection)
		picker.item_selected.connect(_select_item)
		add_child(picker)
		detail.name = "StationNameDetail"
		detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		add_child(detail)
		visibility_changed.connect(_visibility)

	func clear() -> void:
		_cancel_selection()
		_ids.clear()
		_stations.clear()
		_names.clear()
		status = "UNAVAILABLE"
		picker.clear()
		picker.disabled = true
		detail.text = ""
		hide()

	func present(state: Dictionary, map_valid: bool) -> Dictionary:
		if not map_valid:
			clear()
			return {}
		if _scope != state.run_scope:
			_cancel_selection()
			_scope = state.run_scope
			selected_id = ""
			_accepted.clear()
		var reading := Contract.station_names_region(state, _accepted)
		if reading.status == "READY":
			_accepted[reading.identity] = reading.by_id.duplicate()
		var ids: Array = state.stations.map(func(row: Dictionary) -> String: return row.id)
		if ids != _ids or reading.by_id != _names or reading.status != status:
			_cancel_selection()
			status = reading.status
			_names = reading.by_id.duplicate()
			_sync_items(ids)
		_stations.clear()
		for row: Dictionary in state.stations:
			_stations[row.id] = row.neighborhood_id
		picker.disabled = _ids.is_empty()
		show()
		_update_detail()
		return _names

	func _sync_items(ids: Array) -> void:
		if ids != _ids:
			picker.clear()
			for id: String in ids:
				picker.add_item(Contract.station_title(id, _names))
				picker.set_item_metadata(picker.item_count - 1, id)
			_ids = ids
		else:
			for index: int in _ids.size():
				picker.set_item_text(index, Contract.station_title(_ids[index], _names))
		if selected_id not in _ids:
			selected_id = _ids[0] if not _ids.is_empty() else ""

	func _update_detail() -> void:
		var index := _ids.find(selected_id)
		if picker.selected != index:
			picker.select(index)
		if index < 0:
			detail.text = ""
			return
		detail.text = (
			"%s / %s" % [Contract.station_title(selected_id, _names), _stations[selected_id]]
		)
		if status != "READY":
			detail.text += "\n역 이름을 확인하지 못했습니다"

	func _begin_selection() -> void:
		_popup_current = _reading_allowed()

	func _select_item(index: int) -> void:
		if not _popup_current or not _reading_allowed() or index < 0 or index >= picker.item_count:
			_update_detail()
			return
		_popup_current = false
		var id: String = picker.get_item_metadata(index)
		if _stations.has(id):
			selected_id = id
		_update_detail()

	func _reading_allowed() -> bool:
		return (
			is_visible_in_tree()
			and not picker.disabled
			and context_valid.is_valid()
			and context_valid.call()
		)

	func _cancel_selection() -> void:
		_popup_current = false
		if picker.get_popup().visible:
			picker.get_popup().hide()

	func _visibility() -> void:
		if not is_visible_in_tree():
			_cancel_selection()


func _point(id: String) -> Vector2:
	for station: Dictionary in _stations:
		if station.id == id:
			return Vector2(
				55 + station.x_km * (size.x - 110) / 3, 42 + station.y_km * (size.y - 84) / 2
			)
	return Vector2.ZERO


func _layout_markers() -> void:
	for id: String in markers:
		markers[id].position = _point(id) - Vector2(36, 18)
		markers[id].size = Vector2(72, 36)
	queue_redraw()


func _draw() -> void:
	for edge: Array in _edges:
		draw_line(_point(edge[0]), _point(edge[1]), Color(0.45, 0.48, 0.52), 1.0)
	for index: int in range(1, operating_stops.size()):
		draw_line(
			_point(operating_stops[index - 1]),
			_point(operating_stops[index]),
			Color(0.95, 0.65, 0.2),
			9.0
		)
	for index: int in range(1, _stops.size()):
		var a: String = _stops[index - 1]
		var b: String = _stops[index]
		var connected: bool = [a, b] in _edges or [b, a] in _edges
		var color := Color(0.2, 0.8, 0.9) if connected else Color(1.0, 0.4, 0.3)
		draw_line(_point(a), _point(b), color, 4.0)

	for marker: Dictionary in flow_markers:
		draw_circle(
			_flow_point(marker.path, marker.progress) + Vector2(0, 23), 5.0, Color(1.0, 0.8, 0.25)
		)
	for id: String in station_flow:
		draw_arc(_point(id), 42, 0, TAU, 24, Color(0.95, 0.65, 0.2), 2.0)


func _present_flow(state: Dictionary) -> void:
	flow_markers.clear()
	operating_stops = []
	station_flow.clear()
	var value := Operations.operation(state)
	if value.is_empty() or not value.service_ready:
		return
	var stops: Variant = value.source.get("station_ids")
	if not stops is Array:
		return
	for id: Variant in stops:
		if not id is String or not markers.has(id):
			return
	operating_stops = stops.duplicate()
	var clock: Dictionary = state.clock
	if not clock.get("remainder") is int:
		return
	var observed := float(clock.simulation_minute) + float(clock.remainder) / 5000000.0
	for row: Variant in value.cohorts:
		if (
			not row is Dictionary
			or not Operations.numbers(row, ["count", "boarded_at", "expected_at"])
		):
			continue
		for pair: Variant in value.od_pairs:
			if not pair is Dictionary or pair.get("id") != row.get("od_id"):
				continue
			var start: int = stops.find(pair.get("origin"))
			var finish: int = stops.find(pair.get("destination"))
			if start < 0 or finish < 0 or start == finish or row.expected_at <= row.boarded_at:
				continue
			var path: Array = []
			var direction := 1 if finish > start else -1
			for index: int in range(start, finish + direction, direction):
				path.append(stops[index])
			flow_markers.append(
				{
					"path": path,
					"count": row.count,
					"progress":
					clampf((observed - row.boarded_at) / (row.expected_at - row.boarded_at), 0, 1)
				}
			)
			station_flow[path[0]] = station_flow.get(path[0], 0) + row.count
	for id: String in station_flow:
		markers[id].tooltip_text += " · 이 역 출발 이동 중 %d통행 (현재 cohort 집계)" % station_flow[id]


func _flow_point(path: Array, progress: float) -> Vector2:
	var lengths: Array[float] = []
	var total := 0.0
	for index: int in range(1, path.size()):
		var length := _point(path[index - 1]).distance_to(_point(path[index]))
		lengths.append(length)
		total += length
	var remaining := progress * total
	for index: int in lengths.size():
		if remaining <= lengths[index]:
			return _point(path[index]).lerp(
				_point(path[index + 1]), remaining / maxf(1.0, lengths[index])
			)
		remaining -= lengths[index]
	return _point(path.back())
