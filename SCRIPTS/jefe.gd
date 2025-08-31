class_name Jefe extends CharacterBody2D
#Código que gestiona el Jefe Final

const MAX_VEL_Y := 500 #Máxima velocidad de caida

@onready var _aSprite := $AnimatedSprite2D
@onready var _aAtaque := $A_Ataque
@onready var _bvida := $Life
@onready var _izq := $Izq
@onready var _der := $Der

@export var _gravedad := 600 

var velocidad: int = 100
var velocidad_perseguir:int = 200

#Barra de vida
var _max = 20
var _min = 0
var _daño = 1

var perseguir = false
var muerto = false
var golpe = true
var enzona = false

func _ready():
	_aSprite.play("run")
	velocity.x = -velocidad
	_bvida.value = _max

#Físicas del jefe
func _physics_process(delta):
	velocity.y += _gravedad * delta
	detectar()
	if !perseguir: #Si no persigue
		if is_on_wall(): #Si está en la pared --> velocidad
			if !_aSprite.flip_h:
				velocity.x = -velocidad
				_aAtaque.position.x = 0
			else:
				velocity.x = velocidad
				_aAtaque.position.x = -12
		if velocity.x < 0: #Rotación de sprites
			_aSprite.flip_h = true
		elif velocity.x > 0:
			_aSprite.flip_h = false
	if !is_on_floor(): #Controlar la velocidad de caída
		if velocity.y > MAX_VEL_Y:
				velocity.y = MAX_VEL_Y
	move_and_slide()

#Método detectar jugador
func detectar(): 
	if _der.is_colliding(): #Si el Raycast de la derecha detecta al jugador
		var obj = _der.get_collider()
		if obj != null and obj.is_in_group("Jugador"):
			perseguir = true
			velocity.x = velocidad_perseguir
			_aAtaque.position.x = 0
			_aSprite.flip_h = false
	if _izq.is_colliding(): #Si el Raycast de la izquerda detecta al jugador
		var obj = _izq.get_collider()
		if obj != null and obj.is_in_group("Jugador"):
			perseguir = true
			velocity.x = -velocidad_perseguir
			_aAtaque.position.x = -12
			_aSprite.flip_h = true
	if !_der.is_colliding() and !_izq.is_colliding(): #Si no detecta nada
		perseguir = false

#Recibir daño
func daño():
	_bvida.value -= _daño
	if _bvida.value == _min:
		dead()
	else:
		set_physics_process(false)
		_aSprite.play("hit")
		await (_aSprite.animation_finished)
		set_physics_process(true)
		_aSprite.play("run")

#Morir
func dead():
	muerto = true
	set_physics_process(false)
	_aSprite.play("dead")
	await (_aSprite.animation_finished)
	get_node("/root/Global").b_4 = true
	queue_free()

#Área de daño
func _on_a_ataque_body_entered(body):
	enzona = true
	if golpe and body.is_in_group("Jugador"):
		golpe = false
		set_physics_process(false)
		if !muerto:
			_aSprite.play("attack")
			await (_aSprite.animation_finished)
			if !muerto and enzona: #Verificar muerto 2 veces por si nos mata antes, no hacer el golpe
				body.hit()
			_aSprite.play("run")
			await get_tree().create_timer(1).timeout
			golpe = true
			set_physics_process(true)

func _on_a_ataque_body_exited(_body):
	enzona = false
