extends LineEdit
## Windows 두벌식의 연속 조합에서 앞 음절의 확정 키가 누락되는 경우를 보완한다.
## 조합 종료와 다음 조합이 한 입력 처리 안에서 이어질 때만 앞부분을 삽입한다.
## 마지막 음절은 초점이 이동하기 전에 원래 LineEdit에서 확정하도록 한다.

# 유니코드 한글 종성 순서. 겹받침이 다음 초성으로 나뉠 때 남는 종성 번호.
const REMAINING := {3: 1, 5: 4, 6: 4, 9: 8, 10: 8, 11: 8, 12: 8, 13: 8, 14: 8, 15: 8, 18: 17}

var _composition := ""
var _ended := ""


func _notification(what: int) -> void:
	if what == NOTIFICATION_FOCUS_EXIT:
		_reset_composition()
	elif (
		what == NOTIFICATION_OS_IME_UPDATE
		and OS.get_name() == "Windows"
		and has_focus()
		and is_editing()
	):
		_update_composition(DisplayServer.ime_get_text())


func _input(event: InputEvent) -> void:
	if not event is InputEventMouseButton or event.button_index != MOUSE_BUTTON_LEFT:
		return
	if not has_focus() or not is_editing() or not _is_hangul(_ended):
		return
	# Windows에서 조합 종료 직후 클릭이 확정 문자보다 먼저 배달될 수 있다.
	# _clear_ended가 예약된 뒤이므로 이 묶음의 클릭만 확정 문자 뒤에 한 번 전달한다.
	var viewport := get_viewport()
	viewport.set_input_as_handled()
	viewport.push_input.call_deferred(event, true)


func _reset_composition() -> void:
	_composition = ""
	_ended = ""


func _update_composition(value: String) -> void:
	if value.is_empty():
		_ended = _composition
		_clear_ended.call_deferred()
	elif not _ended.is_empty():
		var prefix := _commit_prefix(_ended, value)
		_ended = ""
		if not prefix.is_empty():
			insert_text_at_caret(prefix)
			text_changed.emit(text)
	_composition = value


func _clear_ended() -> void:
	_ended = ""


static func _is_hangul(value: String) -> bool:
	if value.length() != 1:
		return false
	var code := value.unicode_at(0)
	return (code >= 0xac00 and code <= 0xd7a3) or (code >= 0x3131 and code <= 0x3163)


static func _commit_prefix(previous: String, current: String) -> String:
	if not _is_hangul(previous) or not _is_hangul(current):
		return ""
	var code := previous.unicode_at(0)
	var next := current.unicode_at(0)
	if next < 0xac00:
		return previous
	if code < 0xac00:
		return ""
	# 모음으로 새 음절이 생기면 직전 받침의 끝 자음은 이미 다음 초성이다.
	var tail := (code - 0xac00) % 28
	return String.chr(code - tail + int(REMAINING.get(tail, 0)))
