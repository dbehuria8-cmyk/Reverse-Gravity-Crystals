extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_restart_pressed() -> void:
	Game.player_dead = false
	Game.restart_transition_started = false
	match Game.current_scene:
		"res://Scenes/Checkpoints/Level1_CP1.tscn":
			Game.crystals_collected = 0
		"res://Scenes/Checkpoints/Level2_CP1.tscn":
			Game.crystals_collected = 3
		"res://Scenes/Checkpoints/Level2_CP2.tscn":
			Game.crystals_collected = 7
		"res://Scenes/Checkpoints/Level3_CP1.tscn":
			Game.crystals_collected = 11
		"res://Scenes/Checkpoints/Level3_CP2.tscn":
			Game.crystals_collected = 16
		"res://Scenes/Checkpoints/Level4_CP1.tscn":
			Game.crystals_collected = 21
		"res://Scenes/Checkpoints/Level4_CP2.tscn":
			Game.crystals_collected = 27
		"res://Scenes/Checkpoints/Level5_CP1.tscn":
			Game.crystals_collected = 33
		"res://Scenes/Checkpoints/Level5_CP2.tscn":
			Game.crystals_collected = 40
	get_tree().change_scene_to_file(Game.current_scene)
