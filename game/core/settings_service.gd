extends Node

signal setting_changed(key: String, value: Variant)
signal settings_changed(settings: Dictionary)

var save_service_override: Node = null
var _settings: Dictionary = {}

static func default_settings() -> Dictionary:
	return {"graphics_preset": "medium", "master_volume": 1.0, "music_volume": 1.0, "sfx_volume": 1.0, "vibration_enabled": true, "reduced_motion": false, "control_layout": "right"}

func _ready() -> void:
	_settings = default_settings()
	var service := _save_service()
	if service != null:
		var result: Dictionary = service.load_data()
		if bool(result.get("ok", false)):
			var saved: Variant = result["data"].get("settings", {})
			if saved is Dictionary:
				for key in saved:
					if _settings.has(key):
						_settings[key] = _normalize(key, saved[key])

func _save_service() -> Node:
	if is_instance_valid(save_service_override):
		return save_service_override
	return get_node_or_null("/root/SaveService")

func get_setting(key: String, fallback: Variant = null) -> Variant:
	return _settings.get(key, fallback)

func snapshot() -> Dictionary:
	return _settings.duplicate(true)

func set_setting(key: String, value: Variant) -> bool:
	if not _settings.has(key):
		return false
	var normalized: Variant = _normalize(key, value)
	if _settings[key] == normalized:
		return true
	_settings[key] = normalized
	setting_changed.emit(key, normalized)
	settings_changed.emit(snapshot())
	return save_settings()

func save_settings() -> bool:
	var service := _save_service()
	if service == null:
		return false
	var result: Dictionary = service.load_data()
	var data: Dictionary = result["data"]
	data["settings"] = snapshot()
	return service.save_data(data)

func _normalize(key: String, value: Variant) -> Variant:
	match key:
		"master_volume", "music_volume", "sfx_volume":
			return clampf(float(value), 0.0, 1.0)
		"graphics_preset":
			var preset := str(value).to_lower()
			return preset if preset in ["low", "medium", "high"] else "medium"
		"control_layout":
			var layout := str(value).to_lower()
			return layout if layout in ["left", "right"] else "right"
		"vibration_enabled", "reduced_motion":
			return bool(value)
	return value
