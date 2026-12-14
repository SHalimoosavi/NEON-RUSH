extends SceneTree

func _initialize() -> void:
	call_deferred("_read")

func _read() -> void:
	var value: float = float(SettingsService.get_setting("master_volume", -1.0))
	if not is_equal_approx(value, 0.37):
		printerr("A5 read process failed: expected 0.37, got %s" % value)
		quit(1)
		return
	print("A5_READ: master_volume=0.37 restored in a separate process")
	quit(0)
