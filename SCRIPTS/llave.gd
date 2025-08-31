class_name Llave extends Area2D
#Código que controla el objeto Llave

@onready var _aSprite := $AnimatedSprite2D

func _ready():
	on()

#On / Off --> En el suelo / Recogido
func on():
	_aSprite.play("on")

func off():
	_aSprite.play("off")
