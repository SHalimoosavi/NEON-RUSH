extends SceneTree

const SaveServiceScript = preload("res://game/core/save_service.gd")
const SettingsServiceScript = preload("res://game/core/settings_service.gd")
const CROSS_PROCESS_SAVE_PATH: String = "user://phase1_cross_process_save.json"

func _initialize() -> void:
	call_deferred("_read")

func _read() -> void:
	var save_service = SaveServiceScript.new()
	save_service.save_file_path = CROSS_PROCESS_SAVE_PATH
	var settings_service = SettingsServiceScript.new()
	settings_service.save_service_override = save_service
	settings_service._ready()

	var value: float = float(settings_service.get_setting("master_volume", -1.0))
	if not is_equal_approx(value, 0.37):
		printerr("A5 read process failed: expected 0.37, got %s. %s" % [value, save_service.last_error])
		settings_service.free()
		save_service.free()
		quit(1)
		return

	print("A5_READ: master_volume=0.37 restored in a separate process")
	settings_service.free()
	save_service.free()
	quit(0)
