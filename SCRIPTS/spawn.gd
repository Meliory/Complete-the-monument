class_name Spawn extends StaticBody2D
#Código de gestión de los portales

@onready var _marker := $Marker2D
@onready var _aSprite := $AnimatedSprite2D

func _ready():
	_aSprite.play("off")

#Devolver posición
func posInici() -> Vector2:
	return _marker.global_position

#Portal encendido (Varios colores)
func on(a):
	if a == 0:
		_aSprite.play("Base")
	elif a == 1:
		_aSprite.play("1")
	elif a == 2:
		_aSprite.play("2")
	elif a == 3:
		_aSprite.play("3")

#Portal apagado
func off():
	_aSprite.play("off")
