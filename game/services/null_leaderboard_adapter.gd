extends "res://game/services/leaderboard_adapter.gd"

func submit_score(_leaderboard_id: String, _score: int) -> Dictionary:
	return {"available": false, "status": "not_available", "message": "Leaderboards are intentionally inactive in Phase 1."}
