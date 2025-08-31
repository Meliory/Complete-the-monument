class_name Cartel extends Area2D
#Código que controla los carteles

var numero_cartel #Asociaremos un texto con un numero de cartel

#Funcion para atribuir el número
func numero(i):
	numero_cartel = i

#Al entrar se muestra y al salir se oculta
func _on_body_entered(body):
	if body.is_in_group("Jugador"):
		CartelTexto.mostrar_texto(numero_cartel)

func _on_body_exited(body):
	if body.is_in_group("Jugador"):
		CartelTexto.ocultar_texto()
