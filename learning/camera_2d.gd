extends Camera2D

# How far the camera can move away from the player
@export var max_pan_distance = 100.0 
# How smoothly the camera moves (lower is smoother)
@export var smooth_speed = 5.0

func _process(delta):
	# 1. Get the mouse position relative to the center of the screen
	var viewport_center = get_viewport_rect().size / 2
	var mouse_pos = get_viewport().get_mouse_position()
	
	# 2. Calculate the direction and distance from center (normalized -1.0 to 1.0)
	var offset_vector = (mouse_pos - viewport_center) / viewport_center
	
	# 3. Target offset: mouse direction multiplied by your max distance
	var target_offset = offset_vector * max_pan_distance
	
	# 4. Smoothly move the camera offset toward the target
	# This creates the "panning" feel as you move the cursor to the edges
	offset = offset.lerp(target_offset, smooth_speed * delta)
