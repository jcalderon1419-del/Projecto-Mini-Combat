extends WeaponBase

class_name Pistol

# =============================================
# PISTOL - Hereda de WeaponBase
# Pistola semiautomaática, precisa y rápida
# =============================================

func _ready() -> void:
	# Estadísticas de la pistola
	nombre_arma = "Pistola"
	daño = 25
	cadencia = 3.0        # 3 disparos por segundo
	municion_cargador = 15
	municion_total = 60
	tiempo_recarga = 1.5
	alcance = 80.0
	retroceso = 0.3

	super._ready()        # Llama _ready() del padre


func disparar() -> void:
	# La pistola es semiautomática - un disparo por clic
	super.disparar()
	print("Pistola disparada - Daño: ", daño)
