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
	
	


func _on_b_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_second_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_b_second_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_reversed_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_d_reversed_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true


func _on_f_floor_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true



func _on_f_ceiling_spikes_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.player_dead = true

func _on_exit_portal_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		if Game.lvl4cp1_done == true and Game.lvl4cp2_done == true:
			Game.change_scene("res://Level5.tscn")


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.change_scene("res://Scenes/Checkpoints/Level4_CP1.tscn")


func _on_area_2d_2_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		Game.change_scene("res://Scenes/Checkpoints/Level4_CP2.tscn")
