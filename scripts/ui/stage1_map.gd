extends Control
## DATA 좌표의 추상 지도. 버튼과 목록은 동일 안정 ID를 요청한다.

signal station_requested(station_id: String)
signal station_read_requested(station_id: String, on_map: bool)

const Operations = preload("res://scripts/ui/operations_view.gd")
const Contract = preload("res://scripts/ui/s01_observation_contract.gd")

const MARKER_SURFACE := Color("#EDF0ED")
const MARKER_ROUTE := Color("#254D7E")
const MARKER_CANDIDATE := Color("#687887")
const MARKER_HIT_SIZE := Vector2(32, 32)
const MAP_INK := Color("#192940")
const MAP_MUTED := Color("#4F5F73")
const MAP_PAPER := Color("#FFFCF6")
const MAP_GRID := Color("#D7DDD8")
const TAG_BORDER := Color("#E2E3DF")
const ROUTE_INK := Color("#203E6A")
const MAP_FOCUS := Color("#1D63AD")
const TAG_FONT_SIZE := 12
const TAG_PADDING := Vector2(7, 4)
const CONNECTION_DASH := 4.0
const CONNECTION_GAP := 6.0
const CONNECTION_WIDTH := 1.5
const MAP_KEY_INSET := Vector2(24, 18)
const KEY_PADDING := Vector2(11, 8)
const KEY_GAP := Vector2(14, 9)
const KEY_SWATCH_WIDTH := 18.0
# 이 도형과 투영 오프셋은 W01 행정 경계나 좌표를 대신하지 않는다.
const SCHEMATIC_COLORS := [
	Color("#E0E8DEC5"), Color("#EBE7DACB"), Color("#E6E9DFCA"), Color("#DAE4E1CC")
]
const SCHEMATIC_OUTLINES := [
	[Vector2(.03, .18), Vector2(.22, .11), Vector2(.31, .23), Vector2(.25, .42), Vector2(.11, .42)],
	[Vector2(.40, .04), Vector2(.74, .06), Vector2(.90, .20), Vector2(.70, .31), Vector2(.39, .25)],
	[Vector2(.01, .51), Vector2(.28, .47), Vector2(.44, .67), Vector2(.33, .92), Vector2(.09, .97)],
	[
		Vector2(.55, .43),
		Vector2(.80, .30),
		Vector2(1, .48),
		Vector2(1, .92),
		Vector2(.71, .88),
		Vector2(.61, .73)
	]
]
const GRID_RENDER_SHIFT := [11, -8, 9, -8, -12, 8, -6, 10, 4, -14, 9, 0]

var use_station_reading: bool = false
var markers: Dictionary = {}
var flow_markers: Array[Dictionary] = []
var operating_stops: Array = []
var station_flow: Dictionary = {}
var _stations: Array = []
var _edges: Array = []
var _stops: Array = []
var _enabled: bool = true
var _readable: bool = false
var _coverage: Array[Rect2] = []
var _focused_station: String = ""
var _station_titles: Dictionary[String, String] = {}
var _districts: Dictionary[String, String] = {}
var _project := ""
var _city := ""


func clear_observation() -> void:
	_enabled = false
	_stations = []
	_station_titles.clear()
	_districts.clear()
	_project = ""
	_city = ""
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
	if not use_station_reading:
		custom_minimum_size = Vector2(390, 230)
	else:
		clip_contents = true
	resized.connect(_layout_markers)


func present(state: Dictionary, focused_id: String = "", names: Dictionary = {}) -> void:
	_stations = state.stations
	_edges = state.edges
	_stops = state.plan.station_ids
	_enabled = state.plan.allowed_actions.edit
	_focused_station = focused_id
	if use_station_reading:
		_update_map_labels(state, names)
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
			button.pressed.connect(_request_station.bind(id, true))
			if use_station_reading:
				var transparent := StyleBoxEmpty.new()
				for kind: String in [
					"normal", "hover", "pressed", "hover_pressed", "disabled", "focus"
				]:
					button.add_theme_stylebox_override(kind, transparent)
				button.mouse_entered.connect(queue_redraw)
				button.mouse_exited.connect(queue_redraw)
				button.focus_entered.connect(queue_redraw)
				button.focus_exited.connect(queue_redraw)
			add_child(button)
			markers[id] = button
		var number: int = _stops.find(id)
		if not use_station_reading:
			markers[id].text = "%d. %s" % [number + 1, id] if number >= 0 else id
		markers[id].tooltip_text = (
			"%s / %s · 목록에서도 선택 가능" % [Contract.station_title(id, names), station.neighborhood_id]
		)
		if not use_station_reading:
			markers[id].disabled = not _enabled and id not in _stops
		else:
			markers[id].accessibility_name = "%s / %s" % [markers[id].tooltip_text, id]
		markers[id].set_pressed_no_signal(id == focused_id)
	_present_flow(state)
	_layout_markers()
	queue_redraw()


