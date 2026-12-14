extends SceneTree

const SaveServiceScript = preload("res://game/core/save_service.gd")
const SettingsServiceScript = preload("res://game/core/settings_service.gd")
const GameConfigScript = preload("res://game/core/game_config.gd")
const LeaderboardNull = preload("res://game/services/null_leaderboard_adapter.gd")
const AdsNull = preload("res://game/services/null_ads_adapter.gd")
const BillingNull = preload("res://game/services/null_billing_adapter.gd")

var _passed: int = 0
var _failed: int = 0

func _initialize() -> void:
	call_deferred("_run_all")

func _run_all() -> void:
	var service = SaveServiceScript.new()
	service.save_file_path = "user://phase1_test_save.json"
	_cleanup(service)
	_test("save/load round trip", func() -> bool:
		var wrote: bool = service.save_data({"currency": 42, "settings": {"master_volume": 0.5}})
		if not wrote:
			printerr("SAVE_DIAGNOSTIC: " + service.last_error)
		var loaded: Dictionary = service.load_data()
		if not bool(loaded.get("ok", false)):
			printerr("LOAD_DIAGNOSTIC: " + str(loaded.get("error", "")))
		return wrote and bool(loaded.get("ok", false)) and int(loaded["data"]["currency"]) == 42
	)
	_test("checksum mismatch detected", func() -> bool:
		service.save_data({"currency": 7})
		var file := FileAccess.open(service.save_file_path, FileAccess.READ)
		var parsed: Dictionary = JSON.parse_string(file.get_as_text())
		file.close()
		var payload: Dictionary = JSON.parse_string(parsed["payload_json"])
		payload["currency"] = 8
		parsed["payload_json"] = service._canonical_json(payload)
		file = FileAccess.open(service.save_file_path, FileAccess.WRITE)
		file.store_string(JSON.stringify(parsed))
		file.close()
		var loaded: Dictionary = service.load_data()
		return bool(loaded["ok"]) and loaded["source"] == "backup" and str(loaded["error"]).contains("SHA-256 checksum mismatch")
	)
	_test("corrupted main falls back to backup", func() -> bool:
		service.save_data({"currency": 11})
		service.save_data({"currency": 22})
		var file := FileAccess.open(service.save_file_path, FileAccess.WRITE)
		file.store_string("{broken")
		file.close()
		var loaded: Dictionary = service.load_data()
		return bool(loaded["ok"]) and loaded["source"] == "backup" and int(loaded["data"]["currency"]) == 11
	)
	_test("interrupted write leaves existing save intact", func() -> bool:
		service.save_data({"currency": 31})
		var temp := FileAccess.open(service._temp_path(), FileAccess.WRITE)
		temp.store_string("partial write")
		temp.close()
		var loaded: Dictionary = service.load_data()
		return bool(loaded["ok"]) and int(loaded["data"]["currency"]) == 31
	)
	_test("schema v0 migrates to v1", func() -> bool:
		var payload := {"currency": 5, "unlocked_cars": [], "settings": {"master_volume": 0.25}}
		var payload_json: String = service._canonical_json(payload)
		var envelope := {"schema_version": 0, "payload_json": payload_json, "checksum": service._checksum_text(payload_json)}
		var file := FileAccess.open(service.save_file_path, FileAccess.WRITE)
		file.store_string(JSON.stringify(envelope))
		file.close()
		var loaded: Dictionary = service.load_data()
		return bool(loaded["ok"]) and float(loaded["data"]["settings"]["master_volume"]) == 0.25 and int(loaded["data"]["currency"]) == 5
	)
	_test("settings clamp and persist", func() -> bool:
		var settings = SettingsServiceScript.new()
		settings.save_service_override = service
		settings._ready()
		var accepted: bool = settings.set_setting("master_volume", 1.8)
		var persisted: Dictionary = service.load_data()
		var ok: bool = accepted and is_equal_approx(float(settings.get_setting("master_volume")), 1.0) and is_equal_approx(float(persisted["data"]["settings"]["master_volume"]), 1.0)
		settings.free()
		return ok
	)
	_test("null adapters report not available", func() -> bool:
		var leaderboard = LeaderboardNull.new().submit_score("daily", 100)
		var ads = AdsNull.new().show_rewarded_ad("revive")
		var billing = BillingNull.new().purchase("cosmetic")
		return not leaderboard["available"] and leaderboard["status"] == "not_available" and not ads["available"] and ads["status"] == "not_available" and not billing["available"] and billing["status"] == "not_available"
	)
	_test("version string is non-empty", func() -> bool:
		return not GameConfigScript.VERSION.is_empty()
	)
	_cleanup(service)
	print("PHASE1_TESTS: %d passed, %d failed, %d total" % [_passed, _failed, _passed + _failed])
	quit(0 if _failed == 0 else 1)

func _test(test_name: String, test_callable: Callable) -> void:
	var ok: bool = test_callable.call()
	if ok:
		_passed += 1
		print("PASS: " + test_name)
	else:
		_failed += 1
		printerr("FAIL: " + test_name)

func _cleanup(service: Node) -> void:
	for path in [service.save_file_path, service._backup_path(), service._temp_path()]:
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)
