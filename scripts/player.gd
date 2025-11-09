extends CharacterBody2D

@export var canon_scene :PackedScene
@export var railgun_scene: PackedScene
@export var ship_layout: float = 1
@onready var weapon1 := get_node("left_weapon_manager/cannon")
@onready var weapon2 := get_node("right_weapon_manager/railgun")
@export var drift_speed : float = 0.025



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	weapon1.ship = self
	weapon2.ship = self

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	velocity.y=clamp(velocity.y,-30,30)
	velocity.x=clamp(velocity.x,-30,30)
	move_and_collide(velocity)
	screen_wrap()
	look_at(get_global_mouse_position())
	move_and_collide(velocity)
	velocity = velocity.lerp(Vector2.ZERO,drift_speed)
	

func _input(_event: InputEvent) -> void:
	
	if Input.is_action_just_pressed("left_weapon_fire") and weapon1.fired == false  :
		fire(weapon1)
	elif Input.is_action_just_pressed("right_weapon_fire") and weapon2.fired == false:
		fire(weapon2)
		

func fire(weapon_choice: Node2D) -> void:
	weapon_choice.shoot()
	

func screen_wrap() -> void:
	position = position.posmodv(get_viewport_rect().size)
