extends "res://game/services/billing_adapter.gd"

func purchase(_product_id: String) -> Dictionary:
	return {"available": false, "status": "not_available", "message": "Billing is intentionally inactive in Phase 1."}
