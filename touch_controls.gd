extends CanvasLayer

const ICON_SCALE := Vector2(0.28, 0.18)
const HIT_SIZE := Vector2(96, 96)
const EDGE_MARGIN := 30.0
const BUTTON_GAP := 16.0

func _ready() -> void:
	var viewport_size := get_viewport().get_visible_rect().size
	var y := viewport_size.y - EDGE_MARGIN - HIT_SIZE.y * 0.5
	var left_x := EDGE_MARGIN + HIT_SIZE.x * 0.5
	var right_x := viewport_size.x - EDGE_MARGIN - HIT_SIZE.x * 0.5
	_configure_button($Left, "ui_left", 8, -PI * 0.5, Vector2(left_x, y))
	_configure_button($Right, "ui_right", 8, PI * 0.5, Vector2(left_x + HIT_SIZE.x + BUTTON_GAP, y))
	_configure_button($Jump, "ui_accept", 8, 0.0, Vector2(right_x, y))
	_configure_button($Flip, "ui_down", 9, 0.0, Vector2(right_x - HIT_SIZE.x - BUTTON_GAP, y))

func _configure_button(button: TouchScreenButton, action_name: String, frame_index: int, angle: float, button_position: Vector2) -> void:
	var hit_shape := RectangleShape2D.new()
	hit_shape.size = HIT_SIZE
	button.action = action_name
	button.shape = hit_shape
	button.position = button_position
	button.visibility_mode = TouchScreenButton.VISIBILITY_ALWAYS
	var sprite: Sprite2D = button.get_node("Sprite2D")
	sprite.frame = frame_index
	sprite.rotation = angle
	sprite.scale = ICON_SCALE
	sprite.modulate = Color(1, 1, 1, 0.82)
