extends Node

class_name EnemyAttack

# =============================================
# ENEMY ATTACK - Sistema de ataque del enemigo
# =============================================

signal ataque_realizado(objetivo: Node)

@export var daño: int = 15
@export var cadencia_ataque: float = 1.5
@export var alcance_ataque: float = 3.0

var timer_ataque: float = 0.0
var ia: EnemyAI
var cuerpo: CharacterBody3D


func _ready() -> void:
	cuerpo = get_parent().get_parent()
	ia = get_parent().get_node("IA")


func _process(delta: float) -> void:
	timer_ataque -= delta

	if ia.estado_actual == EnemyAI.Estado.ATACANDO:
		if timer_ataque <= 0:
			_atacar()


func _atacar() -> void:
	var objetivo = ia.objetivo
	if objetivo == null:
		return

	var distancia = cuerpo.global_position.distance_to(objetivo.global_position)
	if distancia <= alcance_ataque:
		DamageSystem.instancia.aplicar_daño(objetivo, daño, objetivo.global_position, cuerpo)
		emit_signal("ataque_realizado", objetivo)
		print("Enemigo atacó - Daño: ", daño)

	timer_ataque = cadencia_ataque
