class_name Puzzle extends Node2D
#Código de gestión del Puzzle


@onready var _spawn := $Spawn
@onready var _mon := $Mon

@onready var _pers := $Pers
@onready var _hud:= $UI/HUD

#Puertas
@onready var _puerta1 := $Puertas/Puerta
@onready var _puerta2 := $Puertas/Puerta2
@onready var _puerta3 := $Puertas/Puerta3

#Carteles
@onready var _cartel1 := $Carteles/Cartel
@onready var _cartel2 := $Carteles/Cartel2
@onready var _cartel3 := $Carteles/Cartel3

@onready var _cofre := $Cofre
@onready var _llave := $Llave

@onready var _contllaves = get_node("/root/Global")._llaves #Contador de llaves

var _zonaMon = false
var _zonaCofre = false
var _cofreAbierto = false
var _llaveRecogida = false

#Sonidos
@onready var _sportal := $Sounds/Portal
@onready var _skey := $Sounds/Key
@onready var _schest := $Sounds/Chest
@onready var _spuerta1 := $Sounds/Puerta1
@onready var _spuerta2 := $Sounds/Puerta2
@onready var _spuerta3 := $Sounds/Puerta3

# VARIABLES PUZZLE 1
#Luces
@onready var _l1 := $Lights/Normal/lightnormal
@onready var _l2 := $Lights/Normal/lightnormal2
@onready var _l3 := $Lights/Normal/lightnormal3
@onready var _l4 := $Lights/Normal/lightnormal4
@onready var _l5 := $Lights/Normal/lightnormal5
@onready var _l6 := $Lights/Normal/lightnormal6
@onready var _l7 := $Lights/Normal/lightnormal7

#Botones
@onready var _a1 := $Buttons/Normal/A1
@onready var _a2 := $Buttons/Normal/A2
@onready var _a3 := $Buttons/Normal/A3
@onready var _a4 := $Buttons/Normal/A4
@onready var _a5 := $Buttons/Normal/A5
@onready var _a6 := $Buttons/Normal/A6
@onready var _a7 := $Buttons/Normal/A7

var _luces:=[] #Verificación de luces
var _pactivo1 = true #Nivel activo

#VARIABLES PUZZLE 2
#Luces
@onready var _lr := $Lights/Simon/LR
@onready var _ly := $Lights/Simon/LY
@onready var _lg := $Lights/Simon/LG
@onready var _lb := $Lights/Simon/LB

var _simon = false #Juego activo
var _entrarcolores = false #Si el jugador puede entrar los colores
var _turnoAct = 1 #Turno actual
var _tiempomostrar = 2 #Tiempo de mostrar el color
var _tiempoocultar = 0.5 #Tiempo de ocultar el color
var _coloresseleccionado:= [] #Para verificar los colores entrados
var _listacolores = [ #Secuencias de colores
	["Y"],
	["Y", "G"],
	["Y", "G", "G"],
	["Y", "G", "G", "B"],
	["Y", "G", "G", "B", "R"],
	["Y", "G", "G", "B", "R", "Y"],
	["Y", "G", "G", "B", "R", "Y", "Y"],
	["Y", "G", "G", "B", "R", "Y", "Y", "G"],
	["Y", "G", "G", "B", "R", "Y", "Y", "G", "Y"],
	["Y", "G", "G", "B", "R", "Y", "Y", "G", "Y", "R"]
]

#VARIABLES PUZZLE 3
var _pagina = 1
var _codigo = [" ", " ", " "]
var _codigobueno = [0, 4, 2]
var _pos = 0
var _entrarnumeros = true
var _num_imagenes := []
var _cnum_imagenes := []

#Sprites para los números
@onready var _dC := $Num/C
@onready var _dD := $Num/D
@onready var _dU := $Num/U

#Instrucciones (Pistas)
@onready var _t := $CTC/Text
@onready var _tC := $CTC/C
@onready var _tD := $CTC/D
@onready var _tU := $CTC/U

