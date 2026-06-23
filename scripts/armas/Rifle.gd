extends WeaponBase

class_name Rifle

# =============================================
# RIFLE - Hereda de WeaponBase
# Automático, mucho daño, largo alcance
# =============================================

var es_automatico: bool = true


func _ready() -> void:
	nombre_arma = "Rifle"
	daño = 35
	cadencia = 8.0        # 8 disparos por segundo
	municion_cargador = 30
	municion_total = 120
	tiempo_recarga = 2.5
	alcance = 150.0
	retroceso = 0.8

	super._ready()


func disparar() -> void:
	super.disparar()
	print("Rifle disparado - Daño: ", daño)
