extends Control

class_name SettingsMenu

# =============================================
# SETTINGS MENU - Menú de configuración
# =============================================

const ESCENA_MENU: String = "res://escenas/menus/MainMenu.tscn"

@onready var slider_musica: HSlider = $Fondo/Opciones/ContenedorMusica/SliderMusica
@onready var slider_efectos: HSlider = $Fondo/Opciones/ContenedorEfectos/SliderEfectos
@onready var slider_sens: HSlider = $Fondo/Opciones/ContenedorSensibilidad/SliderSensibilidad
@onready var btn_volver: Button = $Fondo/Opciones/BtnVolver


func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	_cargar_valores()

	slider_musica.value_changed.connect(_en_musica_cambiada)
	slider_efectos.value_changed.connect(_en_efectos_cambiados)
	slider_sens.value_changed.connect(_en_sensibilidad_cambiada)
	btn_volver.pressed.connect(_en_volver)


func _cargar_valores() -> void:
	var cfg = SettingsManager.instancia
	slider_musica.value = cfg.volumen_musica
	slider_efectos.value = cfg.volumen_efectos
	slider_sens.value = cfg.sensibilidad_camara

	# Configura rangos
	slider_musica.min_value = 0.0
	slider_musica.max_value = 1.0
	slider_musica.step = 0.05

	slider_efectos.min_value = 0.0
	slider_efectos.max_value = 1.0
	slider_efectos.step = 0.05

	slider_sens.min_value = 0.1
	slider_sens.max_value = 1.0
	slider_sens.step = 0.05


func _en_musica_cambiada(valor: float) -> void:
	SettingsManager.instancia.set_volumen_musica(valor)


func _en_efectos_cambiados(valor: float) -> void:
	SettingsManager.instancia.set_volumen_efectos(valor)


func _en_sensibilidad_cambiada(valor: float) -> void:
	SettingsManager.instancia.sensibilidad_camara = valor


func _en_volver() -> void:
	SettingsManager.instancia.guardar_configuracion()
	get_tree().change_scene_to_file(ESCENA_MENU)
