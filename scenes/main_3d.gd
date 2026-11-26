extends Node3D

var item_scene = preload("res://scenes/wheat_scene.tscn")

var wheat_spawn_positions: Array[Vector3] = [
	Vector3(-7.063, 0, -2.759), #1-1
	Vector3(34.736, -0.5, 60.733), #2-1
	Vector3(85.678, -0.7, 35.472), #3-1
	Vector3(90.773, 0.5, 105.02), #4-1
	Vector3(24.938, -1.1, 107.777), #5-1
	Vector3(-24.898, -0.6, 87.525), #6-1
	Vector3(-26.907, -0.6, 82.536), #6-2
	Vector3(-91.089, 0, 121.504), #7-1
	Vector3(-88.78, 0, 110.739), #7-2
	Vector3(-114.176, 0, 40.524), #8-1
	Vector3(-104.545, -1.1, -15.187), #9-1
	Vector3(-70.379, -1.1, -58.345), #10-1
	Vector3(-89.491, -0.9, -111.062), #11-1
	Vector3(-15.652, -1, -108.639), #12-1
	Vector3(-15.634, -1, -106.052), #12-2
	Vector3(-18.899, -1, -106.019), #12-3
	Vector3(52.909, -1, -78.481), #13-1
	Vector3(57.96, -1, -74.741), #13-2
	Vector3(94.778, -1, -50.64), # 14-1
	
	Vector3(108.478, 0, -6.007), #16-1
	Vector3(-57.534, -0.6, 17.29) #17-1
	
]

func _ready() -> void:
	for pos in wheat_spawn_positions:
		var instance = item_scene.instantiate()
		add_child(instance)
		instance.global_position = pos
