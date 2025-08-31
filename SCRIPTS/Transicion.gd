class_name TransicionCodigo extends CanvasLayer
#Código que gestiona las transiciones entre escenas

signal on_transition_finished #Señal de transición acabada

@onready var color_rect := $ColorRect
@onready var animation_player := $AnimationPlayer


func _ready():
	color_rect.visible = false
	animation_player.animation_finished.connect(_on_animation_finished) #Asociamos la señal

#Al acabar la animación
func _on_animation_finished(anim_name):
	if anim_name == "fade_black": #Si era la de normal a negro
		on_transition_finished.emit() #Emitir señal final
		animation_player.play("fade_normal") #Activamos la otra animación (negro a normal)
	elif anim_name == "fade_normal":
		color_rect.visible = false

#Empezamos transición
func transition():
	color_rect.visible = true
	animation_player.play("fade_black")
