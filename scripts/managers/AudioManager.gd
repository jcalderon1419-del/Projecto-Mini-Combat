extends Node

class_name AudioManager

# =============================================
# AUDIO MANAGER - Control de todo el audio
# =============================================

signal musica_cambiada(nombre: String)

# Buses de audio (crear estos buses en Godot Editor)
const BUS_MUSICA: String = "Musica"
const BUS_EFECTOS: String = "Efectos"
const BUS_AMBIENTE: String = "Ambiente"

var reproductores_efectos: Array[AudioStreamPlayer] = []
var reproductor_musica: AudioStreamPlayer
var musica_actual: String = ""

const MAX_EFECTOS_SIMULTANEOS: int = 8

static var instancia: AudioManager


func _ready() -> void:
	if instancia == null:
		instancia = self
	else:
		queue_free()
		return
	
	_crear_reproductores()


func reproducir_efecto(ruta: String, volumen_db: float = 0.0) -> void:
	var reproductor = _obtener_reproductor_libre()
	if reproductor == null:
		return
	
	var audio = load(ruta) as AudioStream
	if audio:
		reproductor.stream = audio
		reproductor.volume_db = volumen_db
		reproductor.bus = BUS_EFECTOS
		reproductor.play()


func reproducir_musica(ruta: String, fade: bool = true) -> void:
	if musica_actual == ruta:
		return
	
	var audio = load(ruta) as AudioStream
	if audio:
		reproductor_musica.stream = audio
		reproductor_musica.bus = BUS_MUSICA
		reproductor_musica.play()
		musica_actual = ruta
		emit_signal("musica_cambiada", ruta)


func detener_musica() -> void:
	reproductor_musica.stop()
	musica_actual = ""


# ---- PRIVADOS ----

func _crear_reproductores() -> void:
	# Reproductor de música
	reproductor_musica = AudioStreamPlayer.new()
	add_child(reproductor_musica)
	
	# Pool de reproductores de efectos
	for i in MAX_EFECTOS_SIMULTANEOS:
		var reproductor = AudioStreamPlayer.new()
		add_child(reproductor)
		reproductores_efectos.append(reproductor)


func _obtener_reproductor_libre() -> AudioStreamPlayer:
	for reproductor in reproductores_efectos:
		if not reproductor.playing:
			return reproductor
	return null
