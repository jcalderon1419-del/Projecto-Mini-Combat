extends WeaponBase

class_name Shotgun

# =============================================
# SHOTGUN - Hereda de WeaponBase
# Escopeta, múltiples perdigones, corto alcance
# =============================================

var cantidad_perdigones: int = 8
var dispersion: float = 0.1


func _ready() -> void:
	nombre_arma = "Escopeta"
	daño = 15             # Por perdigón (8 x 15 = 120 daño máximo)
	cadencia = 1.2
	municion_cargador = 8
	municion_total = 32
	tiempo_recarga = 3.0
	alcance = 40.0
	retroceso = 2.0

	super._ready()


func disparar() -> void:
	# La escopeta dispara múltiples perdigones
	municion_actual -= 1
	puede_disparar = false
	timer_cadencia = 1.0 / cadencia

	for i in cantidad_perdigones:
		var origen = camara.global_position
		var direccion = -camara.global_transform.basis.z

		# Dispersión aleatoria por perdigón
		direccion.x += randf_range(-dispersion, dispersion)
		direccion.y += randf_range(-dispersion, dispersion)
		direccion.z += randf_range(-dispersion, dispersion)
		direccion = direccion.normalized()

		_calcular_impacto(origen, direccion)

	emit_signal("arma_disparada", camara.global_position, Vector3.ZERO)
	emit_signal("municion_cambiada", municion_actual, municion_reserva)
	_aplicar_retroceso()
	print("Escopeta disparada - Perdigones: ", cantidad_perdigones)
