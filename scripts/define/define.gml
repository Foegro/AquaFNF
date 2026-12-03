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

global.base_note_pos = {
	upscroll: {
		left: {
			left: {
				x: 640/4-32-64,
				y: 64,
			},
			down: {
				x: 640/4-32,
				y: 64,
			},
			up: {
				x: 640/4+32,
				y: 64,
			},
			right: {
				x: 640/4+32+64,
				y: 64,
			},
		},
		right: {
			left: {
				x: 640*3/4-32-64,
				y: 64,
			},
			down: {
				x: 640*3/4-32,
				y: 64,
			},
			up: {
				x: 640*3/4+32,
				y: 64,
			},
			right: {
				x: 640*3/4+32+64,
				y: 64,
			},
		}
	},
	downscroll: {
		left: {
			left: {
				x: 640/4-32-64,
				y: 480-64,
			},
			down: {
				x: 640/4-32,
				y: 480-64,
			},
			up: {
				x: 640/4+32,
				y: 480-64,
			},
			right: {
				x: 640/4+32+64,
				y: 480-64,
			},
		},
		right: {
			left: {
				x: 640*3/4-32-64,
				y: 480-64,
			},
			down: {
				x: 640*3/4-32,
				y: 480-64,
			},
			up: {
				x: 640*3/4+32,
				y: 480-64,
			},
			right: {
				x: 640*3/4+32+64,
				y: 480-64,
			},
		}
	}
}

ini_open("config.ini")
global.controls = {
	left: ini_read_real("Controls","left",ord("A")),
	down: ini_read_real("Controls","down",ord("S")),
	up: ini_read_real("Controls","up",ord("W")),
	right: ini_read_real("Controls","right",ord("D"))
}
global.downscroll = ini_read_real("Gameplay","downscroll",false)
global.right_side = ini_read_real("Gameplay","right_side",false)
global.botplay = ini_read_real("Gameplay","botplay",false)
ini_close()