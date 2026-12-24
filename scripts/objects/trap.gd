class_name Trap
extends GridObject


func on_entered(mover: GridObject) -> void:
	var dog: Dog = mover as Dog
	if dog == null:
		return
	if not dog.activo or dog.fantasma != null:
		return
	dog.salir_del_cuerpo()
