extends Node

class_name GameManager

# =============================================
# GAME MANAGER - Cerebro principal del juego
# Controla el estado global y coordina todo
# =============================================

# Señales globales del juego
signal partida_iniciada
signal partida_terminada(ganador: String)
signal jugador_muerto(jugador_id: int)

# Estados posibles del juego
enum EstadoJuego {
	MENU,
	CARGANDO,
	JUGANDO,
	PAUSADO,
	TERMINADO
}

# Variables de estado
var estado_actual: EstadoJuego = EstadoJuego.MENU
var jugadores_activos: Dictionary = {}
var tiempo_partida: float = 0.0
var partida_en_curso: bool = false

# Referencia singleton - accesible desde cualquier script
static var instancia: GameManager


func _ready() -> void:
	# Singleton: solo existe UNA instancia del GameManager
	if instancia == null:
		instancia = self
	else:
		queue_free()
		return

	print("GameManager iniciado correctamente")
	_configurar_juego()


func _process(delta: float) -> void:
	if partida_en_curso:
		tiempo_partida += delta


# ---- MÉTODOS PÚBLICOS ----

func iniciar_partida() -> void:
	estado_actual = EstadoJuego.JUGANDO
	partida_en_curso = true
	tiempo_partida = 0.0
	emit_signal("partida_iniciada")
	print("Partida iniciada")


func pausar_juego() -> void:
	if estado_actual == EstadoJuego.JUGANDO:
		estado_actual = EstadoJuego.PAUSADO
		get_tree().paused = true


func reanudar_juego() -> void:
	if estado_actual == EstadoJuego.PAUSADO:
		estado_actual = EstadoJuego.JUGANDO
		get_tree().paused = false


func terminar_partida(ganador: String) -> void:
	estado_actual = EstadoJuego.TERMINADO
	partida_en_curso = false
	emit_signal("partida_terminada", ganador)
	print("Partida terminada. Ganador: ", ganador)


func registrar_jugador(id: int, jugador: Node) -> void:
	jugadores_activos[id] = jugador


func eliminar_jugador(id: int) -> void:
	jugadores_activos.erase(id)
	emit_signal("jugador_muerto", id)


func obtener_tiempo_formateado() -> String:
	var minutos: int = int(tiempo_partida) / 60
	var segundos: int = int(tiempo_partida) % 60
	return "%02d:%02d" % [minutos, segundos]


# ---- MÉTODOS PRIVADOS ----

func _configurar_juego() -> void:
	# Configura física, FPS y otras opciones globales
	Engine.max_fps = 60
	print("Juego configurado - FPS máximo: 60")
