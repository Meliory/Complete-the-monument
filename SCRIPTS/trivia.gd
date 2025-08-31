class_name Trivia extends Node2D
#Código que gestiona el Trivia

#Portales
@onready var _spawn := $Op/Spawn
@onready var _death := $Op/Death
@onready var _a := $Op/A
@onready var _b := $Op/B
@onready var _c := $Op/C
@onready var _pretrivia := $Op/PreTrivia

@onready var _pers := $Pers

#Texto de las preguntas y respuestas
@onready var _tque := $Text/Que
@onready var _tC := $Text/C
@onready var _tB := $Text/B
@onready var _tA := $Text/A

@onready var pregunta = get_node("/root/Global").t_que #Número de pregunta

@onready var _WallDoor := $WallDoor
@onready var _llave := $Llave

#Sonidos
@onready var _sportal := $Sounds/Portal
@onready var _sportala := $Sounds/PortalA
@onready var _sportalb := $Sounds/PortalB
@onready var _sportalc := $Sounds/PortalC
@onready var _skey := $Sounds/Key
@onready var _spuerta := $Sounds/Puerta

var _llaveRecogida = false

@onready var _contllaves = get_node("/root/Global")._llaves #Contador de llaves

@onready var _hud:= $UI/HUD

# Zonas y Respuestas correctas
var _zonaA = false
var _zonaB = false
var _zonaC = false
var _zonaPretrivia = false
var _ACorrecta = false
var _BCorrecta = false
var _CCorrecta = false

func _ready():
	_spawn.on(0)
	_a.on(1)
	_b.on(2)
	_c.on(3)
	_pretrivia.on(1)
	cargar_pregunta()
	respawn(_pers, false) # punt inicial del personatge 

#Abrir la puerta
func abrir_puerta_final():
	_spuerta.play()
	await get_tree().create_timer(3).timeout
	_WallDoor.start_tween()

#Poner pregunta y respuestas y decir qué respuesta es la buena
func cargar_pregunta():
	var respuesta = 0
	if pregunta == 1:
		_tque.text = "1. ¿Cuál es el videojuego más vendido?"
		_tA.text = "a) Minecraft"
		_tB.text = "b) Super Mario"
		_tC.text = "c) GTA"
		respuesta = 1
	elif pregunta == 2:
		_tque.text = "2. ¿Qué compañía lanzó y diseñó Pacman?"
		_tA.text = "a) Nintendo"
		_tB.text = "b) Sony"
		_tC.text = "c) Namco"
		respuesta = 3
	elif pregunta == 3:
		_tque.text = "3. ¿Cuál fue el primer videojuego comercializado?"
		_tA.text = "a) Plantas VS Zombies"
		_tB.text = "b) Tetris"
		_tC.text = "c) PONG"
		respuesta = 3
	elif pregunta == 4:
		_tque.text = "4. ¿Qué videojuego involucra a un gorila lanzando barriles?"
		_tA.text = "a) King Kong"
		_tB.text = "b) Donkey Kong"
		_tC.text = "c) Pac Man"
		respuesta = 2
	elif pregunta == 5:
		_tque.text = "5. ¿Cuál es el primer enemigo que te enfrentas en Super Mario?"
		_tA.text = "a) Drogo"
		_tB.text = "b) Jowser"
		_tC.text = "c) Bowser"
		respuesta = 3
	elif pregunta == 6:
		_tque.text = "6. ¿Que instrumento suele utilizar Link en The Legend of Zelda?"
		_tA.text = "a) Ocarina"
		_tB.text = "b) Banjo"
		_tC.text = "c) Flauta"
		respuesta = 1
	elif pregunta == 7:
		_tque.text = "7. ¿Cómo se llama el hermano de Mario Bros?"
		_tA.text = "a) Luigi"
		_tB.text = "b) Toad"
		_tC.text = "c) Yoshi"
		respuesta = 1
	elif pregunta == 8:
		_tque.text = "8. ¿Qué consola pertenece a Sony?"
		_tA.text = "a) Nintendo Switch"
		_tB.text = "b) Xbox"
		_tC.text = "c) PlayStation"
		respuesta = 3
	elif pregunta == 9:
		_tque.text = "9. ¿En qué juego debes vigilar a animales animatrónicos?"
		_tA.text = "a) Funkin' Night Friday"
		_tB.text = "b) Five Nights at Freddy"
		_tC.text = "c) Genshin Impact"
		respuesta = 2
	elif pregunta == 10:
		_tque.text = "10. ¿Qué consola introdujo la pantalla táctil en los videojuegos?"
		_tA.text = "a) Nintendo DS"
		_tB.text = "b) Wii U"
		_tC.text = "c) Xbox"
		respuesta = 1
	elif pregunta == 11:
		_tque.text = "11. ¿Qué consola introdujo los controles inalámbricos en los videojuegos?"
		_tA.text = "a) Gameboy color"
		_tB.text = "b) Nintendo GameCube"
		_tC.text = "c) Atari 2000"
		respuesta = 2
	elif pregunta == 12:
		_tque.text = "12. ¿Qué significan las siglas NPC?"
		_tA.text = "a) Non Playable Character"
		_tB.text = "b) Not Pointer Counter"
		_tC.text = "c) Not Playable Car"
		respuesta = 1
	elif pregunta == 13:
		_tque.text = "13. ¿De qué color era el pájaro que explotaba en Angry Birds?"
		_tA.text = "a) Amarillo"
		_tB.text = "b) Rojo"
		_tC.text = "c) Negro"
		respuesta = 3
	elif pregunta == 14:
		_tque.text = "14. ¿Cuántos años cumple Minecraft en 2024?"
		_tA.text = "a) 10"
		_tB.text = "b) 15"
		_tC.text = "c) 20"
		respuesta = 2
	elif pregunta == 15:
		_tque.text = "15. ¿Fue sencillo...?"
		_tA.text = "a) Sí"
		_tB.text = "b) Sí"
		_tC.text = "c) Sí"
		respuesta = 4
	cargar_puertas(respuesta)

