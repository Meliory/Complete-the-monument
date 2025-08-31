class_name PreTrivia extends Node2D
#Código del mapa antes del trivia

@onready var _spawn := $Cp/Spawn
@onready var _pers := $Pers
@onready var _at := $Cp/Trivia
@onready var _am := $Cp/Monumento
@onready var _hud := $UI/HUD

@onready var _cofre := $Cofre

#Portales
@onready var _sportalt := $Sounds/PortalT
@onready var _sportalm := $Sounds/PortalM
@onready var _schest := $Sounds/Chest

@onready var _contllaves = get_node("/root/Global")._llaves #Contador de llaves

var _zonaCofre = false
var _cofreAbierto = false

var _trivia = false
var _mon = false

func _ready():
	respawn(_pers)

func respawn(body:Pers):
	_spawn.on(1)
	_at.on(0)
	_am.on(2)
	body.activa()
	body.velocity = Vector2.ZERO
	body.global_position = _spawn.posInici()

#Verificar zonas + Cofre
func _process(_delta:float):
	if _trivia and Input.is_action_pressed("use"): 
		_sportalt.play()
		get_node("/root/Global").g_cambio_escena("trivia")
	elif _mon and Input.is_action_pressed("use"):
		_sportalm.play()
		get_node("/root/Global").g_cambio_escena("monumento")
	elif !_cofreAbierto and _contllaves > 0 and _zonaCofre and Input.is_action_pressed("use"):
		_cofreAbierto = true
		_schest.play()
		_cofre.open()
		_contllaves -= 1
		get_node("/root/Global").g_usar_llave()
		_hud.actllaves(_contllaves)
		_hud.on(2)
		get_node("/root/Global")._rojo = true 

#Verificación de zonas
func _on_a_trivia_body_entered(_body):
	_trivia = true

func _on_a_trivia_body_exited(_body):
	_trivia = false

func _on_a_mon_body_entered(_body):
	_mon = true

func _on_a_mon_body_exited(_body):
	_mon = false

func _on_cofre_body_entered(_body):
	_zonaCofre = true

func _on_cofre_body_exited(_body):
	_zonaCofre = false
