class_name LightSimon extends StaticBody2D
#Código que controla las luces del Simon Dice del Puzzle 2

@onready var _aSprite := $AnimatedSprite2D

func _ready():
	_aSprite.play("r_off")

#Pasar por parámetro el color
func on(a):
	if a == 1:
		_aSprite.play("r_on")
	elif a == 2:
		_aSprite.play("y_on")
	elif a == 3:
		_aSprite.play("g_on")
	elif a == 4:
		_aSprite.play("b_on")

func off(a):
	if a == 1:
		_aSprite.play("r_off")
	elif a == 2:
		_aSprite.play("y_off")
	elif a == 3:
		_aSprite.play("g_off")
	elif a == 4:
		_aSprite.play("b_off")
