class_name Wind
extends GridObject

@export var push_dir: Vector2i = Vector2i.RIGHT
@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

func _ready() -> void:
	choose_animation()

func choose_animation() -> void:
	if push_dir.x != 0:
		sprite.play("horizontal") 
		sprite.flip_h = push_dir.x < 0
		sprite.flip_v = false
		
	elif push_dir.y != 0:
		sprite.play("vertical") # Pon el nombre exacto de tu animación vertical
		sprite.flip_v = push_dir.y > 0
		sprite.flip_h = false

func on_entered(mover: GridObject) -> void:
	if mover.is_soul and board != null:
		call_deferred("push_soul", mover)

func push_soul(mover: GridObject) -> void:
	if board != null and board.has_object(mover):
		board.try_move(mover, push_dir)
