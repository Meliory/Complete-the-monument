class_name Batalla extends Node2D
#Código donde se controlará la batalla final

#Instanciación de los recursos
var generador_scene = load("res://SCENES/generador.tscn")
var generador_instance = generador_scene.instantiate()
var pb_scene = load("res://SCENES/moving_platform_big.tscn")
var ps_scene = load("res://SCENES/moving_platform_small.tscn")
var jefe_scene = load("res://SCENES/jefe.tscn")

#Variables varias
@onready var _spawn := $Cp/Spawn #Spawn
@onready var _final := $Cp/Final #Portal al final
@onready var _pers := $Pers #Jugador
@onready var _wallDoor := $WallDoor #Puerta móbil
@onready var _cartel1 := $Cartel #Cartel

#Sonidos
@onready var _sportal := $Sounds/Portal
@onready var _spuerta := $Sounds/Puerta

var _nivel = 1 #Gestión de niveles

#Verificación de completar niveles
var n1 = false
var n2 = false
var n3 = false
var n4 = false

#Arrays para las plataformas
var pb_instances = []
var ps_instances = []

#Verificación portal final
var _zonaF

func _ready():
	_spawn.on(0)
	_final.on(2)
	respawn(_pers)
	_cartel1.numero("b1")
	nivel()

#Gestión de niveles
func nivel():
	clear_plataformas()
	if _nivel == 1:
		generador(Vector2(216,208), "y")
		generador(Vector2(880,208), "r")
	elif _nivel == 2:
		generador(Vector2(896,64), "p")
		generador(Vector2(192,64), "b")
		generador(Vector2(554,208), "o")
		plataforma_grande(Vector2(192,80))
		plataforma_grande(Vector2(328,152))
		plataforma_grande(Vector2(760,152))
		plataforma_grande(Vector2(896,80))
	elif _nivel == 3:
		generador(Vector2(896,64), "y")
		generador(Vector2(912,-232), "b")
		generador(Vector2(192,64), "p")
		generador(Vector2(192,-232), "r")
		plataforma_grande(Vector2(192,80))
		plataforma_grande(Vector2(328,152))
		plataforma_grande(Vector2(760,152))
		plataforma_grande(Vector2(896,80))
		plataforma_movil(Vector2(552,160), Vector2(0,-350), 7)
		plataforma_pequeña(Vector2(440,-96))
		plataforma_pequeña(Vector2(320,-160))
		plataforma_pequeña(Vector2(192,-216))
		plataforma_pequeña(Vector2(664,-96))
		plataforma_pequeña(Vector2(784,-160))
		plataforma_pequeña(Vector2(912,-216))
	elif _nivel == 4:
		generar_jefe()

#Verificamos la muerte del jugador + Cambio de nivel + Portal al final
func _process(_delta):
	if _pers.muerte():
		respawn(_pers)
		_pers.reiniciar_personaje()
	if get_node("/root/Global").batalla_4() and !n4:
		n4 = true
		_nivel = 5
		victoria()
	elif get_node("/root/Global").batalla_3() and !n3:
		n3 = true
		_nivel = 4
		clear_plataformas()
		generar_jefe()
	elif get_node("/root/Global").batalla_2() and !n2:
		n2 = true
		_nivel = 3
		clear_plataformas()
		nivel()
	elif get_node("/root/Global").batalla_1() and !n1:
		n1 = true
		_nivel = 2
		clear_plataformas()
		nivel()
	if _zonaF and Input.is_action_pressed("use"):
		get_node("/root/Global").g_cambio_escena("menu")
		get_node("/root/Global").reiniciar_juego()
		_sportal.play()

#Abrimos puerta al ganar
func victoria():
	_spuerta.play()
	await get_tree().create_timer(3).timeout
	_wallDoor.start_tween()

#Método que controla la generación de los generadores
func generador(v:Vector2, i):
	generador_instance = generador_scene.instantiate()
	generador_instance.position = v
	add_child(generador_instance)
	generador_instance.color(i)

#Método que controla la generación de las plataformas grandes
func plataforma_grande(v:Vector2):
	var instance = pb_scene.instantiate()
	instance.position = v
	add_child(instance)
	pb_instances.append(instance)

#Método que controla la generación de las plataformas pequeñas
func plataforma_pequeña(v:Vector2):
	var instance = ps_scene.instantiate()
	instance.position = v
	add_child(instance)
	ps_instances.append(instance)

#Método que controla la generación de las plataformas móbiles
func plataforma_movil(v:Vector2, o:Vector2, i):
	var instance = pb_scene.instantiate()
	instance.position = v
	add_child(instance)
	instance.start_tween(o, i)
	pb_instances.append(instance)

#Método que controla la generación del jefe
func generar_jefe():
	var jefe_instance = jefe_scene.instantiate()
	jefe_instance.position = Vector2(856,208)
	add_child(jefe_instance)

#(Re)Generación del personaje
func respawn(body:Pers):
	body.reiniciar_personaje()
	body.velocity = Vector2.ZERO
	body.global_position = _spawn.posInici()

#Limpiar plataformas
func clear_plataformas():
	for instance in pb_instances:
		instance.queue_free()
	for instance in ps_instances:
		instance.queue_free()
	pb_instances.clear()
	ps_instances.clear()

#Verificación de la zona Final
func _on_af_body_entered(_body):
	_zonaF = true

func _on_af_body_exited(_body):
	_zonaF = false
