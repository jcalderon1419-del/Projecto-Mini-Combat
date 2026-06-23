extends Node3D

class_name TestMap

# =============================================
# TEST MAP - Mapa de prueba principal
# Controla spawns, límites y ambiente del mapa
# =============================================

# Tamaño del mapa en metros
const ANCHO_MAPA: float = 100.0
const LARGO_MAPA: float = 100.0
const ALTO_PAREDES: float = 8.0
const GROSOR_PAREDES: float = 2.0

# Referencias a nodos del mapa
@onready var spawn_jugador: Marker3D = $Spawns/SpawnJugador
@onready var spawn_enemigos: Node3D = $Sistemas/SpawnEnemigos
@onready var suelo: CSGBox3D = $Mundo/Suelo
@onready var mundo: WorldEnvironment = $Iluminacion/AmbientLight

# Puntos de spawn disponibles
var puntos_spawn: Array[Vector3] = []


func _ready() -> void:
	_configurar_suelo()
	_configurar_paredes()
	_configurar_iluminacion()
	_registrar_puntos_spawn()
	print("Mapa TestMap cargado correctamente")


# ---- CONFIGURACIÓN DEL MAPA ----

func _configurar_suelo() -> void:
	suelo.size = Vector3(ANCHO_MAPA, 0.5, LARGO_MAPA)
	suelo.position = Vector3(0, -0.25, 0)
	
	# Material del suelo
	var material = StandardMaterial3D.new()
	material.albedo_color = Color(0.3, 0.5, 0.3)  # Verde militar
	suelo.material = material


func _configurar_paredes() -> void:
	var paredes_datos = [
		# [nombre, posición, tamaño]
		["ParedNorte", Vector3(0, ALTO_PAREDES/2, -LARGO_MAPA/2), 
		 Vector3(ANCHO_MAPA, ALTO_PAREDES, GROSOR_PAREDES)],
		["ParedSur",  Vector3(0, ALTO_PAREDES/2,  LARGO_MAPA/2), 
		 Vector3(ANCHO_MAPA, ALTO_PAREDES, GROSOR_PAREDES)],
		["ParedEste", Vector3( ANCHO_MAPA/2, ALTO_PAREDES/2, 0), 
		 Vector3(GROSOR_PAREDES, ALTO_PAREDES, LARGO_MAPA)],
		["ParedOeste",Vector3(-ANCHO_MAPA/2, ALTO_PAREDES/2, 0), 
		 Vector3(GROSOR_PAREDES, ALTO_PAREDES, LARGO_MAPA)],
	]
	
	var contenedor_paredes = $Mundo/Paredes
	
	for datos in paredes_datos:
		var pared = CSGBox3D.new()
		pared.name = datos[0]
		pared.position = datos[1]
		pared.size = datos[2]
		
		var material = StandardMaterial3D.new()
		material.albedo_color = Color(0.4, 0.35, 0.3)  # Gris café
		pared.material = material
		
		contenedor_paredes.add_child(pared)


func _configurar_iluminacion() -> void:
	# Luz direccional (sol)
	var luz_sol = $Iluminacion/SkyLight
	luz_sol.rotation_degrees = Vector3(-45, 30, 0)
	luz_sol.light_color = Color(1.0, 0.95, 0.8)
	luz_sol.light_energy = 1.2
	luz_sol.shadow_enabled = true
	
	# Ambiente del mundo
	var ambiente = Environment.new()
	ambiente.background_mode = Environment.BG_SKY
	
	var cielo = ProceduralSkyMaterial.new()
	cielo.sky_top_color = Color(0.3, 0.5, 0.8)      # Azul cielo
	cielo.sky_horizon_color = Color(0.7, 0.8, 0.9)   # Horizonte
	cielo.ground_bottom_color = Color(0.2, 0.3, 0.2) # Suelo
	
	ambiente.sky = Sky.new()
	ambiente.sky.sky_material = cielo
	ambiente.ambient_light_source = Environment.AMBIENT_SOURCE_SKY
	ambiente.ambient_light_energy = 0.5
	
	mundo.environment = ambiente


func _registrar_puntos_spawn() -> void:
	# Puntos de spawn distribuidos en el mapa
	puntos_spawn = [
		Vector3(0, 0.5, 0),        # Centro
		Vector3(20, 0.5, 20),      # Esquina NE
		Vector3(-20, 0.5, 20),     # Esquina NO
		Vector3(20, 0.5, -20),     # Esquina SE
		Vector3(-20, 0.5, -20),    # Esquina SO
		Vector3(0, 0.5, 30),       # Norte
		Vector3(0, 0.5, -30),      # Sur
		Vector3(30, 0.5, 0),       # Este
		Vector3(-30, 0.5, 0),      # Oeste
	]
	
	# Posiciona el spawn principal del jugador
	spawn_jugador.position = puntos_spawn[0]


# ---- MÉTODOS PÚBLICOS ----

func obtener_punto_spawn_aleatorio() -> Vector3:
	var indice = randi() % puntos_spawn.size()
	return puntos_spawn[indice]


func obtener_spawn_jugador() -> Vector3:
	return spawn_jugador.position


func obtener_spawn_enemigo(indice: int) -> Vector3:
	if indice < puntos_spawn.size():
		return puntos_spawn[indice]
	return puntos_spawn[0]


func esta_dentro_del_mapa(posicion: Vector3) -> bool:
	var mitad_ancho = ANCHO_MAPA / 2
	var mitad_largo = LARGO_MAPA / 2
	return (
		posicion.x >= -mitad_ancho and posicion.x <= mitad_ancho and
		posicion.z >= -mitad_largo and posicion.z <= mitad_largo
	)
