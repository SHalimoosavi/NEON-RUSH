extends SceneTree

const SaveServiceScript = preload("res://game/core/save_service.gd")
const SettingsServiceScript = preload("res://game/core/settings_service.gd")
const CROSS_PROCESS_SAVE_PATH: String = "user://phase1_cross_process_save.json"

func _initialize() -> void:
	call_deferred("_write")

func _write() -> void:
	var save_service = SaveServiceScript.new()
	save_service.save_file_path = CROSS_PROCESS_SAVE_PATH
	var settings_service = SettingsServiceScript.new()
	settings_service.save_service_override = save_service
	settings_service._ready()

	var ok: bool = settings_service.set_setting("master_volume", 0.37)
	if not ok:
		printerr("A5 write process failed: settings could not be persisted. " + save_service.last_error)
		settings_service.free()
		save_service.free()
		quit(1)
		return

	print("A5_WRITE: master_volume=0.37 persisted to " + CROSS_PROCESS_SAVE_PATH)
	settings_service.free()
	save_service.free()
	quit(0)
