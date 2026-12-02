arrow_colors = [
	make_colour_rgb(93,36,200),
	make_colour_rgb(70,83,245),
	make_colour_rgb(50,160,222),
	make_colour_rgb(147,60,188),
]

pixels_per_second = global.song.note_speed
hp = 50
visual_hp = 50
current_score = 0
combo = 0
misses = 0
hits = []
accuracy = function() {
	if (array_length(hits) == 0) return 1
	return array_reduce(hits,function(p,c,i) {
		return p+c
	},0)/array_length(hits)
}

if (global.right_side) {
	enemy = instance_create_depth(640/4,240,0,obj_singer,{right_side:false,sprite_set:global.sprite_sets.enemy})
	player = instance_create_depth(640*3/4,240,0,obj_singer,{right_side:true,image_xscale:-1,sprite_set:global.sprite_sets.player})
} else {
	player = instance_create_depth(640/4,240,0,obj_singer,{right_side:false,sprite_set:global.sprite_sets.player})
	enemy = instance_create_depth(640*3/4,240,0,obj_singer,{right_side:true,image_xscale:-1,sprite_set:global.sprite_sets.enemy})
}

enum sides {
	player,
	enemy
}
enum dirs {
	left,
	down,
	up,
	right
}

arrows = variable_clone(global.song.notes)
song = noone
player_voice = noone
enemy_voice = noone
if (global.song.song != "") {
	song = audio_play_sound(global.song.song,50,false)
}
if (global.song.player_voice != "") {
	player_voice = audio_play_sound(global.song.player_voice,50,false)
}
if (global.song.enemy_voice != "") {
	enemy_voice = audio_play_sound(global.song.enemy_voice,50,false)
}

text = localize([
	"score",
	"combo",
	"accuracy",
	"misses",
])

arrow_data = variable_clone(global.base_note_pos[$(global.downscroll ? "downscroll" : "upscroll")])