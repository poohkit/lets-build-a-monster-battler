class_name GameState


var player : Trainer
var opponent : Trainer

var player_monsters : Monster:
	get: return player.current_monster
var opponent_monsters : Monster:
	get: return opponent.current_monster
