extends Area2D

@export var speed:float = 800.0
var direction: Vector2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
	
func _physics_process(delta: float) -> void:
	position += direction * speed * delta

func _on_body_entered(body:Node2D)->void:
	if body.has_method("take_damage"):
		body.take_damage(1)
		queue_free()
