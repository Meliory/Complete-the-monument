class_name HUD extends Control
#Código del hud

#Variables varias
@onready var _llaves := $Llaves
@onready var _blue := $Blue
@onready var _red := $Red
@onready var _yellow := $Yellow
@onready var _ll = get_node("/root/Global")._llaves 


func _ready():
	_llaves.text = "x " + str(_ll)
	actgemas()

#Al conseguir gemas, las dibujamos
func actgemas():
	if get_node("/root/Global").azul():
		_blue.texture = load("res://ASSETS/textures/gems/blue.png")
	if get_node("/root/Global").rojo():
		_red.texture = load("res://ASSETS/textures/gems/red.png")
	if get_node("/root/Global").amarillo():
		_yellow.texture = load("res://ASSETS/textures/gems/yellow.png")

#Al conseguir llaves
func actllaves(i:int):
	_llaves.text = "x " + str(i)

#Activar texturas 
func on(i):
	if i == 1:
		_blue.texture = load("res://ASSETS/textures/gems/blue.png")
	elif i == 2:
		_red.texture = load("res://ASSETS/textures/gems/red.png")
	elif i == 3:
		_yellow.texture = load("res://ASSETS/textures/gems/yellow.png")
