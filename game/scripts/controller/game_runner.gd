extends Node

# The main script that controls the flow of the game.

# INTERACTION_MODE encodes the menu states the main battle menu can be in.
# Since RUN isn't a special menu, it does not get an entry here
enum INTERACTION_MODE {NONE, FIGHT, ITEM, MON}

var game_state: GameState

func _ready():
	# Connect signal listeners
	Events.request_menu_fight.connect(handle_request_menu_fight)
	Events.request_option_selected.connect(handle_menu_option_selected)
	Events.request_menu_run.connect(handle_run)
	Events.on_ui_ready.connect(setup_model)
	
	setup_model()

func setup_model():
	game_state = GameState.new()
	
	Events.on_new_game_state_created.emit(game_state)
	
	game_state.player = Trainer.new()
	game_state.opponent = Trainer.new()
	
	var species_salamander = preload("res://content/species/salamander.tres")
	var species_turtle = preload("res://content/species/turtle.tres")
	var species_dino = preload("res://content/species/dinosaur.tres")

	#This variable sends a signal to the event bus data about the salamander to the MonsterController to sort out.
	var monster1 = MonsterController.create_monster(species_salamander, "softy")
	
	var monster2 = MonsterController.create_monster(species_turtle, "Jacob")
	
	var monster3 = MonsterController.create_monster(species_dino)
	
	game_state.player.monster.append(monster1)
	game_state.player.monster.append(monster3)
	game_state.player.current_monster = monster1
	Events.on_monster_added_to_battle.emit(monster1, true)
	
	game_state.opponent.monster.append(monster2)
	game_state.opponent.current_monster = monster2
	Events.on_monster_added_to_battle.emit(monster2, false)
	#Events.on_ui_ready.connect(setup_model)
	
	return

func handle_request_menu_fight():
	var labels: Array[StringEnabled] = [StringEnabled.new("A", true), StringEnabled.new("B", false)]
	Events.on_menu_fight.emit(labels)

func handle_menu_option_selected(mode: INTERACTION_MODE, index: int):
	print("Selecting mode: %s  number: %d"%[mode, index])

func handle_run():
	get_tree().quit()
