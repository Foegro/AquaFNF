global.sprite_sets = {
	player: {
		idle: spr_player_idle,
		up: spr_player_up,
		down: spr_player_down,
		left: spr_player_left,
		right: spr_player_right,
	},
	enemy: {
		idle: spr_enemy_idle,
		up: spr_enemy_up,
		down: spr_enemy_down,
		left: spr_enemy_left,
		right: spr_enemy_right,
	},
}

ini_open("config.ini")
global.controls = {
	left: ini_read_real("Controls","left",ord("A")),
	down: ini_read_real("Controls","down",ord("S")),
	up: ini_read_real("Controls","up",ord("W")),
	right: ini_read_real("Controls","right",ord("D"))
}
ini_close()