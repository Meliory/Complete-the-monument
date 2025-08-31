class_name Slime extends CharacterBody2D
#Código que gestiona el enemigo Slime

const MAX_VEL_Y := 500 #Máxima velocidad de caída

@onready var _aSprite := $AnimatedSprite2D
@onready var _izq := $Izq
@onready var _der := $Der

@export var _gravedad := 600

var _color = "y" #Color del slime

var velocidad: int = 50
var velocidad_perseguir:int = 100

var perseguir = false
var muerto = false 
var golpe = true #Poder golpear
var enzona = false #Atacar jugador

func _ready():
	_aSprite.play("walk_y")
	velocity.x = -velocidad

#Atribuir color al Slime
func color(a):
	if a == "y":
		_color = "y"
		_aSprite.play("walk_y")
	elif a == "r":
		_color = "r"
		_aSprite.play("walk_r")
	elif a == "b":
		_color = "b"
		_aSprite.play("walk_b")
	elif a == "o":
		_color = "o"
		_aSprite.play("walk_o")
	elif a == "p":
		_color = "p"
		_aSprite.play("walk_p")

#Físicas enemigo
func _physics_process(delta):
	velocity.y += _gravedad * delta
	detectar()
	if !perseguir:
		if is_on_wall():
			if !_aSprite.flip_h:
				velocity.x = velocidad
			else:
				velocity.x = -velocidad
		if velocity.x < 0:
			_aSprite.flip_h = false
		elif velocity.x > 0:
			_aSprite.flip_h = true
	if !is_on_floor():
		if velocity.y > MAX_VEL_Y:
				velocity.y = MAX_VEL_Y
	move_and_slide()

#Detectar jugador (Similar al Jefe)
func detectar():
	if _der.is_colliding():
		var obj = _der.get_collider()
		if obj != null and obj.is_in_group("Jugador"):
			perseguir = true
			velocity.x = velocidad_perseguir
			_aSprite.flip_h = true
	if _izq.is_colliding():
		var obj = _izq.get_collider()
		if obj != null and obj.is_in_group("Jugador"):
			perseguir = true
			velocity.x = -velocidad_perseguir
			_aSprite.flip_h = false
	if !_der.is_colliding() and !_izq.is_colliding():
		perseguir = false

#Muerto
func dead():
	muerto = true
	set_physics_process(false)
	if _color == "b":
		_aSprite.play("death_b")
	elif _color == "o":
		_aSprite.play("death_o")
	elif _color == "p":
		_aSprite.play("death_p")
	elif _color == "r":
		_aSprite.play("death_r")
	elif _color == "y":
		_aSprite.play("death_y")
	await (_aSprite.animation_finished)
	queue_free()

#Golpear jugador
func _on_area_golpe_body_entered(body):
	enzona = true
	if golpe and body.is_in_group("Jugador"):
		golpe = false
		set_physics_process(false)
		if !muerto:
			if _color == "b":
				_aSprite.play("attack_b")
			elif _color == "o":
				_aSprite.play("attack_o")
			elif _color == "p":
				_aSprite.play("attack_p")
			elif _color == "r":
				_aSprite.play("attack_r")
			elif _color == "y":
				_aSprite.play("attack_y")
			await (_aSprite.animation_finished)
			if !muerto and enzona:
				body.hit()
			if _color == "b":
				_aSprite.play("walk_b")
			elif _color == "o":
				_aSprite.play("walk_o")
			elif _color == "p":
				_aSprite.play("walk_p")
			elif _color == "r":
				_aSprite.play("walk_r")
			elif _color == "y":
				_aSprite.play("walk_y")
			await get_tree().create_timer(1).timeout
			golpe = true
			set_physics_process(true)

func _on_area_golpe_body_exited(_body):
	enzona = false