#Atribumos las respuestas con los portales
func cargar_puertas(respuesta):
	_ACorrecta = false
	_BCorrecta = false
	_CCorrecta = false
	if respuesta == 1:
		_ACorrecta = true
	elif respuesta == 2:
		_BCorrecta = true
	elif respuesta == 3:
		_CCorrecta = true
	elif respuesta == 4:
		_ACorrecta = true
		_BCorrecta = true
		_CCorrecta = true

func respawn(body:Pers, death):
	body.activa()
	body.velocity = Vector2.ZERO
	if death:
		body.global_position = _death.posInici()
	else:
		body.global_position = _spawn.posInici()

#Verificación de a qué portal entra + Viajar a Pretrivia
func _process(_delta:float):
	if _zonaA and Input.is_action_pressed("use"): 
		if _ACorrecta:
			if pregunta == 15:
				abrir_puerta_final()
			else:
				_sportala.play()
				await get_tree().create_timer(0.3).timeout
				get_node("/root/Global").g_correcta()
		else:
			respawn(_pers, true)
			_sportal.play()
		_zonaA = false
	elif _zonaB and Input.is_action_pressed("use"): 
		if _BCorrecta:
			if pregunta == 15:
				abrir_puerta_final()
			else:
				_sportalb.play()
				await get_tree().create_timer(0.3).timeout
				get_node("/root/Global").g_correcta()
		else:
			respawn(_pers, true)
			_sportal.play()
		_zonaB = false
	elif _zonaC and Input.is_action_pressed("use"): 
		if _CCorrecta:
			if pregunta == 15:
				abrir_puerta_final()
			else:
				_sportalc.play()
				await get_tree().create_timer(0.3).timeout
				get_node("/root/Global").g_correcta()
		else:
			respawn(_pers, true)
			_sportalb.play()
		_zonaC = false
	elif _zonaPretrivia and Input.is_action_pressed("use"):
		_sportal.play()
		get_node("/root/Global").g_cambio_escena("pretrivia")

#Verificación de zonas
func _on_a_a_body_entered(_body):
	_zonaA = true

func _on_a_a_body_exited(_body):
	_zonaA = false

func _on_a_b_body_entered(_body):
	_zonaB = true

func _on_a_b_body_exited(_body):
	_zonaB = false

func _on_a_c_body_entered(_body):
	_zonaC = true

func _on_a_c_body_exited(_body):
	_zonaC = false

#Respuesta incorrecta (cae al "vacío")
func _on_death_2_body_entered(_body):
	get_node("/root/Global").g_incorrecta()

func _on_ap_body_entered(_body):
	_zonaPretrivia = true

func _on_ap_body_exited(_body):
	_zonaPretrivia = false

#Llave
func _on_llave_body_entered(_body):
	if !_llaveRecogida:
		_llaveRecogida = true
		_contllaves += 1
		_skey.play()
		get_node("/root/Global").g_conseguir_llave()
		_llave.off()
		_hud.actllaves(_contllaves)
