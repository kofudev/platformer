extends Area2D

@onready var respawn: Marker2D = $"../départ/Marker2D"

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body is CharacterBody2D:
		if body.has_method("mourir"):
			body.mourir(respawn.global_position)
			return
		body.global_position = respawn.global_position
		body.velocity = Vector2.ZERO
		print("Respawn effectué !")
