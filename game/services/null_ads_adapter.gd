extends "res://game/services/ads_adapter.gd"

func show_rewarded_ad(_placement: String) -> Dictionary:
	return {"available": false, "status": "not_available", "message": "Ads are intentionally inactive in Phase 1."}
