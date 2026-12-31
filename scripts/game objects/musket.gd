extends Node3D

@export var crouch_offset = -0.15
@export var camera_trans_speed = 10.0

var crouch_depth = 0
var idle_y = 0

func _ready():
	idle_y = position.y
	
func _physics_process(delta: float) -> void:
	var target__height = idle_y
	if Input.is_action_pressed("crouch"):
		target__height = idle_y + crouch_offset
	position.y = lerp(position.y, target__height, camera_trans_speed * delta)
