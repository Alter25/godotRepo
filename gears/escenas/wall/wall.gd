extends StaticBody2D

@export var vida := 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("walls")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
func take_damage(damage:int):
	vida-=damage
	if vida <= 0:
		queue_free()
