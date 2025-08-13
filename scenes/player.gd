extends CharacterBody3D

const WALK_SPEED = 0.1
const RUN_SPEED = 15.0
const GRAVITY = 24.8
const LOOK_SENSITIVITY = 0.01

# Mouse Camera Rotation
@onready var camera_holder: Node3D = $"Camera Holder"
@onready var camera: Camera3D = $"Camera Holder/Camera3D" 
@onready var anim_player = $Walking/AnimationPlayer
@onready var model = $Walking

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event: InputEvent):
	if event is InputEventMouseMotion:
		# ✅ Only horizontal (Y-axis) rotation allowed
		camera_holder.rotate_y(-event.relative.x * LOOK_SENSITIVITY)

func _physics_process(delta):
	var input_vector = Input.get_vector("down","left","right", "up")

	# ✅ Movement direction only depends on camera_holder's yaw
	var direction = Vector3.ZERO
	if input_vector != Vector2.ZERO:
		var forward = -camera_holder.global_transform.basis.z
		var right = camera_holder.global_transform.basis.x
		direction = (right * input_vector.x + forward * input_vector.y).normalized()

	# Lock any unwanted rotation
	camera_holder.rotation.x = 0
	camera_holder.rotation.z = 0

	# Apply gravity
	if not is_on_floor():
		velocity.y -= GRAVITY * delta
	else:
		velocity.y = 0.0

	# Movement speed
	var is_run_mode = Input.is_action_pressed("ui_accept")
	var speed = RUN_SPEED if is_run_mode else WALK_SPEED

	velocity.x = direction.x * speed
	velocity.z = direction.z * speed
	move_and_slide()

	# Rotate model to face movement
	if direction.length() > 0.1:
		var target_rot = atan2(direction.x, direction.z)
		model.rotation.y = lerp_angle(model.rotation.y, target_rot, 0.2)

	# Animation control
	if direction.length() > 0:
		if is_run_mode:
			if anim_player.current_animation != "FastRun0":
				anim_player.play("FastRun0")
		else:
			if anim_player.current_animation != "Walking0":
				anim_player.play("Walking0")
	else:
		if anim_player.current_animation != "Idle0":
			anim_player.play("Idle0")
