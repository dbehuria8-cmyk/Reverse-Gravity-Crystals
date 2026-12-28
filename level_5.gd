extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_a_entrance_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_lower_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_upper_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true

func _on_b_second_lower_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_second_upper_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_lower_shaft_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_ceiling_shaft_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_upper_shelf_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_f_core_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_f_core_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_exit_portal_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		if Game.lvl5cp1_done == true and Game.lvl5cp2_done == true:
			pass


func _on_area_2d_body_entered(body: Node2D) -> void:
		if body.has_method("player"):
			Game.change_scene("res://Scenes/Checkpoints/Level5_CP1.tscn")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
			Game.change_scene("res://Scenes/Checkpoints/Level5_CP2.tscn")
