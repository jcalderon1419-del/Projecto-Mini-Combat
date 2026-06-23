extends Node

class_name SettingsManager

# =============================================
# SETTINGS MANAGER - Configuración del juego
# Maneja gráficos, audio, controles
# =============================================

signal configuracion_cambiada(tipo: String)

# Configuración de audio
var volumen_musica: float = 0.8
var volumen_efectos: float = 1.0
var volumen_ambiente: float = 0.6

# Configuración de gráficos
var calidad_grafica: int = 2      # 0=Baja 1=Media 2=Alta
var sombras_activas: bool = true
var fps_objetivo: int = 60

# Configuración de controles
var sensibilidad_camara: float = 0.3
var invertir_y: bool = false

static var instancia: SettingsManager


func _ready() -> void:
	if instancia == null:
		instancia = self
	else:
		queue_free()
		return
	
	cargar_configuracion()


# ---- AUDIO ----

func set_volumen_musica(valor: float) -> void:
	volumen_musica = clamp(valor, 0.0, 1.0)
	AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index("Musica"),
		linear_to_db(volumen_musica)
	)
	emit_signal("configuracion_cambiada", "audio")


func set_volumen_efectos(valor: float) -> void:
	volumen_efectos = clamp(valor, 0.0, 1.0)
	AudioServer.set_bus_volume_db(
		AudioServer.get_bus_index("Efectos"),
		linear_to_db(volumen_efectos)
	)
	emit_signal("configuracion_cambiada", "audio")


# ---- GRÁFICOS ----

func set_calidad_grafica(nivel: int) -> void:
	calidad_grafica = clamp(nivel, 0, 2)
	match calidad_grafica:
		0: _aplicar_calidad_baja()
		1: _aplicar_calidad_media()
		2: _aplicar_calidad_alta()
	emit_signal("configuracion_cambiada", "graficos")


# ---- GUARDADO ----

func guardar_configuracion() -> void:
	var datos := {
		"volumen_musica": volumen_musica,
		"volumen_efectos": volumen_efectos,
		"calidad_grafica": calidad_grafica,
		"sensibilidad_camara": sensibilidad_camara,
		"invertir_y": invertir_y,
		"fps_objetivo": fps_objetivo
	}
	SaveManager.instancia.guardar_datos("configuracion", datos)


func cargar_configuracion() -> void:
	var datos = SaveManager.instancia.cargar_datos("configuracion")
	if datos:
		volumen_musica = datos.get("volumen_musica", 0.8)
		volumen_efectos = datos.get("volumen_efectos", 1.0)
		calidad_grafica = datos.get("calidad_grafica", 2)
		sensibilidad_camara = datos.get("sensibilidad_camara", 0.3)
		invertir_y = datos.get("invertir_y", false)
		fps_objetivo = datos.get("fps_objetivo", 60)


# ---- PRIVADOS ----

func _aplicar_calidad_baja() -> void:
	RenderingServer.directional_shadow_atlas_set_size(1024, true)
	sombras_activas = false

func _aplicar_calidad_media() -> void:
	RenderingServer.directional_shadow_atlas_set_size(2048, true)
	sombras_activas = true

func _aplicar_calidad_alta() -> void:
	RenderingServer.directional_shadow_atlas_set_size(4096, true)
	sombras_activas = true
