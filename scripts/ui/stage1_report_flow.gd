extends RefCounted
## 보고 페이지 전이와 조회로 잠시 빌린 사업 창의 문맥을 보존한다.

const Finance = preload("res://scripts/ui/finance_view.gd")

var embedded: Finance
var query_return: Dictionary = {}
var _operations_origin: Dictionary = {}
var _host: Control


func setup(host: Control, finance_scene: PackedScene) -> void:
	_host = host
	embedded = finance_scene.instantiate()
	embedded.first_operations_only = true
	_host._business_window.body.add_child(embedded)
	embedded.hide()
	embedded.mount_actions(_host._business_window.footer)
	embedded.bind_session(_host.session)
	embedded.exit_requested.connect(back_to_operations)
	embedded.focus_region_requested.connect(_host._ensure_focus_region)
	embedded.query_requested.connect(query.bind(embedded))
	embedded.refresh_requested.connect(refresh_embedded)
	_host.operations_view.first_report_requested.connect(open_first)


func open_first() -> void:
	if (
		not _host._binding_valid()
		or _host._screen != "operations"
		or _host.operations_view.controls.first_report.disabled
	):
		return
	_operations_origin = _host._reading_context()
	_operations_origin["focus"] = _host.operations_view.controls.first_report
	_operations_origin["layout"] = _host._business_window.reading_layout()
	embedded.present(_host.shown)
	_host._show_reading("first_report", false)
	var scroll: ScrollContainer = _host._scroll
	# The shared body still has the previous page's layout during this input event.
	scroll.follow_focus = false
	scroll.scroll_vertical = 0
	_host._desktop.restore_focus(
		scroll,
		{"focus": embedded.labels.title, "scroll": 0},
		true,
		func() -> bool: return _host._binding_valid() and _host._screen == "first_report",
		func() -> int: return _host._navigation_generation,
		_host._fallback.bind("first_report")
	)


func back_to_operations() -> void:
	if not _host._binding_valid() or _host._screen != "first_report":
		return
	var original := _operations_origin
	_operations_origin = {}
	if original.is_empty():
		_host._open_reading("operations")
		return
	_host._business_window.restore_reading_layout(original.layout)
	_host._restore_reading(original)


func refresh_embedded() -> void:
	if not _host._binding_valid() or _host._screen != "first_report":
		return
	_host.present(_host._session_observation())
	embedded.show_result({"accepted": true})
	log_reading("REFRESH", {}, embedded)


func view_for(screen: String) -> Finance:
	match screen:
		"finance":
			return _host.finance_view
		"first_report":
			return embedded
	return null


func keep_report_day(context: Dictionary) -> void:
	if context.screen != "finance":
		return
	var day: int = context.report.get("day", 0)
	if day < 1 or context.report.get("key") != "%s/day-%d" % [context.scope, day]:
		return
	if day != _host.session.finance_report_day():
		_host.session.select_finance_report(day)
		_host.present(_host._session_observation())


func query(confirmed: Dictionary, source: Finance) -> void:
	if (
		not _host._binding_valid()
		or source != view_for(_host._screen)
		or not source.is_visible_in_tree()
		or not query_return.is_empty()
	):
		return
	if not source.confirmation_current(confirmed):
		source.show_result({"accepted": false, "reason": "STATE_CHANGED"})
		return
	var result: Dictionary = _host.session.query_next_business(confirmed)
	_host.present(_host._session_observation())
	source.show_result(result)
	log_reading("QUERY", result, source)
	if not result.get("accepted", false):
		return
	query_return = _host._reading_context()
	query_return["focus"] = source.controls.query
	query_return["business_open"] = _host._business_window.visible
	query_return["business"] = _host._reading_context(_host._desktop.business_page)
	query_return["pages"] = _host._business_pages.duplicate()
	query_return["layout"] = _host._business_window.reading_layout()
	query_return["tender"] = _host.tender_view.reading_context()
	_host._proposal_candidates = (
		not source.first_operations_only and result.get("proposals", {}).get("available", false)
	)
	_host.tender_view.show_list()
	_host._open_tenders()


func return_from_query() -> void:
	var report := query_return
	query_return = {}
	_host._proposal_candidates = false
	_host.tender_view.restore_context(report.tender)
	_host._business_pages = report.pages
	_host._business_window.restore_reading_layout(report.layout)
	if report.screen == "finance":
		_host._set_business_page(report.business.screen)
		_host._business_window.visible = report.business_open
		if report.business.screen == "proposal":
			_host.proposal_view.restore_context(report.business.proposal)
	_host._restore_reading(report)
	if report.screen == "finance" and report.business_open:
		_host._desktop.restore_scroll(
			_host._scroll, report.business, func() -> int: return _host._navigation_generation
		)


func log_reading(action: String, result: Dictionary, source: Finance) -> void:
	var record := {
		"action": action,
		"result": result,
		"fixture": _host.session.fixture_label,
		"minute": _host.session.pipeline.clock.minute,
		"view_revision": _host.session.revision,
		"report": source.displayed_report,
		"funds": _host.shown.finance_ui.current_funds,
		"view": "first_report" if source.first_operations_only else "finance"
	}
	print("DEV023_UI ", JSON.stringify(record))
