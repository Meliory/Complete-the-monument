class_name MovingPlatfBig extends Node2D
#Codigo que gestiona las plataformas móbiles grandes

@onready var _an := $AnimatableBody2D

#Movimiento normal 
func start_tween(offset, time):
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "position", offset, time / 2)
	tween.tween_property(_an, "position", Vector2(0,0) , time / 2) 

#Movimiento del Monumentomv
func start_tween2():
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "position", Vector2(0,-386), 6)
	tween.tween_property(_an, "position", Vector2(0,-386), 5)
	tween.tween_property(_an, "position", Vector2(0,0) ,6) 
	tween.tween_property(_an, "position", Vector2(0,0) ,3) 
