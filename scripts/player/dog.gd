class_name Dog
extends AnimatedGridMover

const FADE_TIME: float = 0.2
const ESCENA_FANTASMA := preload("res://game/ghost.tscn")

var fantasma: AnimatedGridMover = null

func salir_del_cuerpo() -> void:
	if not activo or fantasma != null or board == null:
		return
	activo = false
	await wait_until_still()
	_poner_en_reposo(facing)

	var nuevo_fantasma := ESCENA_FANTASMA.instantiate() as AnimatedGridMover
	nuevo_fantasma.facing = facing
	fantasma = nuevo_fantasma
	board.add_object(fantasma, cell)
	fantasma.sincronizar_facing(facing)
	fantasma.activo = true
	fantasma._step_timer = FADE_TIME
	fantasma.modulate.a = 0.0
	fantasma.create_tween().tween_property(fantasma, "modulate:a", 1.0, FADE_TIME)


func volver_al_cuerpo() -> void:
	if fantasma == null:
		return
	var soul := fantasma
	fantasma = null
	soul.activo = false
	board.release_object(soul)
	await soul.wait_until_still()
	await soul.wait_until_still()
	var fade: Tween = soul.create_tween()
	fade.tween_property(soul, "modulate:a", 0.0, FADE_TIME)
	await fade.finished
	soul.queue_free()

	activo = true
	_step_timer = 0.0
	_reiniciar_input()
	sincronizar_facing(facing)

func on_entered(mover: GridObject) -> void:
	if mover == fantasma:
		volver_al_cuerpo()
