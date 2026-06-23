extends Node

class_name PlayerStats

# =============================================
# PLAYER STATS - Estadísticas del jugador
# Kills, muertes, daño, precisión
# =============================================

signal stats_actualizadas

var kills: int = 0
var muertes: int = 0
var daño_total: int = 0
var disparos_totales: int = 0
var disparos_acertados: int = 0
var tiempo_jugado: float = 0.0


func _process(delta: float) -> void:
	tiempo_jugado += delta


func registrar_kill() -> void:
	kills += 1
	emit_signal("stats_actualizadas")


func registrar_muerte() -> void:
	muertes += 1
	emit_signal("stats_actualizadas")


func registrar_daño(cantidad: int) -> void:
	daño_total += cantidad


func registrar_disparo(acerto: bool) -> void:
	disparos_totales += 1
	if acerto:
		disparos_acertados += 1


func obtener_precision() -> float:
	if disparos_totales == 0:
		return 0.0
	return float(disparos_acertados) / float(disparos_totales) * 100.0


func obtener_ratio_kd() -> float:
	if muertes == 0:
		return float(kills)
	return float(kills) / float(muertes)


func obtener_resumen() -> Dictionary:
	return {
		"kills": kills,
		"muertes": muertes,
		"precision": obtener_precision(),
		"kd": obtener_ratio_kd(),
		"daño_total": daño_total,
		"tiempo_jugado": tiempo_jugado
	}


func resetear() -> void:
	kills = 0
	muertes = 0
	daño_total = 0
	disparos_totales = 0
	disparos_acertados = 0
	tiempo_jugado = 0.0
