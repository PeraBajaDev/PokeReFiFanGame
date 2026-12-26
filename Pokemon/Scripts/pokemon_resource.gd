class_name PokemonResource
extends Resource

const MAX_STATS := 1300

@export_category("Basic info")
@export var types: Array[TypeManager.Types]
@export var id: int
@export var name: String
@export var weight: float
@export var height: float
@export var abilities: Array[String]
@export var hidden_abilities: Array[String]

@export_category("Dex info")
@export var gender_ratio: float
@export var catch_rate: float
@export var primary_color: String
@export var specie_category: String
@export var shape: String
@export var pokedex_description: String
@export var egg_groups: Array[String]
@export var habitat: String
@export var evolution_pokemon_name: String
@export var evolution_method: EvolutionMethod = null
@export var generation: int
@export_category("Leveling data")
@export var growth_rate: String
@export var base_exp: float
@export var hatch_steps: int

@export_category("Base stats")
@export_range(1, MAX_STATS, 1) var health_points: int:
	set(value):
		health_points = value if value >= 1 else 1
@export_range(1, MAX_STATS, 1) var attack: int:
	set(value):
		attack = value if value >= 1 else 1
@export_range(1, MAX_STATS, 1) var defense: int:
	set(value):
		defense = value if value >= 1 else 1
@export_range(1, MAX_STATS, 1) var special_attack: int:
	set(value):
		special_attack = value if value >= 1 else 1
@export_range(1, MAX_STATS, 1) var special_defense: int:
	set(value):
		special_defense = value if value >= 1 else 1
@export_range(1, MAX_STATS, 1) var speed: int:
	set(value):
		speed = value if value >= 1 else 1