func _update_map_labels(state: Dictionary, names: Dictionary) -> void:
	_station_titles.clear()
	_districts.clear()
	_city = ""
	var administration: Dictionary = state.administration
	var represented: Dictionary[String, bool] = {}
	for station: Dictionary in _stations:
		var id: String = station.id
		_station_titles[id] = names.get(id, id)
		var ward := Contract.dictionary(administration.get(station.neighborhood_id))
		var district: String = ward.get("parent_id", "")
		if district.is_empty():
			continue
		_city = Contract.dictionary(administration.get(district)).get("parent_id", _city)
		# 대표 글자는 승인 소속에서 읽고, 배경 도형과는 결합하지 않는다.
		if not represented.has(district):
			_districts[id] = district
			represented[district] = true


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
			button.pressed.connect(_request_station.bind(id, false))
			grid.add_child(button)
			buttons[id] = button
		if buttons[id].get_index() != index:
			grid.move_child(buttons[id], index)


func _request_station(id: String, on_map: bool) -> void:
	if use_station_reading:
		if not on_map or marker_accessible(id):
			station_read_requested.emit(id, on_map)
	else:
		station_requested.emit(id)


func marker_accessible(id: String) -> bool:
	return markers.has(id) and not markers[id].disabled


func set_reading_coverage(readable: bool, windows: Array[Control]) -> void:
	_readable = readable
	_coverage.clear()
	for window: Control in windows:
		if window.visible:
			_coverage.append(window.get_global_rect())
	_update_marker_input()


func _update_marker_input() -> void:
	if not use_station_reading:
		return
	for button: Button in markers.values():
		var covered := not _readable
		for area: Rect2 in _coverage:
			if area.intersects(button.get_global_rect()):
				covered = true
				break
		button.disabled = covered
		button.focus_mode = Control.FOCUS_NONE if covered else Control.FOCUS_ALL


class StationNameReader:
	extends VBoxContainer

	signal station_read(id: String)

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
	var _plan_revision: int = -1

	func _ready() -> void:
		name = "StationNameReader"
		picker.name = "ReadStationName"
		picker.accessibility_name = "후보역 이름 읽기"
		picker.fit_to_longest_item = false
		picker.clip_text = true
		picker.get_popup().about_to_popup.connect(_begin_selection)
		picker.item_selected.connect(_select_item)
		detail.name = "StationNameDetail"
		detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		add_child(detail)
		add_child(picker)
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
		if _plan_revision != state.plan.plan_revision:
			cancel_open_picker()
			_plan_revision = state.plan.plan_revision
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
		if read_station(id):
			station_read.emit(id)

	func read_station(id: String) -> bool:
		if not _stations.has(id):
			return false
		selected_id = id
		_update_detail()
		return true

	func cancel_open_picker() -> void:
		_cancel_selection()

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
			if not use_station_reading:
				return Vector2(
					55 + station.x_km * (size.x - 110) / 3, 42 + station.y_km * (size.y - 84) / 2
				)
			var narrow := size.x <= 690.0
			var left := 43.0 if narrow else 73.0
			var right := size.x - (47.0 if narrow else 76.0)
			var top := 62.0 if narrow else 105.0
			var bottom := 255.0 if narrow else maxf(top + 160.0, size.y - 108.0)
			return Vector2(
				lerpf(left, right, station.x_km / 3.0),
				lerpf(top, bottom, station.y_km / 2.0) + _station_render_shift(station)
			)
	return Vector2.ZERO


func _station_render_shift(station: Dictionary) -> float:
	var x := int(station.x_km)
	var y := int(station.y_km)
	if x < 0 or x > 3 or y < 0 or y > 2:
		return 0.0
	if not is_equal_approx(x, station.x_km) or not is_equal_approx(y, station.y_km):
		return 0.0
	return GRID_RENDER_SHIFT[y * 4 + x]


func _layout_markers() -> void:
	var hit_size := MARKER_HIT_SIZE if use_station_reading else Vector2(72, 36)
	for id: String in markers:
		markers[id].position = _point(id) - hit_size * 0.5
		markers[id].size = hit_size
	_update_marker_input()
	queue_redraw()


