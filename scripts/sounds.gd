extends Node
## Efectos de sonido. Es un autoload para que sigan sonando aunque
## el objeto que los provoca desaparezca del tablero.

@onready var wood_step: AudioStreamPlayer = $WoodStep
@onready var power_pickup: AudioStreamPlayer = $PowerPickup
@onready var wood_break: AudioStreamPlayer = $WoodBreak
@onready var zap: AudioStreamPlayer = $Zap
