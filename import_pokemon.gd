@tool
extends EditorScript

# Script para importar datos de pokemon.txt a Resource (.tres)
# Asegúrate de ajustar las rutas según tu proyecto.
const INPUT_FILE = "res://pokemon.txt"
const OUTPUT_DIR = "res://Pokemon/Resources/"


func _run() -> void:
	var file: FileAccess = FileAccess.open(INPUT_FILE, FileAccess.READ)
	if not file:
		print("Error: No se pudo abrir el archivo de entrada.")
		return
	if not DirAccess.dir_exists_absolute(OUTPUT_DIR):
		DirAccess.make_dir_recursive_absolute(OUTPUT_DIR)
	var current_data: Dictionary = { }
	var current_id: String = ""
	var number_id := 1
	while not file.eof_reached():
		var line: String = file.get_line().strip_edges()
		if line.begins_with("[") and line.ends_with("]"):
			if not current_data.is_empty():
				_save_pokemon(current_id, current_data, number_id)
				number_id += 1
			current_id = line.trim_prefix("[").trim_suffix("]")
			current_data = { "id": current_id }
		elif "=" in line:
			var parts: PackedStringArray = line.split("=", false, 1)
			if parts.size() == 2:
				var key: String = parts[0].strip_edges().to_lower()
				var value: String = parts[1].strip_edges()
				current_data[key] = value

	# Guardar el último
	if not current_data.is_empty():
		_save_pokemon(current_id, current_data, number_id)
	print("Importación finalizada.")


func _save_pokemon(id: String, data: Dictionary, number_id: int) -> void:
	var res: PokemonResource = PokemonResource.new()

	var data_base_stats: PackedStringArray = data.get("basestats", []).split(",")
	# Establecer los valores de base_stats
	res.health_points = int(data_base_stats[0])
	res.attack = int(data_base_stats[1])
	res.defense = int(data_base_stats[2])
	res.speed = int(data_base_stats[3])
	res.special_attack = int(data_base_stats[4])
	res.special_defense = int(data_base_stats[5])

	# Mapeo de campos del txt al Resource
	res.id = number_id
	res.name = data.get("name", id) as String
	assert(res.name != "", "El campo 'name' no puede estar vacío.")
	res.types = []
	for type_name: String in data.get("types").split(","):
		res.types.append(TypeManager.Types[type_name])

	res.pokedex_description = data.get("pokedex", "") as String
	res.base_exp = float(data.get("baseexp", 0))
	assert(res.base_exp != 0, "El campo 'base_exp' debe ser distinto de 0.")

	res.catch_rate = float(data.get("catchrate", 0))
	assert(res.catch_rate != 0, "El campo 'catch_rate' debe ser distinto de 0.")

	# Nuevos campos
	res.weight = float(data.get("weight", 0))
	assert(res.weight != 0, "El campo 'weight' debe ser distinto de 0.")

	res.height = float(data.get("height", 0))
	assert(res.height != 0, "El campo 'height' debe ser distinto de 0.")

	res.gender_ratio = float(data.get("genderratio", 0.5))
	# Omitimos assert en gender_ratio porque 0 es un valor posible (solo machos)
	res.specie_category = data.get("category", "") as String
	assert(res.specie_category != "", "El campo 'specie_category' no puede estar vacío.")

	res.generation = int(data.get("generation", 0))
	assert(res.generation != 0, "El campo 'generation' debe ser distinto de 0.")

	res.growth_rate = data.get("growthrate", "")
	assert(res.growth_rate != "", "El campo 'growth_rate' debe ser distinto de 0.")

	res.hatch_steps = int(data.get("hatchsteps", 0))
	assert(res.hatch_steps != 0, "El campo 'hatch_steps' debe ser distinto de 0.")

	# Procesar arrays
	if data.has("abilities"):
		var abilities_list: PackedStringArray = (data["abilities"] as String).split(",")
		res.abilities.assign(abilities_list)
	assert(res.abilities.size() > 0, "El campo 'abilities' debe tener al menos una habilidad.")

	if data.has("hiddenabilities"):
		var hidden_list: PackedStringArray = (data["hiddenabilities"] as String).split(",")
		res.hidden_abilities.assign(hidden_list)
	# Hidden Abilities pueden estar vacías (algunos no tienen)
	if data.has("egggroups"):
		var egg_list: PackedStringArray = (data["egggroups"] as String).split(",")
		res.egg_groups.assign(egg_list)
	assert(res.egg_groups.size() > 0, "El campo 'egg_groups' debe tener al menos un grupo.")
	var path: String = OUTPUT_DIR + id.to_lower() + ".tres"
	var error: Error = ResourceSaver.save(res, path)
	if error == OK:
		print("Guardado: " + path)
	else:
		print("Error guardando " + id + ": " + str(error))
