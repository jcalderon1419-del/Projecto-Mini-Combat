extends Node

class_name DamageSystem

# =============================================
# DAMAGE SYSTEM - Sistema central de daño
# Decide quién recibe daño y cuánto
# =============================================

signal daño_aplicado(objetivo: Node, cantidad: int, posicion: Vector3)
signal objetivo_eliminado(objetivo: Node, atacante: Node)

static var instancia: DamageSystem


func _ready() -> void:
	if instancia == null:
		instancia = self
	else:
		queue_free()


func aplicar_daño(
	objetivo: Node,
	cantidad: int,
	posicion: Vector3,
	atacante: Node = null
) -> void:

	if objetivo == null:
		return

	# Verifica si el objetivo puede recibir daño
	if objetivo.has_method("recibir_daño"):
		objetivo.recibir_daño(cantidad, atacante)
		emit_signal("daño_aplicado", objetivo, cantidad, posicion)
		print("Daño aplicado: ", cantidad, " a ", objetivo.name)

		# Verifica si fue eliminado
		if objetivo.has_method("esta_vivo"):
			if not objetivo.esta_vivo():
				emit_signal("objetivo_eliminado", objetivo, atacante)
				_procesar_eliminacion(objetivo, atacante)


func _procesar_eliminacion(objetivo: Node, atacante: Node) -> void:
	# Da recompensa al atacante si es jugador
	if atacante is Player:
		atacante.get_node("Componentes/Stats").registrar_kill()
		print("Kill registrado para: ", atacante.name)
