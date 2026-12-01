if (note_editor) {
	if (point_in_rectangle(mouse_x,mouse_y,320-24,480/2-64-32-24,320+24,480/2-64-32+24)) {
		note_mode = note_modes.place
	}
	if (point_in_rectangle(mouse_x,mouse_y,320-24,480/2-64+32-24,320+24,480/2-64+32+24)) {
		note_mode = note_modes.extend
	}
	if (point_in_rectangle(mouse_x,mouse_y,320-24,480/2+32-24,320+24,480/2+32+24)) {
		if (playing) {
			playing = false
			if (global.edit_song.song != "") song = audio_stop_sound(global.edit_song.song)
			if (global.edit_song.player_voice != "") player_voice = audio_stop_sound(global.edit_song.player_voice)
			if (global.edit_song.enemy_voice != "") enemy_voice = audio_stop_sound(global.edit_song.enemy_voice)
		} else {
			playing = true
			var start_time = scroll/global.edit_song.note_speed
			if (global.edit_song.song != "") song = audio_play_sound(global.edit_song.song,0,false,1,start_time)
			if (global.edit_song.player_voice != "") player_voice = audio_play_sound(global.edit_song.player_voice,0,false,1,start_time)
			if (global.edit_song.enemy_voice != "") enemy_voice = audio_play_sound(global.edit_song.enemy_voice,0,false,1,start_time)
			if (song == noone && player_voice == noone && enemy_voice == noone) playing = false
		}
	}
	if (note_mode = note_modes.place) {
		if (point_in_rectangle(mouse_x,mouse_y,640/4-32-64-32,96,640/4-32-64-32+64*4,480)) {
			var dir = (mouse_x-(640/4-32-64-32)) div 64
			var distance = (mouse_y-96+scroll)/global.edit_song.note_speed
			array_push(global.edit_song.notes,{
				side: sides.player,
				dir,
				distance
			})
			save()
		}
		if (point_in_rectangle(mouse_x,mouse_y,640*3/4-32-64-32,96,640*3/4-32-64-32+64*4,480)) {
			var dir = (mouse_x-(640*3/4-32-64-32)) div 64
			var distance = (mouse_y-96+scroll)/global.edit_song.note_speed
			array_push(global.edit_song.notes,{
				side: sides.enemy,
				dir,
				distance
			})
			save()
		}
	} else {
		if (point_in_rectangle(mouse_x,mouse_y,640/4-32-64-32,96,640/4-32-64-32+64*4,480)) {
			var dir = (mouse_x-(640/4-32-64-32)) div 64
			var distance = (mouse_y-96+scroll)/global.edit_song.note_speed
			var index = array_find_index(global.edit_song.notes,method({dir,distance},function(e,i) {
				if (e.dir != dir) return false
				if (e.side == sides.enemy) return false
				if (abs(e.distance-distance)*global.edit_song.note_speed > 32) return false
				return true
			}))
			if (index != -1) global.edit_song.notes[index].length = (global.edit_song.notes[index][$"length"] ?? 0)+(keyboard_check(vk_shift) ? 0.1 : 1)
			save()
		}
		if (point_in_rectangle(mouse_x,mouse_y,640*3/4-32-64-32,96,640*3/4-32-64-32+64*4,480)) {
			var dir = (mouse_x-(640*3/4-32-64-32)) div 64
			var distance = (mouse_y-96+scroll)/global.edit_song.note_speed
			var index = array_find_index(global.edit_song.notes,method({dir,distance},function(e,i) {
				if (e.dir != dir) return false
				if (e.side == sides.player) return false
				if (abs(e.distance-distance)*global.edit_song.note_speed > 32) return false
				return true
			}))
			if (index != -1) global.edit_song.notes[index].length = (global.edit_song.notes[index][$"length"] ?? 0)+(keyboard_check(vk_shift) ? 0.1 : 1)
			save()
		}
	}
	if (point_in_rectangle(mouse_x,mouse_y,320-24,480/2+32-24+64,320+24,480/2+32+24+64)) {
		if (note_mode == note_modes.place) {
			show_message_async("Place mode:\nLeft Click: Place Note\nRight Click: Delete Note")
		} else {
			show_message_async("Extend mode:\nLeft Click: Extend Note\nRight Click: Shorten Note\nHold Shift: Smaller increments")
		}
	}
	if (point_in_rectangle(mouse_x,mouse_y,320-24,480/2+32-24+64*2,320+24,480/2+32+24+64*2)) {
		note_editor = false
	}
} else {
	if (point_in_rectangle(mouse_x,mouse_y,16,480/3-32-8,32,480/3-32+8)) {
		song_edit_id = get_string_async("Song asset name","")
	}
	if (point_in_rectangle(mouse_x,mouse_y,16,480/3-8,32,480/3+8)) {
		player_voice_edit_id = get_string_async("Player voice asset name","")
	}
	if (point_in_rectangle(mouse_x,mouse_y,16,480/3+32-8,32,480/3+32+8)) {
		enemy_voice_edit_id = get_string_async("Enemy voice asset name","")
	}
	if (point_in_rectangle(mouse_x,mouse_y,16,480*2/3-16-8,32,480*2/3-16+8)) {
		note_speed_edit_id = get_integer_async("Note speed (pixels per second)",0)
	}
	if (point_in_rectangle(mouse_x,mouse_y,16,480*2/3+16-8,32,480*2/3+16+8)) {
		note_editor = true
	}
	if (point_in_rectangle(mouse_x,mouse_y,16,480*2/3+16+32-8,32,480*2/3+16+32+8)) {
		game_restart()
	}
	
}