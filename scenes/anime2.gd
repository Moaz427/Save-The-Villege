extends Node2D
const speed = 60
var direction = 1
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var ray_cast_lift: RayCast2D = $RayCastLift

func _process(delta: float) -> void:
	if ray_cast_right.is_colliding():
		direction = -1
		$AnimatedSprite2D.scale.x = direction
	if ray_cast_lift.is_colliding():
		direction = 1
		$AnimatedSprite2D.scale.x = direction
	position.x += direction *  speed * delta
