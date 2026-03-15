extends Node2D

func _ready():
	$AnimationPlayer.play("swing")
	# Automatically deletes this node once the animation finishes
	$AnimationPlayer.animation_finished.connect(func(_name): queue_free())
