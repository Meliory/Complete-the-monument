class_name Menu extends Control
#Código que gestiona el menú principal

func _on_jugar_pressed():
	get_node("/root/Global").g_cambio_escena("monumento")

func _on_tutorial_pressed():
	get_node("/root/Global").g_cambio_escena("tutorial")

func _on_salir_pressed():
	get_tree().quit()
