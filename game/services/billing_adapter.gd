extends RefCounted

func purchase(_product_id: String) -> Dictionary:
	push_error("BillingAdapter is an interface; use NullBillingAdapter until a billing provider is approved.")
	return {"available": false, "status": "not_available", "message": "No billing provider is configured."}