func _draw() -> void:
	if use_station_reading:
		_draw_cartography()
	var segments := PackedVector2Array()
	for edge: Array in _edges:
		if use_station_reading:
			_add_dashes(segments, _point(edge[0]), _point(edge[1]), CONNECTION_DASH, CONNECTION_GAP)
		else:
			draw_line(_point(edge[0]), _point(edge[1]), Color(0.45, 0.48, 0.52), 1.0)
	if not segments.is_empty():
		draw_multiline(segments, MARKER_CANDIDATE, CONNECTION_WIDTH, true)
	for index: int in range(1, _stops.size()):
		var a: String = _stops[index - 1]
		var b: String = _stops[index]
		var connected: bool = [a, b] in _edges or [b, a] in _edges
		if use_station_reading:
			if connected:
				_draw_line_with_ends(_point(a), _point(b), MARKER_ROUTE, 7.0)
			else:
				draw_dashed_line(_point(a), _point(b), Color("#842D28"), 4.0, 8.0, true, true)
		else:
			var color := Color(0.2, 0.8, 0.9) if connected else Color(1.0, 0.4, 0.3)
			draw_line(_point(a), _point(b), color, 4.0)
	for index: int in range(1, operating_stops.size()):
		var a := _point(operating_stops[index - 1])
		var b := _point(operating_stops[index])
		if use_station_reading:
			_draw_line_with_ends(a, b, Color("#FFFCF6"), 9.0)
			_draw_line_with_ends(a, b, ROUTE_INK, 7.0)
			_draw_line_with_ends(a, b, MAP_PAPER, 1.5)
		else:
			draw_line(a, b, Color(0.95, 0.65, 0.2), 9.0)
	for marker: Dictionary in flow_markers:
		draw_circle(
			_flow_point(marker.path, marker.progress) + Vector2(0, 23), 5.0, Color(1.0, 0.8, 0.25)
		)
	for id: String in station_flow:
		draw_arc(_point(id), 42, 0, TAU, 24, Color(0.95, 0.65, 0.2), 2.0)
	if use_station_reading:
		_draw_station_symbols()
		_draw_map_key()


func _draw_line_with_ends(a: Vector2, b: Vector2, ink: Color, width: float) -> void:
	draw_line(a, b, ink, width, true)
	draw_circle(a, width * 0.5, ink, true, -1, true)
	draw_circle(b, width * 0.5, ink, true, -1, true)


func _add_dashes(out: PackedVector2Array, a: Vector2, b: Vector2, dash: float, gap: float) -> void:
	var length := a.distance_to(b)
	var unit := a.direction_to(b)
	var distance := 0.0
	while distance < length:
		out.append(a + distance * unit)
		out.append(a + minf(distance + dash, length) * unit)
		distance += dash + gap


func _draw_cartography() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), MARKER_SURFACE)
	var strokes := PackedVector2Array()
	for group: int in 3:
		var direction := 1 if group % 2 else -1
		for index: int in range(-5, 36):
			var x := float(index * (74 if group % 2 else 52))
			var shift := (index % 4) * 9 + group * 5
			var middle := Vector2(x + direction * (110 + shift), size.y * 0.45)
			strokes.append_array(
				PackedVector2Array(
					[
						Vector2(x, -30),
						middle,
						middle,
						Vector2(x + direction * (200 + shift), size.y + 30)
					]
				)
			)
	draw_multiline(strokes, Color("#AEBBAB48"), 1.0, true)
	for index: int in SCHEMATIC_OUTLINES.size():
		var outline := PackedVector2Array()
		for point: Vector2 in SCHEMATIC_OUTLINES[index]:
			outline.append(point * size)
		draw_colored_polygon(outline, SCHEMATIC_COLORS[index])
		outline.append(outline[0])
		draw_polyline(outline, MAP_GRID, 1.0, true)
	var font := get_theme_default_font()
	var title := "도시 지도" if _city.is_empty() else "%s 도시 지도" % _city
	draw_string(font, Vector2(24, 37), title, HORIZONTAL_ALIGNMENT_LEFT, -1, 20, MAP_INK)
	var subtitle := "W01 역·소속·연결 · 배경 구획은 개략도 · 후보역 %d개" % _stations.size()
	draw_string(font, Vector2(24, 59), subtitle, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, MAP_MUTED)
	for id: String in _districts:
		draw_string(
			font,
			_point(id) - Vector2(15, 32),
			_districts[id],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			12,
			MAP_MUTED
		)


