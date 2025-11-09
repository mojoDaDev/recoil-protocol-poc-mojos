extends weapon

var location := self.global_transform
var ship : CharacterBody2D
@onready var muzzle : Marker2D = $Marker2D


func shoot()-> void:
	var bullet := spawn_bullet(bullet_scene,muzzle)
	var speed_of_bullet : float = bullet.bullet_speed
	var direction := Vector2.RIGHT.rotated(global_rotation)
	if fired == false:
		bullet.direction = direction
		bullet.bullet_speed = speed_of_bullet
		fired = true
	if ship:
		ship.velocity = -direction * recoil
	cooldown_weapon(cooldown)
