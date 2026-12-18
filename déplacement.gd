extends CharacterBody2D


const SPEED = 300.0
const JUMP_VELOCITY = -550.0
const SHADER_FLASH := preload("res://flash_billi.gdshader")

var dying := false
var respawn_protected := false

@onready var blob: AnimatedSprite2D = $AnimatedSprite2D
var flash_sprite: ShaderMaterial


func _ready() -> void:
	flash_sprite = ShaderMaterial.new()
	flash_sprite.shader = SHADER_FLASH
	blob.material = flash_sprite


func _physics_process(delta: float) -> void:
	if dying:
		return

	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("saut") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

	if direction != 0:
		blob.flip_h = direction < 0

	if direction != 0 or not is_on_floor():
		if not blob.is_playing():
			blob.play(&"default", 0.85)
	elif blob.is_playing():
		blob.stop()


func mourir(point_de_respawn: Vector2) -> void:
	if dying or respawn_protected:
		return

	dying = true
	velocity = Vector2.ZERO
	$CollisionShape2D.set_deferred("disabled", true)
	blob.hide()
	$SonMort.play()
	$ExplosionMort.restart()
	await get_tree().create_timer(0.38, false).timeout

	global_position = point_de_respawn
	$Camera2D.reset_smoothing()
	$CollisionShape2D.set_deferred("disabled", false)
	respawn_protected = true
	dying = false
	blob.show()
	for blink in range(4):
		flash_sprite.set_shader_parameter(&"flash_blanc", 1.0)
		await get_tree().create_timer(0.10, false).timeout
		flash_sprite.set_shader_parameter(&"flash_blanc", 0.0)
		await get_tree().create_timer(0.10, false).timeout

	respawn_protected = false