#Botones
@onready var _bAn0 := $Buttons/CTC/AN0
@onready var _bAn1 := $Buttons/CTC/AN1
@onready var _bAn2 := $Buttons/CTC/AN2
@onready var _bAn3 := $Buttons/CTC/AN3
@onready var _bAn4 := $Buttons/CTC/AN4
@onready var _bAn5 := $Buttons/CTC/AN5
@onready var _bAn6 := $Buttons/CTC/AN6
@onready var _bAn7 := $Buttons/CTC/AN7
@onready var _bAn8 := $Buttons/CTC/AN8
@onready var _bAn9 := $Buttons/CTC/AN9

func _ready():
	for i in range(8): #Array para saber los estados de las luces
		if i == 2 or i == 6:
			_luces.append(true)
		else: 
			_luces.append(false)
	_spawn.on(3)
	_mon.on(0)
	#las activamos/desactivamos
	_l1.off()
	_l2.on()
	_l3.off()
	_l4.off()
	_l5.off()
	_l6.on()
	_l7.off()
	#atribuimos colores al simon dice
	_lr.off(1)
	_ly.off(2)
	_lg.off(3)
	_lb.off(4)
	
	_cartel1.numero("pu1")
	_cartel2.numero("pu2")
	_cartel3.numero("pu3")
	
	#atribuimos conexión botones + detección
	_a1.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(1))
	_a2.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(2))
	_a3.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(3))
	_a4.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(4))
	_a5.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(5))
	_a6.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(6))
	_a7.connect("body_entered", Callable(self, "_on_NORMAL_body_entered").bind(7))
	
	_bAn0.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(0))
	_bAn1.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(1))
	_bAn2.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(2))
	_bAn3.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(3))
	_bAn4.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(4))
	_bAn5.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(5))
	_bAn6.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(6))
	_bAn7.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(7))
	_bAn8.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(8))
	_bAn9.connect("body_entered", Callable(self, "_on_CTC_body_entered").bind(9))
	
	#imágenes pre-guardadas para introducir el código
	for i in range(0,10):
		var nom_f = str("res://ASSETS/textures/numbers/",i,".png")
		var nom_f2 = str("res://ASSETS/textures/numbers/c",i,".png")
		var imagen = load(nom_f)
		var imagen2 = load(nom_f2)
		_num_imagenes.append(imagen)
		_cnum_imagenes.append(imagen2)
	
	mostrar_texto()
	
	respawn(_pers) 

#Verificación portal final + Cofre
func _process(_delta):
	if _zonaMon and Input.is_action_pressed("use"):
		_sportal.play()
		get_node("/root/Global").g_cambio_escena("monumento")
	elif !_cofreAbierto and _contllaves > 0 and _zonaCofre and Input.is_action_pressed("use"):
		_cofreAbierto = true
		_schest.play()
		_cofre.open()
		_contllaves -= 1
		get_node("/root/Global").g_usar_llave()
		_hud.actllaves(_contllaves)
		_hud.on(3)
		get_node("/root/Global")._amarillo = true 


func respawn(body:Pers):
	body.activa()
	body.velocity = Vector2.ZERO
	body.global_position = _spawn.posInici()

#Verificación de Zonas
func _on_a_mon_body_entered(_body):
	_zonaMon = true

func _on_a_mon_body_exited(_body):
	_zonaMon = false

func _on_cofre_body_entered(_body):
	_zonaCofre = true

func _on_cofre_body_exited(_body):
	_zonaCofre = false

#Recoger llave
func _on_llave_body_entered(_body):
	if !_llaveRecogida:
		_llaveRecogida = true
		_contllaves += 1
		_skey.play()
		get_node("/root/Global").g_conseguir_llave()
		_llave.off()
		_hud.actllaves(_contllaves)

#PUZZLE 1 - LUCES NORMALES

