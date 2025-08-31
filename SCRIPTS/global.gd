class_name GlobalScript extends Node
#Código Global

#Todas las escenas precargadas
const ESC_TRIVIA := preload("res://SCENES/trivia.tscn")
const ESC_PUZZLE := preload("res://SCENES/puzzle.tscn")
const ESC_PARKOUR := preload("res://SCENES/parkour_2.tscn")
const ESC_PRETRIVIA := preload("res://SCENES/pre_trivia.tscn")
const ESC_MONUMENTO := preload("res://SCENES/monumento.tscn")
const ESC_BATALLA := preload("res://SCENES/batalla.tscn")
const ESC_MENU := preload("res://SCENES/menu.tscn")
const ESC_TUTORIAL := preload("res://SCENES/tutorial.tscn")

#Variables varias
var t_que:int #Trivia Pregunta
var t_vidas:int #Trivia Vidas
var _llaves:int #Llaves globales
var b_nivel:int #Batalla Nivel
var g_destr:int #Contador de generadores destruidos

#Verificación de gemas
var _rojo = false
var _azul = false
var _amarillo = false

#Niveles batalla
var b_1 = false
var b_2 = false
var b_3 = false
var b_4 = false

func _ready():
	reiniciar_juego()

func reiniciar_juego():
	_llaves = 0
	t_que = 1
	t_vidas = 5
	b_nivel = 1
	g_destr = 0
	_rojo = false
	_azul = false
	_amarillo = false
	b_1 = false
	b_2 = false
	b_3 = false
	b_4 = false

#Pregunta correcta (trivia)
func g_correcta():
	t_que += 1
	get_tree().change_scene_to_packed(ESC_TRIVIA)

#Pregunta incorrecta (trivia)
func g_incorrecta():
	t_vidas -= 1
	print("VIDAS RESTANTES: " + str(t_vidas))
	if t_vidas < 0:
		get_tree().change_scene_to_packed(ESC_PRETRIVIA)
		t_vidas = 5
		t_que = 1
	else:
		get_tree().change_scene_to_packed(ESC_TRIVIA)

#Función para el cambio de escena
func g_cambio_escena(escena):
	var escena_a_cargar
	
	match escena:
		"monumento":
			escena_a_cargar = ESC_MONUMENTO
		"parkour":
			escena_a_cargar = ESC_PARKOUR
		"pretrivia":
			escena_a_cargar = ESC_PRETRIVIA
		"trivia":
			escena_a_cargar = ESC_TRIVIA
		"puzzle":
			escena_a_cargar = ESC_PUZZLE
		"batalla":
			escena_a_cargar = ESC_BATALLA
		"tutorial":
			escena_a_cargar = ESC_TUTORIAL
		"menu":
			escena_a_cargar = ESC_MENU
	
	if escena_a_cargar != null:
		Transicion.transition()
		await Transicion.on_transition_finished
		get_tree().change_scene_to_packed(escena_a_cargar)

#Sumar llaves
func g_conseguir_llave():
	_llaves += 1

#Usar llaves
func g_usar_llave():
	_llaves -= 1

#Verificar gemas
func tiene_gemas():
	return _rojo or _azul or _amarillo 

#verificar todas las gemas
func todas_gemas():
	return _rojo and _amarillo and _azul

#verificar gema roja
func rojo():
	return _rojo 

#verificar gema azul
func azul():
	return _azul

#verificar gema amarilla
func amarillo():
	return _amarillo 

#verificar nivel batlla 1
func batalla_1():
	return b_1

#verificar nivel batlla 2
func batalla_2():
	return b_2

#verificar nivel batlla 3
func batalla_3():
	return b_3

#verificar nivel batlla 4
func batalla_4():
	return b_4

#Comprobación de generadores y avances de nivel en batalla
func sumar_generador_destruido():
	g_destr += 1
	if !b_1 and g_destr == 2:
		print("NIVEL 1 SUPERADO")
		b_1 = true
		g_destr = 0
	elif !b_2 and g_destr == 3:
		print("NIVEL 2 SUPERADO")
		b_2 = true
		g_destr = 0
	elif !b_3 and g_destr == 4:
		print("NIVEL 3 SUPERADO")
		b_3 = true
		g_destr = 0
