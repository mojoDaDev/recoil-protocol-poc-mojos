class_name weapon
extends Node2D

@export var damage: float = 10.0
@export var recoil: float = 10
@export var bullet_scene: PackedScene
var cooldown_timer: Timer = Timer.new()
@export var cooldown:float = 10
@export var fired: bool = false


func shoot() -> void:
	push_warning("Weapon.shoot() not overridden!")
	
func cooldown_weapon(cooldown_paremeter: float) -> void:
	cooldown_timer.wait_time = cooldown_paremeter
	var	 cooldown_remaing : float = cooldown_timer.time_left
	if cooldown_timer.is_stopped() and fired == true:
		cooldown_timer.start()
		if cooldown_remaing == 0.0 and fired == true:
			fired = false

func spawn_bullet(bullet_scene_parameter: PackedScene,muzzle_location: Marker2D) -> Node2D :
	var bullet_node := bullet_scene_parameter.instantiate()
	get_tree().current_scene.add_child(bullet_node)
	bullet_node.global_position = muzzle_location.global_position
	bullet_node.global_rotation = muzzle_location.global_rotation
	return bullet_node
