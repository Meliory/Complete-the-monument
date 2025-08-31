class_name MovingPlatfSmall extends Node2D
#Código para gestionar las plataformas móbiles pequeñas

@onready var _an := $AnimatableBody2D

#Movimiento normal
func start_tween(offset, time):
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "position", offset, time / 2)
	tween.tween_property(_an, "position", Vector2(0,0) , time / 2) 
