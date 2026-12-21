extends Area2D

func _ready() -> void:
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
	if body.has_method("salir_del_cuerpo"):
		# Diferido para evitar "Can't change this state while flushing queries".
		body.call_deferred("salir_del_cuerpo")
