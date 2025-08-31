class_name Tutorial extends Node2D
#Código que gestiona el tutorial

@onready var _spawn := $Cp/Spawn
@onready var _pers := $Pers

@onready var _menu := $Cp/Menu
@onready var _monumento := $Cp/Juego

#Carteles
@onready var _cartel1 := $Carteles/Cartel
@onready var _cartel2 := $Carteles/Cartel2

#Sonidos
@onready var _sportal = $Sounds/Portal

var _zonaM = false
var _zonaJ = false

func _ready():
	_sportal.play()
	_spawn.on(2)
	_monumento.on(0)
	_menu.on(3)
	_cartel1.numero("t1")
	_cartel2.numero("t2")
	respawn(_pers)

#Verficación muerte + Portales
func _process(_delta):
	if _pers.muerte():
		respawn(_pers)
		_pers.reiniciar_personaje()
	elif _zonaM and Input.is_action_pressed("use"):
		_sportal.play()
		get_node("/root/Global").g_cambio_escena("menu")
	elif _zonaJ and Input.is_action_pressed("use"):
		_sportal.play()
		get_node("/root/Global").g_cambio_escena("monumento")

func respawn(body:Pers):
	body.activa()
	body.velocity = Vector2.ZERO
	body.global_position = _spawn.posInici()

#Verificación de zonas
func _on_aj_body_entered(_body):
	_zonaJ = true

func _on_aj_body_exited(_body):
	_zonaJ = false

func _on_am_body_entered(_body):
	_zonaM = true

func _on_am_body_exited(_body):
	_zonaM = false
