extends CharacterBody2D

@export var animacion:AnimatedSprite2D
@onready var weapon_pivot:Node2D = $Gun
@onready var muzzle:Marker2D = $Gun/GunCross

var _velocidad: float = 100.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	look_at(get_global_mouse_position())
	var _direccion:= Input.get_vector("izquierda","derecha","arriba","abajo")
	position += _direccion * _velocidad * delta
	if _direccion.x != 0.0 or _direccion.y != 0.0:
		animacion.play("walk")
	else:
		animacion.play("idle")
		
	move_and_slide()
func _gun_aim():
	weapon_pivot.look_at(get_global_mouse_position())
