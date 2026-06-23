extends Node

class_name EnemySpawner

# =============================================
# ENEMY SPAWNER - Genera enemigos en el mapa
# =============================================

signal enemigo_spawneado(enemigo: Enemy)
signal todos_eliminados

const ESCENA_ENEMIGO: String = "res://escenas/enemigos/Enemy.tscn"

@export var cantidad_maxima: int = 5
@export var intervalo_spawn: float = 10.0

var enemigos_activos: Array[Enemy] = []
var timer_spawn: float = 0.0
var mapa: Node3D


func _ready() -> void:
	mapa = get_parent().get_parent()
	await get_tree().process_frame
	_spawn_inicial()

func _process(delta: float) -> void:
	timer_spawn -= delta
	if timer_spawn <= 0:
		timer_spawn = intervalo_spawn
		if enemigos_activos.size() < cantidad_maxima:
			spawnear_enemigo()


func spawnear_enemigo() -> void:
	var escena = load(ESCENA_ENEMIGO)
	if escena == null:
		push_error("No se encontró: " + ESCENA_ENEMIGO)
		return

	var enemigo = escena.instantiate()
	if enemigo == null:
		push_error("No se pudo instanciar el enemigo")
		return

	var punto = _obtener_punto_spawn()

	mapa.add_child(enemigo)
	
	# Espera que el nodo esté en el árbol
	await enemigo.ready
	
	enemigo.global_position = punto
	enemigo.id_enemigo = enemigos_activos.size() + 1
	enemigo.enemigo_muerto.connect(_en_enemigo_muerto.bind(enemigo))

	enemigos_activos.append(enemigo)
	emit_signal("enemigo_spawneado", enemigo)
	print("Enemigo spawneado en: ", punto)


func _spawn_inicial() -> void:
	for i in 3:
		spawnear_enemigo()


func _en_enemigo_muerto(posicion: Vector3, enemigo: Enemy) -> void:
	enemigos_activos.erase(enemigo)
	if enemigos_activos.is_empty():
		emit_signal("todos_eliminados")


func _obtener_punto_spawn() -> Vector3:
	return Vector3(
		randf_range(-40, 40),
		1.0,
		randf_range(-40, 40)
	)
