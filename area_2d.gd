extends Area2D

@onready var respawn: Marker2D = $"../../départ/Marker2D"


func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group(&"joueur"):
		body.mourir(respawn.global_position)
