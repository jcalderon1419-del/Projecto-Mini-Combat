extends Node

class_name Main

# =============================================
# MAIN - Punto de entrada del juego
# Carga y conecta todos los sistemas
# =============================================

# Rutas de escenas
const ESCENA_MAPA: String = "res://escenas/mapas/TestMap.tscn"

# Referencias a managers (son hijos de Main en la escena)
@onready var game_manager: GameManager = $GameManager
@onready var save_manager: SaveManager = $SaveManager
@onready var audio_manager: AudioManager = $AudioManager
@onready var settings_manager: SettingsManager = $SettingsManager
@onready var input_manager: InputManager = $InputManager

var mapa_actual: Node = null


func _ready() -> void:
	print("=== MINI COMBAT INICIANDO ===")
	_conectar_señales()
	_cargar_mapa()


func _conectar_señales() -> void:
	game_manager.partida_iniciada.connect(_en_partida_iniciada)
	game_manager.partida_terminada.connect(_en_partida_terminada)
	game_manager.jugador_muerto.connect(_en_jugador_muerto)


func _cargar_mapa() -> void:
	var escena_mapa = load(ESCENA_MAPA)
	if escena_mapa:
		mapa_actual = escena_mapa.instantiate()
		add_child(mapa_actual)
		print("Mapa cargado: ", ESCENA_MAPA)
		game_manager.iniciar_partida()
	else:
		push_error("No se pudo cargar el mapa: " + ESCENA_MAPA)


# ---- SEÑALES ----

func _en_partida_iniciada() -> void:
	print("Partida en curso - Tiempo: ", 
		  game_manager.obtener_tiempo_formateado())


func _en_partida_terminada(ganador: String) -> void:
	print("Ganador: ", ganador)


func _en_jugador_muerto(jugador_id: int) -> void:
	print("Jugador ", jugador_id, " eliminado")
