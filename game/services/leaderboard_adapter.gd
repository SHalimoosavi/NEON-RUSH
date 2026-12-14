extends RefCounted

func submit_score(_leaderboard_id: String, _score: int) -> Dictionary:
	push_error("LeaderboardAdapter is an interface; use NullLeaderboardAdapter until an online adapter is approved.")
	return {"available": false, "status": "not_available", "message": "No leaderboard provider is configured."}
