extends CharacterBody2D

enum State {MOVE, ATTACK, FLIP}

@export var SPEED : float = 300.0
@export var JUMP_VELOCITY : float = -1000.0
@export var current_state : State =  State.MOVE
@export var gravity : float = 20

func _physics_process(_delta: float) -> void:
	death()
	if self.position.y > 12000 or position.y < -12000:
		Game.player_dead = true 
	flip()
	# Add the gravity.
	add_gravity()

	match current_state:
		State.MOVE:
			
			$Sprite2D.flip_v = false
			var direction = Input.get_axis("ui_left", "ui_right")
			velocity.x = SPEED * direction
			
			if is_on_floor():
				if Input.is_action_just_pressed("ui_accept"):
					velocity.y = JUMP_VELOCITY
					
		State.FLIP:
			$Sprite2D.flip_v = true
			var direction = Input.get_axis("ui_left", "ui_right")
			velocity.x = SPEED * direction
			
			if is_on_ceiling():
				if Input.is_action_just_pressed("ui_accept"):
					velocity.y = JUMP_VELOCITY * -1

	move_and_slide()

func player():
	pass
	
func death():
	if Game.player_dead == true:
		self.queue_free()
		
func flip():
	if Input.is_action_just_pressed("ui_down"):
		if current_state == State.MOVE:
			current_state = State.FLIP
		else:
			current_state = State.MOVE
		
func add_gravity():
	if not current_state == State.FLIP:
		velocity.y += gravity
	else:
		velocity.y -=gravity
	
	
