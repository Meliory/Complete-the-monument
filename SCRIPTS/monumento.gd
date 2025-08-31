class_name Monumento extends Node2D
# Código que gestiona el Monumento Principal

# Atributos de los teletransportadores
@onready var _spawn := $Cp/Spawn
@onready var _parkour := $Cp/Parkour
@onready var _trivia := $Cp/Trivia
@onready var _puzzle := $Cp/Puzzle
@onready var _batalla := $Cp/Battle

@onready var _pers := $Pers #Jugador

#Carteles
@onready var _cartel1 := $Carteles/Cartel
@onready var _cartel2 := $Carteles/Cartel2
@onready var _cartel3 := $Carteles/Cartel3
@onready var _cartel4 := $Carteles/Cartel4

#Sprites del Monumento
@onready var _c1 := $Monument/C1
@onready var _c2 := $Monument/C2
@onready var _c3 := $Monument/C3

@onready var _mov := $MovingPlatformBig #Plataforma móbil

#Sonidos
@onready var _sportalm := $Sounds/PortalM
@onready var _sportalt := $Sounds/PortalT
@onready var _sportalp := $Sounds/PortalP
@onready var _sportalpu := $Sounds/PortalPu
@onready var _sportalb := $Sounds/PortalB

#Zonas para la teletransportación
var _zonaTr = false
var _zonaPa = false
var _zonaPu = false
var _zonaBa = false
var _zonaMo = false
var _plataformaMov = false

func _ready():
	_sportalm.play()
	_spawn.on(0)
	_trivia.on(1)
	_parkour.on(2)
	_puzzle.on(3)
	_batalla.on(0)
	#Asignamos el texto a los carteles
	if get_node("/root/Global").todas_gemas():
		_cartel1.numero("m5")
	else:
		_cartel1.numero("m1")
	_cartel2.numero("m2")
	_cartel3.numero("m3")
	_cartel4.numero("m4")
	actualizar_monumento()
	respawn(_pers) 

#Verificamos que el jugador esté en la zona para hacer el tp + activar la plataforma al tener las 3 gemas
func _process(_delta):
	if _zonaPa and Input.is_action_pressed("use"):
		get_node("/root/Global").g_cambio_escena("parkour")
		_sportalp.play()
	elif _zonaPu and Input.is_action_pressed("use"):
		get_node("/root/Global").g_cambio_escena("puzzle")
		_sportalpu.play()
	elif _zonaTr and Input.is_action_pressed("use"):
		get_node("/root/Global").g_cambio_escena("pretrivia")
		_sportalt.play()
	elif _zonaBa and Input.is_action_pressed("use"):
		get_node("/root/Global").g_cambio_escena("batalla")
		_sportalb.play()
	elif !_plataformaMov and _zonaMo and get_node("/root/Global").todas_gemas():
		_plataformaMov = true
		subida()

#Activar la plataforma y parar al jugador
func subida():
	_mov.start_tween2()
	await get_tree().create_timer(7).timeout

#Actualizar las texturas del monumento
func actualizar_monumento():
	if get_node("/root/Global").tiene_gemas():
		if get_node("/root/Global").rojo():
			_c1.texture = load("res://ASSETS/textures/gems/red.png")
		if get_node("/root/Global").azul():
			_c2.texture = load("res://ASSETS/textures/gems/blue.png")
		if get_node("/root/Global").amarillo():
			_c3.texture = load("res://ASSETS/textures/gems/yellow.png")

# Generación del personaje
func respawn(body:Pers):
	body.activa()
	body.velocity = Vector2.ZERO
	body.global_position = _spawn.posInici()

#Verificaciones de zona para las teletransportaciones
func _on_a_pa_body_entered(_body):
	_zonaPa = true

func _on_a_pa_body_exited(_body):
	_zonaPa = false

func _on_a_pu_body_entered(_body):
	_zonaPu = true

func _on_a_pu_body_exited(_body):
	_zonaPu = false

func _on_a_tr_body_entered(_body):
	_zonaTr = true

func _on_a_tr_body_exited(_body):
	_zonaTr = false

func _on_area_2d_body_entered(_body):
	_zonaMo = true

func _on_a_ba_body_entered(_body):
	_zonaBa = true

func _on_a_ba_body_exited(_body):
	_zonaBa = false
