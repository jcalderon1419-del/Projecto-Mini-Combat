extends CanvasLayer

class_name PauseMenu

# =============================================
# PAUSE MENU - Menú de pausa
# =============================================

const ESCENA_MENU: String = "res://escenas/menus/MainMenu.tscn"
const ESCENA_OPCIONES: String = "res://escenas/menus/SettingsMenu.tscn"

@onready var btn_reanudar: Button = $Fondo/Botones/BtnReanudar
@onready var btn_opciones: Button = $Fondo/Botones/BtnOpciones
@onready var btn_menu: Button = $Fondo/Botones/BtnMenuPrincipal


func _ready() -> void:
	visible = false
	btn_reanudar.pressed.connect(_en_reanudar)
	btn_opciones.pressed.connect(_en_opciones)
	btn_menu.pressed.connect(_en_menu_principal)


func _input(event: InputEvent) -> void:
	if event.is_action_just_pressed("pausa"):
		if visible:
			_en_reanudar()
		else:
			_pausar()


func _pausar() -> void:
	visible = true
	get_tree().paused = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	GameManager.instancia.pausar_juego()


func _en_reanudar() -> void:
	visible = false
	get_tree().paused = false
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	GameManager.instancia.reanudar_juego()


func _en_opciones() -> void:
	get_tree().change_scene_to_file(ESCENA_OPCIONES)


func _en_menu_principal() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file(ESCENA_MENU)
