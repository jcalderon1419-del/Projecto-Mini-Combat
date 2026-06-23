extends Control

class_name Crosshair

# =============================================
# CROSSHAIR - Mira del jugador
# Se dibuja en el centro de la pantalla
# =============================================

var color_mira: Color = Color(1, 1, 1, 0.8)
var tamaño: float = 10.0
var grosor: float = 2.0
var espacio_centro: float = 4.0


func _draw() -> void:
	var centro = size / 2

	# Línea horizontal
	draw_line(
		Vector2(centro.x - tamaño - espacio_centro, centro.y),
		Vector2(centro.x - espacio_centro, centro.y),
		color_mira, grosor
	)
	draw_line(
		Vector2(centro.x + espacio_centro, centro.y),
		Vector2(centro.x + tamaño + espacio_centro, centro.y),
		color_mira, grosor
	)

	# Línea vertical
	draw_line(
		Vector2(centro.x, centro.y - tamaño - espacio_centro),
		Vector2(centro.x, centro.y - espacio_centro),
		color_mira, grosor
	)
	draw_line(
		Vector2(centro.x, centro.y + espacio_centro),
		Vector2(centro.x, centro.y + tamaño + espacio_centro),
		color_mira, grosor
	)

	# Punto central
	draw_circle(centro, 2.0, color_mira)
