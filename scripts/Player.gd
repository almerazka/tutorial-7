extends CharacterBody3D
@export var speed: float = 10.0
@export var sprint_speed: float = 18.0
@export var crouch_speed: float = 4.0
@export var acceleration: float = 5.0
@export var gravity: float = 9.8
@export var jump_power: float = 5.0
@export var mouse_sensitivity: float = 0.3

@onready var head: Node3D = $Head
@onready var camera: Camera3D = $Camera3D

var camera_x_rotation: float = 0.0
var is_crouching: bool = false

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	# Fallback jika node tidak ditemukan (hindari player tidak bisa bergerak)
	if head == null:
		head = self
	if camera == null:
		camera = get_node_or_null("Head/Camera3D")

func _input(event):
	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	if event is InputEventMouseMotion and Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
		if head != null:
			head.rotate_y(deg_to_rad(-event.relative.x * mouse_sensitivity))
		if camera != null:
			var x_delta = event.relative.y * mouse_sensitivity
			camera_x_rotation = clamp(camera_x_rotation + x_delta, -90.0, 90.0)
			camera.rotation_degrees.x = -camera_x_rotation

func _physics_process(delta):
	# Crouch
	if Input.is_action_just_pressed("crouch"):
		is_crouching = !is_crouching
		var tween = create_tween()
		if camera != null:
			if is_crouching:
				tween.tween_property(camera, "position:y", -0.5, 0.15)
			else:
				tween.tween_property(camera, "position:y", 0.0, 0.15)
	
	# Current speed
	var current_speed: float
	if is_crouching:
		current_speed = crouch_speed
	elif Input.is_action_pressed("sprint"):
		current_speed = sprint_speed
	else:
		current_speed = speed
	
	var movement_vector = Vector3.ZERO
	if Input.is_action_pressed("movement_forward"):
		movement_vector -= head.basis.z if head != null else transform.basis.z
	if Input.is_action_pressed("movement_backward"):
		movement_vector += head.basis.z if head != null else transform.basis.z
	if Input.is_action_pressed("movement_left"):
		movement_vector -= head.basis.x if head != null else transform.basis.x
	if Input.is_action_pressed("movement_right"):
		movement_vector += head.basis.x if head != null else transform.basis.x
	movement_vector = movement_vector.normalized()

	velocity.x = lerp(velocity.x, movement_vector.x * current_speed, acceleration * delta)
	velocity.z = lerp(velocity.z, movement_vector.z * current_speed, acceleration * delta)

	if not is_on_floor():
		velocity.y -= gravity * delta
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_power
	move_and_slide()
