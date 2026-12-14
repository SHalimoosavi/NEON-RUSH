extends RefCounted

func show_rewarded_ad(_placement: String) -> Dictionary:
	push_error("AdsAdapter is an interface; use NullAdsAdapter until an ad provider is approved.")
	return {"available": false, "status": "not_available", "message": "No advertising provider is configured."}
