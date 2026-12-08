extends Node



var game_state = GameState


func _ready() -> void:
	Events.on_new_game_state_created.connect(func(state): game_state = state)


#This function utilizes the function arguments to extract data from the species resource
func create_monster(species: SpeciesResource, nickname: String = "") -> Monster:
	var monster : Monster = Monster.new()
	monster.species = species
	monster.hp = species.max_hp
	monster.nickname = nickname
#Then this sends the monster back to the decleration next to the function the "-> Monster:",
#The "return" keyword sends it back with all the data above.
	return monster
