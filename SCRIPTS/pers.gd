class_name Pers extends CharacterBody2D
#Código que gestiona al jugador

const MAX_VEL_Y := 500 #Velocidad máxima de caída

@onready var _aSprite = $AnimatedSprite2D
@onready var _aAtaque := $A_Ataque
@onready var _aAtaqueC := $A_Ataque/CollisionShape2D
@onready var _bvida := $Life 

#Valores varios
@export var _gravedad := 600
@export var _celeridad := 200
@export var _velsalto := -300
@export var _golpei := Vector2(-100,-200) #Salto hacia "atrás" por la izquierda al recibir golpe
@export var _golped := Vector2(100,-200) #Salto hacia "atrás" por la derecha al recibir golpe

#Vida
var _max = 10
var _min = 0
var _daño = 1

var hitp := false
var _quieto := false
var _muerto = false
var salto = _velsalto

func _ready():
	_bvida.hide()
	_aAtaqueC.disabled = true
	_bvida.value = _max

#Físicas
func _physics_process(delta):
	if !_quieto:
		velocity.y += _gravedad * delta
		if !hitp:
			if Input.is_action_pressed("right"): #Ir a la derecha
				_aAtaque.position.x = 0
				velocity.x = _celeridad
				_aSprite.flip_h = false
			elif Input.is_action_pressed("left"): #Ir a la izquierda
				_aAtaque.position.x = -12
				velocity.x = -_celeridad
				_aSprite.flip_h = true
			else:
				velocity.x = 0
			
			if is_on_floor():
				if Input.is_action_just_pressed("jump"): #Saltar
					velocity.y = salto
			else:
				if velocity.y > MAX_VEL_Y: #No caer a más velocidad
					velocity.y = MAX_VEL_Y
			act_animacio()
		move_and_slide()

func _input(_event):
	if Input.is_action_just_pressed("attack") and is_on_floor() and !hitp: #Atacar
		set_physics_process(false)
		_aSprite.play("attack")
		_aAtaqueC.disabled = false
		await (_aSprite.animation_finished)
		_aAtaqueC.disabled = true
		set_physics_process(true)

# Animaciones
func act_animacio():
	if is_on_floor():
		if velocity.x != 0:
			_aSprite.play("run")
		else:
			_aSprite.play("idle")
	else:
		if velocity.y > 0:
			_aSprite.play("fall")
		else:
			_aSprite.play("jump")

func quieto():
	_quieto = true

func activa():
	_quieto = false

#Recibir daño
func hit():
	if !_quieto:
		_bvida.show()
		hitp = true
		velocity = Vector2.ZERO
		if !_aSprite.flip_h:
			velocity = _golpei
		else:
			velocity = _golped
		_bvida.value -= _daño
		_aSprite.play("hit")
		await (_aSprite.animation_finished)
		velocity = Vector2.ZERO
		hitp = false
		if _bvida.value <= _min:
			muerto()

#Al morir
func muerto():
	_quieto = true
	_aSprite.play("dead")
	await (_aSprite.animation_finished)
	_muerto = true

func muerte():
	return _muerto

func reiniciar_personaje():
	_muerto = false
	_aSprite.play("hit")
	await (_aSprite.animation_finished)
	_quieto = false
	_bvida.value = _max

func nuevo_salto(i):
	salto = i

func reset_salto():
	salto = _velsalto

#Detectar bicho al que pegar
func _on_a_ataque_body_entered(body):
	if body.is_in_group("Slime"):
		body.dead()
	elif body.is_in_group("Generador"):
		body.daño()
	elif body.is_in_group("Jefe"):
		body.daño()
	#body.queue_free()
