extends Area2D

@export var speed: float = 1500.0
var direction: Vector2 = Vector2.ZERO

func _physics_process(delta):
	# Move the bullet in its set direction
	position += direction * speed * delta

# Connect the "body_entered" signal to this function in the Inspector
func _on_body_entered(body):
	if body.name != "Player": # Don't hit yourself!
		# Add damage logic here later
		queue_free() # Destroy bullet on impact
