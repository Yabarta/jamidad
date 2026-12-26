class_name FireEffect
extends ElementEffect


func on_bump(wood: Wood, other: GridObject) -> void:
	var other_wood: Wood = other as Wood
	if other_wood != null:
		wood.board.remove_object(other_wood)
		Sounds.wood_break.play()
