extends Node

class_name SaveManager

# =============================================
# SAVE MANAGER - Sistema de guardado
# Maneja todos los datos persistentes del juego
# =============================================

const RUTA_GUARDADO: String = "user://guardado/"

static var instancia: SaveManager


func _ready() -> void:
	if instancia == null:
		instancia = self
	else:
		queue_free()
		return
	
	_crear_directorio_guardado()


func guardar_datos(archivo: String, datos: Dictionary) -> bool:
	var ruta: String = RUTA_GUARDADO + archivo + ".json"
	var archivo_json = FileAccess.open(ruta, FileAccess.WRITE)
	
	if archivo_json == null:
		push_error("No se pudo guardar: " + ruta)
		return false
	
	archivo_json.store_string(JSON.stringify(datos, "\t"))
	archivo_json.close()
	return true


func cargar_datos(archivo: String) -> Dictionary:
	var ruta: String = RUTA_GUARDADO + archivo + ".json"
	
	if not FileAccess.file_exists(ruta):
		return {}
	
	var archivo_json = FileAccess.open(ruta, FileAccess.READ)
	if archivo_json == null:
		push_error("No se pudo leer: " + ruta)
		return {}
	
	var contenido: String = archivo_json.get_as_text()
	archivo_json.close()
	
	var resultado = JSON.parse_string(contenido)
	if resultado is Dictionary:
		return resultado
	
	return {}


func borrar_datos(archivo: String) -> bool:
	var ruta: String = RUTA_GUARDADO + archivo + ".json"
	if FileAccess.file_exists(ruta):
		DirAccess.remove_absolute(ruta)
		return true
	return false


func _crear_directorio_guardado() -> void:
	if not DirAccess.dir_exists_absolute(RUTA_GUARDADO):
		DirAccess.make_dir_recursive_absolute(RUTA_GUARDADO)
		print("Directorio de guardado creado")
