class_name PokemonInfoResource
extends Resource

@export var id: int
@export var name: String
@export var weight: float
@export var height: float
@export var gender_ratio: float
@export var catch_rate: float
@export var abilities: Array[String]
@export var hidden_abilities: Array[String]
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
