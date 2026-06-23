extends Camera3D

class_name PlayerCamera

const SENSIBILIDAD: float = 0.3
const LIMITE_ARRIBA: float = -80.0
const LIMITE_ABAJO: float = 80.0

var rotacion_x: float = 0.0
var cuerpo: CharacterBody3D


func _ready() -> void:
	cuerpo = get_parent().get_parent()
	# Resetea rotación al iniciar
	rotation = Vector3.ZERO
	rotacion_x = 0.0
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		_rotar_camara(event.relative)


func _rotar_camara(movimiento: Vector2) -> void:
	var sensibilidad = SettingsManager.instancia.sensibilidad_camara
	cuerpo.rotate_y(deg_to_rad(-movimiento.x * sensibilidad))
	rotacion_x -= movimiento.y * sensibilidad
	rotacion_x = clamp(rotacion_x, LIMITE_ARRIBA, LIMITE_ABAJO)
	rotation_degrees.x = rotacion_x
