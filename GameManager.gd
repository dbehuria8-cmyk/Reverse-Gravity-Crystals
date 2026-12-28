extends Node

var current_scene = "res://first_flip.tscn"
var player_dead : bool = false
var restart_transition_started : bool = false
var lvl1cp1_done : bool = false
var lvl2cp1_done : bool = false
var lvl2cp2_done : bool = false
var lvl3cp1_done : bool = false
var lvl3cp2_done : bool = false
var lvl4cp1_done : bool = false
var lvl4cp2_done : bool = false
var lvl5cp1_done : bool = false
var lvl5cp2_done : bool = false
@export var crystals_collected : int = 0

func _ready() -> void:
	pass



func _process(_delta: float) -> void:
	if player_dead and not restart_transition_started:
		restart_transition_started = true
		get_tree().change_scene_to_file("res://restart.tscn")
	checkpoint_done()
	
func change_scene(new_scene):
	current_scene = new_scene
	get_tree().change_scene_to_file(new_scene)
	
func checkpoint_done():
	if crystals_collected >= 3:
		lvl1cp1_done = true
	if crystals_collected >= 7:
		lvl2cp1_done = true
	if crystals_collected >= 11:
		lvl2cp2_done = true
	if crystals_collected >= 16:
		lvl3cp1_done = true
	if crystals_collected >= 21:
		lvl3cp2_done = true
	if crystals_collected >= 27:
		lvl4cp1_done = true
	if crystals_collected >= 33:
		lvl4cp2_done = true
	if crystals_collected >= 40:
		lvl5cp1_done = true
	if crystals_collected >= 47:
		lvl5cp2_done = true
		
		
