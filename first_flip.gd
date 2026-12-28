extends Node2D



func _ready() -> void:
	pass



func _process(delta: float) -> void:
	pass
	

func _on_exit_portal_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.change_scene("res://Level2.tscn")


func _on_spike_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true
		


func _on_spike_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true
		


func _on_spike_3_body_entered(body: Node2D) -> void:
		if body.has_method("player"):
			Game.player_dead = true
			



func _on_lvl_1_cp_1_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		if Game.lvl1cp1_done == false:
			Game.change_scene("res://Scenes/Checkpoints/Level1_CP1.tscn")
