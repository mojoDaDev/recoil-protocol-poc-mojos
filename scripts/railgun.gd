extends weapon

@onready var muzzle:Marker2D = $Marker2D
var ship: CharacterBody2D




func shoot() -> void:
	var _laser := spawn_bullet(bullet_scene, muzzle)
	var direction := Vector2.RIGHT.rotated(global_rotation)
	if fired == false:
		#laser.direction = direction
		fired = true
	if ship:
		ship.velocity = -direction * recoil
	cooldown_weapon(cooldown)
