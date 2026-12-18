extends CharacterBody2D

@export var immobile := false
@export var rayon_patrouille := 0.0

var speed = 135
var direction := 1

@onready var centre_patrouille := position.x
@onready var gauche: RayCast2D = $RayonGauche
@onready var droite: RayCast2D = $RayonDroite


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += 980 * delta

	if not immobile:
		var distance_dans_le_sens := (position.x - centre_patrouille) * direction
		if is_on_wall() or (rayon_patrouille > 0.0 and distance_dans_le_sens >= rayon_patrouille):
			direction *= -1
		elif is_on_floor():
			if direction == 1 and not droite.is_colliding():
				direction = -1
			elif direction == -1 and not gauche.is_colliding():
				direction = 1
		velocity.x = speed * direction

	move_and_slide()
