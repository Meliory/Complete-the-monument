class_name Generador extends StaticBody2D
#Código que controla los generadores

#Cargamos la escena Slime
var slime_scene = load("res://SCENES/Slime.tscn")
var slime_instance = slime_scene.instantiate()

@onready var _bvida := $Life
@onready var _timer := $Generation
@onready var _sprite := $Slime

#Establecemos valores en la vida
var _max = 4
var _min = 0
var _daño = 1

#Color predefinido del Slime
var _color = "b"

func _ready():
	_timer.start()
	_bvida.value = _max

#Atribuimos color de Slime y la textura del generador
func color(a):
	if a == "y":
		_color = "y"
		_sprite.texture = load("res://ASSETS/textures/enemies/y.png") 
	elif a == "r":
		_color = "r"
		_sprite.texture = load("res://ASSETS/textures/enemies/r.png")
	elif a == "b":
		_color = "b"
		_sprite.texture = load("res://ASSETS/textures/enemies/b.png")
	elif a == "o":
		_color = "o"
		_sprite.texture = load("res://ASSETS/textures/enemies/o.png")
	elif a == "p":
		_color = "p"
		_sprite.texture = load("res://ASSETS/textures/enemies/p.png")

#Al recibir daño
func daño():
	_bvida.value -= _daño
	if _bvida.value == _min:
		roto()

#Al romperse
func roto():
	get_node("/root/Global").sumar_generador_destruido()
	queue_free()

#Función que gestiona la generación de Slimes
func _on_generation_timeout():
	slime_instance = slime_scene.instantiate()
	add_child(slime_instance)
	slime_instance.color(_color)
