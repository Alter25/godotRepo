extends Node2D
@export var bullet_scene: PackedScene
@onready var muzzle:Marker2D = $GunCross
@onready var semiAuto:Timer = $SemiAuto
@onready var auto:Timer = $Automatic

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	#look_at(get_global_mouse_position())
	if Input.is_action_pressed("Shoot2"):
		shoot()
	
func _unhandled_input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("shoot"):
		shoot_once()

func shoot_once()->void:
	if not semiAuto.is_stopped():
		return
	var bullet := bullet_scene.instantiate() as Area2D
	bullet.global_position = muzzle.global_position
	var aim_dir:= Vector2.RIGHT.rotated(global_rotation)
	bullet.direction = aim_dir
	get_tree().current_scene.add_child(bullet)
	semiAuto.start()

func shoot()->void:
	if not auto.is_stopped():
		return
	var bullet := bullet_scene.instantiate() as Area2D
	bullet.global_position = muzzle.global_position
	var aim_dir:= Vector2.RIGHT.rotated(global_rotation)
	bullet.direction = aim_dir
	get_tree().current_scene.add_child(bullet)
	auto.start()
		
