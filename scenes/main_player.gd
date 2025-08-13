extends CharacterBody3D

const WALK_SPEED = 0.5
const RUN_SPEED = 70
const GRAVITY = 24.8
const LOOK_SENSITIVITY = 0.01

@onready var camera_holder: Node3D = $"Head Holder"
@onready var camera: Camera3D = $"Camera Holder/Camera3D"
@onready var anim_player: AnimationPlayer = $Walk/AnimationPlayer
@onready var model: Node3D = $Walk
@onready var RUN_BTN = $"../RunButton"

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		camera_holder.rotate_y(-event.relative.x * LOOK_SENSITIVITY)
		

func _physics_process(delta):
	var input_vector = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if RUN_BTN.is_pressed():
		input_vector.y = -1
		RUN_SPEED
	else:
		WALK_SPEED 
		
	var direction = Vector3.ZERO
	if input_vector != Vector2.ZERO:
		var forward = -camera_holder.global_transform.basis.z
		var right = -camera_holder.global_transform.basis.x
		direction = (right * input_vector.x + forward * input_vector.y).normalized()

	camera_holder.rotation.x = 0
	camera_holder.rotation.z = 0

	# Apply gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0.0

	# Always use walk speed
	var speed = WALK_SPEED

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

	# Rotate model to face movement
	if direction.length() > 0.1:
		var target_rot = atan2(direction.x, direction.z)
		model.rotation.y = lerp_angle(model.rotation.y, target_rot, 0.2)

	# Animation control (run removed)
	if direction.length() > 0:
		if anim_player.current_animation != "Walking0":
			anim_player.play("Walking0")
	else:
		if anim_player.current_animation != "Idle0":
			anim_player.play("Idle0")

func _on_texture_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")



func _on_end_zone_body_entered(body: Node3D) -> void:
	if body.name == "MainPlayer":
		get_tree().change_scene_to_file("res://scenes/complete_level.tscn")