#Encender / Apagar luz actual + la de los lados
func luces(i):
	_luces[i] = !_luces[i]
	encender_apagar(i)
	if i > 1:
		_luces[i-1] = !_luces[i-1]
		encender_apagar(i-1)
	if i < 7:
		_luces[i+1] = !_luces[i+1]
		encender_apagar(i+1)
	victoria()

#Verificación de victoria
func victoria():
	var i = 1
	var _victoria = true
	while i <= 7 and _victoria:
		if !_luces[i]:
			_victoria = false
		i = i + 1
	if _victoria:
		_puerta1.verde()
		_spuerta1.play()
		_pactivo1 = false

#Encender / Apagar luces
func encender_apagar(i):
	if i == 1:
		if _luces[i]:
			_l1.on()
		else:
			_l1.off()
	elif i == 2:
		if _luces[i]:
			_l2.on()
		else:
			_l2.off()
	elif i == 3:
		if _luces[i]:
			_l3.on()
		else:
			_l3.off()
	elif i == 4:
		if _luces[i]:
			_l4.on()
		else:
			_l4.off()
	elif i == 5:
		if _luces[i]:
			_l5.on()
		else:
			_l5.off()
	elif i == 6:
		if _luces[i]:
			_l6.on()
		else:
			_l6.off()
	elif i == 7:
		if _luces[i]:
			_l7.on()
		else:
			_l7.off()

#Botones
func _on_NORMAL_body_entered(_body, i):
	if _pactivo1:
		luces(i)


#PUZZLE 2 - SIMON DICE

#Iniciar el minijuego
func _on_simon_body_entered(_body):
	if !_simon:
		reiniciar_juego(true)
	_simon = true

#Verificación de secuencia
func verificar_secuencia():
	var secuencia_correcta = _listacolores[_turnoAct-1]
	for i in range(len(_coloresseleccionado)):
		if _coloresseleccionado[i] != secuencia_correcta[i]:
			reiniciar_juego(true)
			return
	if len(_coloresseleccionado) == len(secuencia_correcta):
		avanzar_turno()

#Avanzar turnos --> tiempos más pequeños + Victoria
func avanzar_turno():
	_turnoAct += 1
	_tiempomostrar -= 0.15
	_tiempoocultar -= 0.05
	if _turnoAct < len(_listacolores):
		reiniciar_juego(false)
	else:
		_spuerta2.play()
		_puerta2.verde()

#Fallo
func reiniciar_juego(r):
	_coloresseleccionado = []
	if r:
		_turnoAct = 1
		_tiempomostrar = 2
		_tiempoocultar = 0.5
	_entrarcolores = false
	mostrarluces()

#Mostrar las luces
func mostrarluces():
	_entrarcolores = false
	for i in range(_turnoAct+1):
		if i == 1:
			await get_tree().create_timer(0.3).timeout
			_ly.on(2)
			await get_tree().create_timer(_tiempomostrar).timeout
			_ly.off(2)
		elif i == 2:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lg.on(3)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lg.off(3)
		elif i == 3:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lg.on(3)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lg.off(3)
		elif i == 4:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lb.on(4)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lb.off(4)
		elif i == 5:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lr.on(1)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lr.off(1)
		elif i == 6:
			await get_tree().create_timer(_tiempoocultar).timeout
			_ly.on(2)
			await get_tree().create_timer(_tiempomostrar).timeout
			_ly.off(2)
		elif i == 7:
			await get_tree().create_timer(_tiempoocultar).timeout
			_ly.on(2)
			await get_tree().create_timer(_tiempomostrar).timeout
			_ly.off(2)
		elif i == 8:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lg.on(3)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lg.off(3)
		elif i == 9:
			await get_tree().create_timer(_tiempoocultar).timeout
			_ly.on(2)
			await get_tree().create_timer(_tiempomostrar).timeout
			_ly.off(2)
		elif i == 10:
			await get_tree().create_timer(_tiempoocultar).timeout
			_lr.on(1)
			await get_tree().create_timer(_tiempomostrar).timeout
			_lr.off(1)
	await get_tree().create_timer(0.5).timeout
	_entrarcolores = true

