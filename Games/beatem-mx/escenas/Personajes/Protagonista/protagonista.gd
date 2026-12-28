extends CharacterBody2D
var _speed:=100.0
enum Sprite_Side {izquierda,derecha}
var _side:Sprite_Side = Sprite_Side.derecha
@onready var anim: AnimatedSprite2D = $AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	_move(delta)

func _move(delta:float):
	var dir:= Input.get_vector("izquierda","derecha","arriba","abajo")
	if dir:
		anim.play("walk")
		if dir.x<0:
			_side = Sprite_Side.izquierda
		elif dir.x>0:
			_side = Sprite_Side.derecha
	else:
		anim.play("idle")
	if _side == Sprite_Side.izquierda:
		anim.flip_h=true
	else:
		anim.flip_h = false
	position += dir * _speed * delta
	move_and_slide()
	
