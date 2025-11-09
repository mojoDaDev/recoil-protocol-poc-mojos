extends Area2D

@export var bullet_speed: float = 500.0
@export var weapon_parent : PackedScene
@export var bullet_damage: float = 1
var velocity: Vector2 = Vector2(0,0)
var direction: Vector2 = Vector2.ZERO


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().create_timer(5.0).timeout
	queue_free()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if direction != Vector2.ZERO:
		position += direction * bullet_speed * delta
		
		
func _on_bullet_body_entered(body: Node2D)-> void:
	if body.has_method("hit"):
		body.hit(bullet_damage)
	
	queue_free()