#Pulsar botón rojo
func _on_ar_body_entered(_body):
	if _entrarcolores: 
		_lr.on(1)
		await get_tree().create_timer(1).timeout
		_lr.off(1)
		_coloresseleccionado.append("R")
		verificar_secuencia()

#Pulsar botón amarillo
func _on_ay_body_entered(_body):
	if _entrarcolores:
		_ly.on(2)
		await get_tree().create_timer(1).timeout
		_ly.off(2)
		_coloresseleccionado.append("Y")
		verificar_secuencia()

#Pulsar botón verde
func _on_ag_body_entered(_body):
	if _entrarcolores: 
		_lg.on(3)
		await get_tree().create_timer(1).timeout
		_lg.off(3)
		_coloresseleccionado.append("G")
		verificar_secuencia()

#Pulsar botón azul
func _on_ab_body_entered(_body):
	if _entrarcolores:
		_lb.on(4)
		await get_tree().create_timer(1).timeout
		_lb.off(4)
		_coloresseleccionado.append("B")
		verificar_secuencia()

#Mostrar de vuelta la secuencia
func _on_rep_body_entered(_body):
	mostrarluces()

# PUZZLE 3 - CRACK THE CODE

#Mostrar pistas pantalla
func mostrar_texto():
	if _pagina == 1:
		_t.text = "1 dígito correcto y colocado en su lugar"
		_tC.texture = _cnum_imagenes[6]
		_tD.texture = _cnum_imagenes[8]
		_tU.texture = _cnum_imagenes[2]
	elif _pagina == 2:
		_t.text = "1 dígito correcto pero mal colocado"
		_tC.texture = _cnum_imagenes[6]
		_tD.texture = _cnum_imagenes[1]
		_tU.texture = _cnum_imagenes[4]
	elif _pagina == 3:
		_t.text = "2 dígitos correctos pero mal colocados"
		_tC.texture = _cnum_imagenes[2]
		_tD.texture = _cnum_imagenes[0]
		_tU.texture = _cnum_imagenes[6]
	elif _pagina == 4:
		_t.text = "Ningún dígito es correcto"
		_tC.texture = _cnum_imagenes[7]
		_tD.texture = _cnum_imagenes[3]
		_tU.texture = _cnum_imagenes[8]
	elif _pagina == 5:
		_t.text = "1 dígito correcto pero mal colocado"
		_tC.texture = _cnum_imagenes[7]
		_tD.texture = _cnum_imagenes[8]
		_tU.texture = _cnum_imagenes[0]

#Página derecha
func _on_a_right_body_entered(_body):
	if _pagina < 5:
		_pagina += 1
	mostrar_texto()

#Página izquierda
func _on_a_left_body_entered(_body):
	if _pagina > 1:
		_pagina -= 1
	mostrar_texto()

#Escribir el código
func _on_CTC_body_entered(_body, i):
	if _entrarnumeros and _pos < 3:
		_codigo[_pos] = i
		if _pos == 0:
			_dC.texture = _num_imagenes[i]
		elif _pos == 1:
			_dD.texture = _num_imagenes[i]
		else:
			_dU.texture = _num_imagenes[i]
		_pos += 1

#Reiniciar código
func loseCTC():
	_pos = 0
	var im = load("res://ASSETS/textures/numbers/empty.png")
	_dC.texture = im
	_dD.texture = im
	_dU.texture = im

#Botón borrar código
func _on_an_body_entered(_body):
	if _entrarnumeros:
		loseCTC()

#Verificación código 
func _on_aye_body_entered(_body):
	if _codigo[0] == _codigobueno[0] and _codigo[1] == _codigobueno[1] and _codigo[2] == _codigobueno[2]:
		_spuerta3.play()
		_puerta3.verde()
		_entrarnumeros = false
	else:
		loseCTC()
