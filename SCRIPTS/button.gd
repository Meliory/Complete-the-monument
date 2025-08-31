class_name Boton extends Area2D
#Código que controla el Sprite del Botón y la animación

@onready var _aSprite := $AnimatedSprite2D

func _on_body_entered(_body):
	_aSprite.play("p")
	await get_tree().create_timer(0.5).timeout
	_aSprite.play("r")
