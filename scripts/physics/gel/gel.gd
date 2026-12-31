extends CharacterBody3D
@export var speed: float = 20.0

@onready var gel_pad_scene = preload("res://scenes/cilindar.tscn")
var has_collided := false


func _ready() -> void:
	print("alo")

	
func _physics_process(delta: float) -> void:
	if has_collided:
		return
	if global_position.y < -10.0:
		queue_free()
		return
	velocity += get_gravity() * delta
	print(velocity)
	var start_pos := global_position
	var end_pos := start_pos + (velocity * delta)

	var query := PhysicsRayQueryParameters3D.create(start_pos, end_pos)
	query.exclude = [get_rid()]
	query.collision_mask = collision_mask

	var result := get_world_3d().direct_space_state.intersect_ray(query)
	if result:
		spawn_gel_pad(result.position)
	else:
		global_position = end_pos

func spawn_gel_pad(hit_position: Vector3) -> void:
	has_collided = true
	var gel_pad = gel_pad_scene.instantiate()
	get_tree().current_scene.add_child(gel_pad)
	gel_pad.global_position = hit_position + Vector3(0, -2.2, 0)
	queue_free()
