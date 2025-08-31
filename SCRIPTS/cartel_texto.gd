class_name CartelTextos extends CanvasLayer
#Código que controla los textos de los carteles (SIEMPRE CARGADA)

@onready var color_rect := $Cartel
@onready var label = $Cartel/Label

func _ready():
	color_rect.visible = false

func mostrar_texto(i):
	color_rect.visible = true
	if i == "m1":
		label.text = "Parece un monumento... Pero está incompleto..."
	elif i == "m2":
		label.text = "Trivia..."
	elif i == "m3":
		label.text = "Parkour..."
	elif i == "m4":
		label.text = "Puzzle..."
	elif i == "m5":
		label.text = "¡El monumento está completo! Prueba a colocarte sobre la gema azul..."
	elif i == "p1":
		label.text = "La llave debe estar por algún lado cerca..."
	elif i == "pu1":
		label.text = "7 luces... Creo que algo podría pasar si se ponen todas de la misma forma..."
	elif i == "pu2":
		label.text = "Creo que habrá que seguir una secuencia..."
	elif i == "pu3":
		label.text = "Para desbloquear la puerta hace falta un código específico... Prueba a presionar los botones de aquí..."
	elif i == "b1":
		label.text = "Destruye los generadores..."
	elif i == "t1":
		label.text = "Ir al juego"
	elif i == "t2":
		label.text = "Salir al menú principal"

func ocultar_texto():
	color_rect.visible = false
