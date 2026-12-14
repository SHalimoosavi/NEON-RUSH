extends SceneTree

func _initialize() -> void:
	call_deferred("_write")

func _write() -> void:
	var ok: bool = SettingsService.set_setting("master_volume", 0.37)
	if not ok:
		printerr("A5 write process failed: settings could not be persisted")
		quit(1)
		return
	print("A5_WRITE: master_volume=0.37 persisted")
	quit(0)
