class_name Cofre extends Node2D
#Código que controla la animación de los cofres

@onready var _cofre := $AnimatedSprite2D
@onready var _llave := $AnimatedSprite2D2

func _ready():
	closed()

#Cerrado
func closed():
	_cofre.play("closed")
	_llave.play("on")

#Abiréndose
func open():
	_llave.play("off")
	_cofre.play("open")
	await get_tree().create_timer(1).timeout
	opened()

#Abierto
func opened():
	_cofre.play("opened")
