extends CharacterBody3D

class_name Enemy

# =============================================
# ENEMY - Nodo principal del enemigo
# Coordina IA, movimiento y ataque
# =============================================

signal enemigo_muerto(posicion: Vector3)
signal enemigo_vio_jugador(jugador: Node)

var id_enemigo: int = 0
var jugador_objetivo: CharacterBody3D = null

@onready var salud: EnemyHealth = $Componentes/Salud
@onready var ia: EnemyAI = $Componentes/IA
@onready var movimiento: EnemyMovement = $Componentes/Movimiento
@onready var ataque: EnemyAttack = $Componentes/Ataque
@onready var deteccion: Area3D = $DeteccionJugador


func _ready() -> void:
	_conectar_señales()
	_configurar_modelo()
	print("Enemigo ", id_enemigo, " listo")


func _physics_process(delta: float) -> void:
	if salud.esta_vivo:
		ia.procesar(delta)
		movimiento.procesar(delta)


func _conectar_señales() -> void:
	salud.sin_vida.connect(_en_muerte)
	deteccion.body_entered.connect(_en_deteccion)
	deteccion.body_exited.connect(_en_perdida_deteccion)


func _configurar_modelo() -> void:
	var mesh = $Modelo/MeshInstance3D
	var capsula = CapsuleMesh.new()
	capsula.height = 1.8
	capsula.radius = 0.4
	mesh.mesh = capsula

	var material = StandardMaterial3D.new()
	material.albedo_color = Color(0.8, 0.2, 0.2)  # Rojo
	mesh.material_override = material


func _en_deteccion(cuerpo: Node3D) -> void:
	if cuerpo is Player:
		jugador_objetivo = cuerpo
		ia.establecer_objetivo(cuerpo)
		emit_signal("enemigo_vio_jugador", cuerpo)


func _en_perdida_deteccion(cuerpo: Node3D) -> void:
	if cuerpo is Player:
		jugador_objetivo = null
		ia.perder_objetivo()


func _en_muerte() -> void:
	emit_signal("enemigo_muerto", global_position)
	# Da recompensa
	if jugador_objetivo:
		var stats = jugador_objetivo.get_node("Componentes/Stats")
		if stats:
			stats.registrar_kill()
	
	# Desaparece después de 2 segundos
	await get_tree().create_timer(2.0).timeout
	queue_free()


func recibir_daño(cantidad: int, atacante: Node = null) -> void:
	salud.recibir_daño(cantidad, atacante)


func esta_vivo() -> bool:
	return salud.esta_vivo