func _draw_station_symbols() -> void:
	var font := get_theme_default_font()
	var ids := markers.keys()
	if ids.has(_focused_station):
		ids.erase(_focused_station)
		ids.append(_focused_station)
	for id: String in ids:
		var button: Button = markers[id]
		var center := _point(id)
		var stop := operating_stops.find(id)
		if stop < 0:
			stop = _stops.find(id)
		var selected := id == _focused_station
		var focused := not button.disabled and button.has_focus()
		var highlighted := focused or (not button.disabled and button.is_hovered())
		var emphasized := selected or highlighted
		var stroke := ROUTE_INK if stop >= 0 or emphasized else MARKER_CANDIDATE
		var fill := ROUTE_INK if stop >= 0 or selected else MAP_PAPER
		draw_circle(center, 14, fill, true, -1, true)
		draw_arc(
			center,
			12.5,
			0.0,
			TAU,
			32,
			MAP_PAPER if selected else stroke,
			2 if not selected else 3,
			true
		)
		if focused or selected:
			draw_arc(center, 16, 0.0, TAU, 32, MAP_FOCUS if focused else ROUTE_INK, 3, true)
		var caption := str(stop + 1) if stop >= 0 else id.trim_prefix("S")
		var ink := MAP_INK if fill == MAP_PAPER else Color.WHITE
		var digits := font.get_string_size(caption, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		draw_string(
			font,
			center + Vector2(-digits * 0.5, 4),
			caption,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			12,
			ink
		)
		var text: String = _station_titles.get(id, id)
		var width := (
			ceilf(font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, TAG_FONT_SIZE).x)
			+ TAG_PADDING.x * 2.0
		)
		var left := clampf(roundf(center.x - width * 0.5), 0, maxf(0, size.x - width))
		var height := ceilf(font.get_height(TAG_FONT_SIZE)) + TAG_PADDING.y * 2.0
		var tag := Rect2(left, roundf(center.y + 19.0), width, height)
		var tag_fill := ROUTE_INK if selected else MAP_PAPER
		var outline := MAP_FOCUS if focused else ROUTE_INK if emphasized else TAG_BORDER
		draw_rect(Rect2(tag.position + Vector2(0, 1), tag.size), Color("#00000011"))
		draw_rect(tag, tag_fill)
		draw_rect(tag, outline, false, 1.0)
		var baseline := TAG_PADDING.y + font.get_ascent(TAG_FONT_SIZE)
		draw_string(
			font,
			tag.position + Vector2(TAG_PADDING.x, baseline),
			text,
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			TAG_FONT_SIZE,
			Color.WHITE if selected else MAP_INK
		)


