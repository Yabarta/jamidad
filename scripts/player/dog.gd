class_name Dog
extends AnimatedGridMover

const ESCENA_FANTASMA := preload("res://game/ghost.tscn")

var fantasma: AnimatedGridMover = null

func salir_del_cuerpo() -> void:
	if not activo or fantasma != null or board == null:
		return
	activo = false
	_poner_en_reposo(facing)

	var nuevo_fantasma := ESCENA_FANTASMA.instantiate() as AnimatedGridMover
	nuevo_fantasma.facing = facing
	fantasma = nuevo_fantasma
	board.add_object(fantasma, cell)
	fantasma.sincronizar_facing(facing)
	fantasma.activo = true
	fantasma._step_timer = fantasma.step_cooldown

func volver_al_cuerpo() -> void:
	if fantasma == null:
		return
	var soul := fantasma
	fantasma = null
	if soul._tween != null and soul._tween.is_running():
		soul._tween.kill()
	if board != null:
		board.remove_object(soul)
	else:
		soul.queue_free()

	activo = true
	_step_timer = step_cooldown
	_reiniciar_input()
	sincronizar_facing(facing)

func on_entered(mover: GridObject) -> void:
	if mover == fantasma:
		volver_al_cuerpo()
