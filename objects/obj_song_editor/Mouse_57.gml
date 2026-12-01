if (note_editor) {
	if (note_mode == note_modes.place) {
		if (point_in_rectangle(mouse_x,mouse_y,640/4-32-64-32,96,640/4-32-64-32+64*4,480)) {
			var dir = (mouse_x-(640/4-32-64-32)) div 64
			var distance = (mouse_y-96+scroll)/global.edit_song.note_speed
			var index = array_find_index(global.edit_song.notes,method({dir,distance},function(e,i) {
				if (e.dir != dir) return false
				if (e.side == sides.enemy) return false
				if (abs(e.distance-distance)*global.edit_song.note_speed > 32) return false
				return true
			}))
			if (index != -1) array_delete(global.edit_song.notes,index,1)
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
			if (index != -1) array_delete(global.edit_song.notes,index,1)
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
			if (index != -1) global.edit_song.notes[index].length = max(0,(global.edit_song.notes[index][$"length"] ?? 0)-(keyboard_check(vk_shift) ? 0.1 : 1))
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
			if (index != -1) global.edit_song.notes[index].length = max(0,(global.edit_song.notes[index][$"length"] ?? 0)-(keyboard_check(vk_shift) ? 0.1 : 1))
			save()
		}
	}
}