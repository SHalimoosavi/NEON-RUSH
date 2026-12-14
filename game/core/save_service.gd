extends Node

const GameConfigScript = preload("res://game/core/game_config.gd")
const DEFAULT_SAVE_PATH: String = "user://save.json"
var save_file_path: String = DEFAULT_SAVE_PATH
var last_error: String = ""

func default_data() -> Dictionary:
	return {"settings": {"graphics_preset": "medium", "master_volume": 1.0, "music_volume": 1.0, "sfx_volume": 1.0, "vibration_enabled": true, "reduced_motion": false, "control_layout": "right"}, "currency": 0, "unlocked_cars": []}

func _backup_path() -> String:
	return save_file_path + ".bak"

func _temp_path() -> String:
	return save_file_path + ".tmp"

func _canonical_json(value: Variant) -> String:
	if value is Dictionary:
		var keys: Array = value.keys()
		keys.sort()
		var parts: PackedStringArray = PackedStringArray()
		for key in keys:
			parts.append(JSON.stringify(str(key)) + ":" + _canonical_json(value[key]))
		return "{" + ",".join(parts) + "}"
	if value is Array:
		var array_parts: PackedStringArray = PackedStringArray()
		for item in value:
			array_parts.append(_canonical_json(item))
		return "[" + ",".join(array_parts) + "]"
	return JSON.stringify(value)

func _checksum_text(value: String) -> String:
	var context := HashingContext.new()
	var start_error: Error = context.start(HashingContext.HASH_SHA256)
	if start_error != OK:
		return ""
	context.update(value.to_utf8_buffer())
	return context.finish().hex_encode()

func _checksum(value: Variant) -> String:
	return _checksum_text(_canonical_json(value))

func save_data(data: Dictionary) -> bool:
	last_error = ""
	var payload: Dictionary = data.duplicate(true)
	var payload_json: String = _canonical_json(payload)
	var envelope := {"schema_version": GameConfigScript.SAVE_SCHEMA_VERSION, "payload_json": payload_json, "checksum": _checksum_text(payload_json)}
	var file := FileAccess.open(_temp_path(), FileAccess.WRITE)
	if file == null:
		last_error = "Cannot open temporary save file: %s" % error_string(FileAccess.get_open_error())
		return false
	file.store_string(JSON.stringify(envelope, "\t"))
	file.flush()
	var write_error: Error = file.get_error()
	file.close()
	if write_error != OK:
		last_error = "Temporary save write failed: %s" % error_string(write_error)
		return false
	if FileAccess.file_exists(save_file_path):
		var backup_error: Error = DirAccess.copy_absolute(save_file_path, _backup_path())
		if backup_error != OK:
			last_error = "Could not update rolling backup: %s" % error_string(backup_error)
			return false
	var rename_error: Error = DirAccess.rename_absolute(_temp_path(), save_file_path)
	if rename_error != OK:
		last_error = "Atomic save replacement failed: %s" % error_string(rename_error)
		return false
	return true

func load_data() -> Dictionary:
	last_error = ""
	if not FileAccess.file_exists(save_file_path):
		return {"ok": true, "data": default_data(), "source": "defaults", "error": ""}
	var main_result := _decode_file(save_file_path)
	if bool(main_result.get("ok", false)):
		if bool(main_result.get("migrated", false)):
			if not save_data(main_result["data"]):
				last_error = "Migration loaded but could not persist new schema: " + last_error
		return {"ok": true, "data": main_result["data"], "source": "main", "error": ""}
	var main_error: String = str(main_result.get("error", "Unknown main save error"))
	if FileAccess.file_exists(_backup_path()):
		var backup_result := _decode_file(_backup_path())
		if bool(backup_result.get("ok", false)):
			last_error = "Main save invalid; restored rolling backup. Main error: " + main_error
			return {"ok": true, "data": backup_result["data"], "source": "backup", "error": last_error}
		last_error = "Main and backup saves are invalid. Main: %s; backup: %s" % [main_error, str(backup_result.get("error", "unknown backup error"))]
	else:
		last_error = "Main save is invalid and no backup exists: " + main_error
	return {"ok": false, "data": default_data(), "source": "defaults", "error": last_error}

func _decode_file(path: String) -> Dictionary:
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {"ok": false, "error": "Cannot read %s: %s" % [path, error_string(FileAccess.get_open_error())]}
	var parser := JSON.new()
	var parse_error: Error = parser.parse(file.get_as_text())
	file.close()
	if parse_error != OK or not parser.data is Dictionary:
		return {"ok": false, "error": "Invalid JSON save envelope at %s: %s" % [path, parser.get_error_message()]}
	var envelope: Dictionary = parser.data
	if not envelope.has("schema_version") or not envelope.has("payload_json") or not envelope.has("checksum"):
		return {"ok": false, "error": "Save envelope is missing required fields: " + path}
	var payload_json: Variant = envelope["payload_json"]
	if not payload_json is String:
		return {"ok": false, "error": "Save payload JSON is not a string: " + path}
	if str(envelope["checksum"]) != _checksum_text(payload_json):
		return {"ok": false, "error": "SHA-256 checksum mismatch: " + path}
	var payload_parser := JSON.new()
	var payload_error: Error = payload_parser.parse(payload_json)
	if payload_error != OK or not payload_parser.data is Dictionary:
		return {"ok": false, "error": "Save payload is invalid JSON: " + path}
	var payload: Dictionary = payload_parser.data
	var schema: int = int(envelope["schema_version"])
	if schema == 0:
		return {"ok": true, "data": _migrate_v0_to_v1(payload), "migrated": true}
	if schema != GameConfigScript.SAVE_SCHEMA_VERSION:
		return {"ok": false, "error": "Unsupported save schema version %d" % schema}
	return {"ok": true, "data": payload, "migrated": false}

func _migrate_v0_to_v1(old_data: Dictionary) -> Dictionary:
	var migrated := default_data()
	for key in old_data:
		if key != "settings":
			migrated[key] = old_data[key]
	var old_settings: Variant = old_data.get("settings", {})
	if old_settings is Dictionary:
		for key in old_settings:
			migrated["settings"][key] = old_settings[key]
	if not migrated.get("unlocked_cars", []) is Array:
		migrated["unlocked_cars"] = []
	return migrated

func save_current() -> bool:
	var settings_node := get_node_or_null("/root/SettingsService")
	var result := load_data()
	var data: Dictionary = result["data"]
	if settings_node != null:
		data["settings"] = settings_node.snapshot()
	return save_data(data)
