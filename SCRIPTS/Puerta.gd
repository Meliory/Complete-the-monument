class_name Puerta extends Node2D
# Código de gestión de la puerta

@onready var _aSprite := $AnimatedSprite2D
@onready var _an := $AnimatableBody2D

#Puerta cerrada
func rojo():
	_aSprite.play("r")
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "position", Vector2(32,0), 5 )

#Puerta abierta
func verde():
	_aSprite.play("g")
	var tween = get_tree().create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_loops().set_parallel(false)
	tween.tween_property(_an, "position", Vector2(32,-100), 5 )