func _draw_map_key() -> void:
	var font := get_theme_default_font()
	var entries: Dictionary[StringName, String] = {}
	if operating_stops.is_empty() or (_stops.size() > 1 and _stops != operating_stops):
		entries[&"plan"] = "계획 노선"
	if not operating_stops.is_empty():
		entries[&"operating"] = "운영 노선" if _project.is_empty() else "%s 운영 노선" % _project
	entries[&"candidate"] = "연결 후보"
	entries[&"selected"] = "선택 역"
	entries[&"schematic"] = "개략 배경 · 소속은 역 정보"
	var positions: Dictionary[StringName, Vector2] = {}
	var line_height := ceilf(font.get_height(12))
	var max_width := size.x - 2.0 * (MAP_KEY_INSET.x + KEY_PADDING.x)
	var row := Vector2.ZERO
	var widest := 0.0
	for kind: StringName in entries:
		var entry_width := (
			KEY_SWATCH_WIDTH
			+ 5.0
			+ font.get_string_size(entries[kind], HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
		)
		if row.x > 0 and row.x + entry_width > max_width:
			row = Vector2(0, row.y + line_height + KEY_GAP.y)
		positions[kind] = row
		widest = maxf(widest, row.x + entry_width)
		row.x += entry_width + KEY_GAP.x
	var panel_size := Vector2(
		2.0 * KEY_PADDING.x + widest, 2.0 * KEY_PADDING.y + row.y + line_height
	)
	var panel := Rect2(
		Vector2(MAP_KEY_INSET.x, size.y - MAP_KEY_INSET.y - panel_size.y), panel_size
	)
	draw_rect(panel, MAP_PAPER)
	draw_rect(panel, Color("#DEDDD4"), false, 1.0)
	for kind: StringName in entries:
		var start: Vector2 = panel.position + KEY_PADDING + positions[kind]
		_draw_key_swatch(kind, start + Vector2(0, line_height * 0.5))
		draw_string(
			font,
			start + Vector2(KEY_SWATCH_WIDTH + 5, font.get_ascent(12)),
			entries[kind],
			HORIZONTAL_ALIGNMENT_LEFT,
			-1,
			12,
			MAP_INK
		)


func _draw_key_swatch(kind: StringName, start: Vector2) -> void:
	var end := start + Vector2(KEY_SWATCH_WIDTH, 0)
	match kind:
		&"plan":
			_draw_line_with_ends(start, end, MARKER_ROUTE, 3.0)
		&"operating":
			_draw_line_with_ends(start, end, ROUTE_INK, 5.0)
			_draw_line_with_ends(start, end, MAP_PAPER, 1.0)
		&"candidate":
			var segments := PackedVector2Array()
			_add_dashes(segments, start, end, CONNECTION_DASH, CONNECTION_GAP)
			draw_multiline(segments, MARKER_CANDIDATE, CONNECTION_WIDTH, true)
		&"selected":
			draw_arc(
				start + Vector2(KEY_SWATCH_WIDTH * 0.5, 0), 4.5, 0, TAU, 24, ROUTE_INK, 2.0, true
			)
		&"schematic":
			var swatch := Rect2(start + Vector2(3, -4), Vector2(12, 8))
			draw_rect(swatch, Color("#E0E8DE"))
			draw_rect(swatch, MARKER_CANDIDATE, false, 1.0)


func _present_flow(state: Dictionary) -> void:
	flow_markers.clear()
	operating_stops = []
	_project = ""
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
	_project = value.source.get("project_id", "")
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


static func present_candidate_names(
	buttons: Dictionary, names: Dictionary, map_valid: bool, selected_id: String
) -> void:
	for id: String in buttons:
		var button: Button = buttons[id]
		button.disabled = not map_valid
		button.set_pressed_no_signal(id == selected_id)
		button.tooltip_text = Contract.station_title(id, names)
		button.text = button.tooltip_text
		button.clip_text = true
		button.size_flags_horizontal = Control.SIZE_EXPAND_FILL


static func plan_text(
	state: Dictionary, route: Dictionary, selected_id: String, map_valid: bool
) -> Dictionary:
	var result := {}
	var reasons: Array[String] = []
	for code: String in route.validation.reason_codes:
		reasons.append(Operations.reason_text(code))
	result.validation = " / ".join(reasons)
	if result.validation.is_empty():
		result.validation = "다음 업무에서 공고와 회사 제안 후보를 확인할 수 있습니다."
	result.selection = "선택: " + (selected_id if not selected_id.is_empty() else "없음")
	if not map_valid:
		result.selection = "선택 정보 확인 중 · 지도·후보 자료 없음"
	var stations: Array = state.stations if map_valid else []
	for station: Dictionary in stations:
		if station.id == selected_id:
			var path: Array[String] = [station.id]
			var cursor: String = station.neighborhood_id
			while not cursor.is_empty():
				path.push_front(cursor)
				cursor = state.administration[cursor].parent_id
			result.selection += " / " + " > ".join(path)
	if route.locked:
		result.validation = "역 정보를 열람할 수 있습니다. 예측은 현재 허용 조건에 따릅니다."
		if not reasons.is_empty():
			result.validation += "\n" + " / ".join(reasons)
	result.connections = connection_text(state.edges, route) if map_valid else "지도·후보 자료를 확인 중입니다"
	return result


static func connection_text(edges: Array, route: Dictionary) -> String:
	# 기존 지도와 같은 DATA 간선으로 오류 위치만 설명한다. 유효성은 원본 Plan 판정이다.
	var stops: Array = route.station_ids
	var gaps: Array[String] = []
	for index: int in range(1, stops.size()):
		var a: String = stops[index - 1]
		var b: String = stops[index]
		if [a, b] not in edges and [b, a] not in edges:
			gaps.append("%d. %s → %d. %s: 연결 간선 없음" % [index, a, index + 1, b])
	var text := ""
	if not gaps.is_empty():
		text = "연결 오류 · " + " / ".join(gaps)
		text += (
			"\n수정: 역을 선택해 위로/아래로 순서 조정 또는 제거 후 연결된 역 추가"
			if route.allowed_actions.edit
			else "\n현재 편집 잠금 · 역 정보 선택 가능"
		)
	return text
