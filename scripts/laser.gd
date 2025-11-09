extends RayCast2D

@export var weapon_parent : PackedScene


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(0.7).timeout
	queue_free()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(_delta: float)-> void:
	if is_colliding():
		var hit_object := get_collider()
		print("Raycast2D hit: ", hit_object.name)
		_on_laser_collide(hit_object)

func _on_laser_collide(body: Object)-> void:
	if body.has_method("hit"):
		body.hit(10)
	target_position = body.global_position
	
