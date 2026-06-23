extends Control

class_name MainMenu

# =============================================
# MAIN MENU - Menú principal del juego
# =============================================

const ESCENA_JUEGO: String = "res://escenas/mapas/TestMap.tscn"
const ESCENA_OPCIONES: String = "res://escenas/menus/SettingsMenu.tscn"

@onready var btn_jugar: Button = $Fondo/Botones/BtnJugar
@onready var btn_opciones: Button = $Fondo/Botones/BtnOpciones
@onready var btn_salir: Button = $Fondo/Botones/BtnSalir
@onready var titulo: Label = $Fondo/TituloJuego
@onready var version: Label = $Fondo/Version


func _ready() -> void:
	# Libera el mouse en el menú
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

	titulo.text = "MINI COMBAT"
	version.text = "v0.1 Alpha"

	btn_jugar.pressed.connect(_en_jugar)
	btn_opciones.pressed.connect(_en_opciones)
	btn_salir.pressed.connect(_en_salir)

	# Animación de entrada
	modulate.a = 0.0
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)


func _en_jugar() -> void:
	# Animación de salida
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	await tween.finished
	get_tree().change_scene_to_file(ESCENA_JUEGO)


func _en_opciones() -> void:
	get_tree().change_scene_to_file(ESCENA_OPCIONES)


func _en_salir() -> void:
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 0.3)
	await tween.finished
	get_tree().quit()
