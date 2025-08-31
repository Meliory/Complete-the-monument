class_name LightNormal extends StaticBody2D
#Código que controla las Luces del Puzzle 1lighjt

@onready var _aSprite := $AnimatedSprite2D

func _ready():
	_aSprite.play("n_off")

func on():
	_aSprite.play("n_on")

func off():
	_aSprite.play("n_off")
