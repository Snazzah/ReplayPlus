extends "res://modloader/MLMainHook.gd"

onready var _replayplus_tl = load("res://ReplayPlus/Timeline.tscn").instance()

func _ready():
	call_deferred("_replayplus_init")

func _replayplus_init():
	var main = get_tree().get_root().get_node("Main")
	if _replayplus_uses_legacy_replay_reader():
		main.add_child(load("res://ReplayPlus/ReplayReader.gd").new())
	var game_ui = main.get_node("UILayer/GameUI")
	game_ui.add_child(_replayplus_tl)
	_replayplus_tl.hide()
	game_ui.get_node("TopInfo").text += " - T: Toggle Timeline"
	game_ui.get_node("TopInfoReplay").text += " - T: Toggle Timeline"

func _replayplus_uses_legacy_replay_reader():
	var version_parts = Global.VERSION.split("-")[0].split(".")
	if version_parts.size() < 2:
		return true
	var major = int(version_parts[0])
	var minor = int(version_parts[1])
	return major < 1 or (major == 1 and minor < 10)
