class_name WallDoor extends Node2D
#Código que gestiona la puerta móbil (pared falsa)

@onready var _an := $AnimatableBody2D

#Movimiento normal
func start_tween():
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "rotation", -PI/2, 10)
