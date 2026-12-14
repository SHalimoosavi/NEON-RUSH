extends Node

enum Level { DEBUG, INFO, WARNING, ERROR }

func log_message(level: Level, message: String) -> void:
	var labels := ["DEBUG", "INFO", "WARNING", "ERROR"]
	var label: String = labels[clampi(level, 0, labels.size() - 1)]
	print("[NEON RUSH][%s] %s" % [label, message])

func info(message: String) -> void:
	log_message(Level.INFO, message)

func warning(message: String) -> void:
	log_message(Level.WARNING, message)

func error(message: String) -> void:
	log_message(Level.ERROR, message)
