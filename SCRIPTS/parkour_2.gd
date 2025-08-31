class_name Parkour2 extends Node2D
#Código que gestiona el nivel de Parkour 

#Variables de Portales + Zonas 
@onready var _spawn := $Sp_Cp/Spawn
@onready var _cp1 := $Sp_Cp/Cp1
@onready var _cp2 := $Sp_Cp/Cp2
@onready var _mon := $Sp_Cp/Mon
@onready var _zMuerte := $Muerte
@onready var _zSalto := $Salto

@onready var _pers := $Pers
@onready var _hud:= $UI/HUD
@onready var _cofre := $Cofre
@onready var _llave := $Llave
@onready var _cartel1 := $Carteles/Cartel

@onready var _contllaves = get_node("/root/Global")._llaves #Contador de llaves

#Sonidos
@onready var _sportal := $Sounds/Portal
@onready var _sportal1 := $Sounds/Portal1
@onready var _sportal2 := $Sounds/Portal2
@onready var _sportalm := $Sounds/PortalM
@onready var _skey := $Sounds/Key
@onready var _schest := $Sounds/Chest

var _cp = 0  #Portal desbloqueado
var _zonaMon = false
var _zonaCofre = false
var _cofreAbierto = false
var _llaveRecogida = false

#Portales activados 
var cp1 = false
var cp2 = false

func _ready():
	_spawn.on(2)
	_mon.on(0)
	_cartel1.numero("p1")
	_zSalto.body_entered.connect(_on_salto_body_entered)
	_zSalto.body_exited.connect(_on_salto_body_exited)
	_zMuerte.body_entered.connect(_on_zona_muerte_body_entered)
	#Movimientos de las plataformas
	$Platf/B1.start_tween(Vector2(100,0),5)
	$Platf/B2.start_tween(Vector2(-100,0),5)
	$Platf/B3.start_tween(Vector2(0,-240),4)
	$Platf/B4.start_tween(Vector2(0,-500),10)
	$Platf/S1.start_tween(Vector2(100,0),5)
	$Platf/S2.start_tween(Vector2(0,-200),8)
	$Platf/S3.start_tween(Vector2(0,-200),5)
	$Platf/S4.start_tween(Vector2(0,-200),2)
	$Platf/S5.start_tween(Vector2(100,0),5)
	$Platf/S6.start_tween(Vector2(-100,0),5)
	$Platf/S7.start_tween(Vector2(0,-300),7)
	$Platf/S8.start_tween(Vector2(0,-300),5)
	$Platf/S9.start_tween(Vector2(-250,0),4)
	respawn(_pers) 

#Jugador se cae
func _on_zona_muerte_body_entered(body:Node2D):
	if body is Pers:
		respawn(body)

#Al entrar en la zona de salto
func _on_salto_body_entered(body:Node2D):
	if body is Pers:
		body.nuevo_salto(-500)

#Al salir de la zona de salto
func _on_salto_body_exited(body:Node2D):
	if body is Pers:
		body.reset_salto()

#Verificar portal final + Abrir cofre
func _process(_delta):
	if _zonaMon and Input.is_action_pressed("use"):
		_sportalm.play()
		get_node("/root/Global").g_cambio_escena("monumento")
	elif !_cofreAbierto and _contllaves > 0 and _zonaCofre and Input.is_action_pressed("use"):
		_cofreAbierto = true
		_schest.play()
		_cofre.open()
		_contllaves -= 1
		get_node("/root/Global").g_usar_llave()
		_hud.actllaves(_contllaves)
		_hud.on(1)
		get_node("/root/Global")._azul = true 

#Reaparecer en el portal adecuado
func respawn(body:Pers):
	body.activa()
	body.velocity = Vector2.ZERO
	if _cp == 2:
		body.global_position = _cp2.posInici()
		_sportal2.play()
	elif _cp == 1:
		body.global_position = _cp1.posInici()
		_sportal1.play()
	else:
		body.global_position = _spawn.posInici()
		_sportal.play()

#Al desbloquear el checkpoint 1
func _on_c_cp_1_body_entered(_body):
	if !cp1:
		cp1 = true
		_cp = 1
		_sportal1.play()
		_cp1.on(0)

#Al desbloquear el checkpoint 2
func _on_c_cp_2_body_entered(_body):
	if !cp2:
		cp2 = true
		_cp = 2
		_sportal2.play()
		_cp2.on(0)

#Verificaciones de zonas
func _on_c_mon_body_entered(_body):
	_zonaMon = true

func _on_c_mon_body_exited(_body):
	_zonaMon = false

func _on_cofre_body_entered(_body):
	_zonaCofre = true

func _on_cofre_body_exited(_body):
	_zonaCofre = false

#Recoger la llave
func _on_llave_body_entered(_body):
	if !_llaveRecogida:
		_llaveRecogida = true
		_contllaves += 1
		_skey.play()
		get_node("/root/Global").g_conseguir_llave()
		_llave.off()
		_hud.actllaves(_contllaves)
