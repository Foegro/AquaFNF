if (note_editor) {
	draw_set_halign(fa_center)
	draw_text(640/4,8,text.player)
	draw_text(640*3/4,8,text.enemy)
	draw_set_halign(fa_left)
	var yy = 64
	draw_sprite_ext(spr_arrow_goal,0,640/4-32-64,yy,1,1,180,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640/4-32,yy,1,1,270,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640/4+32,yy,1,1,90,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640/4+32+64,yy,1,1,0,c_white,1)

	draw_sprite_ext(spr_arrow_goal,0,640*3/4-32-64,yy,1,1,180,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640*3/4-32,yy,1,1,270,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640*3/4+32,yy,1,1,90,c_white,1)
	draw_sprite_ext(spr_arrow_goal,0,640*3/4+32+64,yy,1,1,0,c_white,1)
	
	draw_sprite_ext(spr_arrow,0,320,480/2-64-32,0.5,0.5,0,c_white,0.25+0.75*(note_mode == note_modes.place))
	draw_set_alpha(0.25+0.75*(note_mode == note_modes.place))
	draw_rectangle(320-24,480/2-64-32-24,320+24,480/2-64-32+24,true)
	
	draw_sprite_ext(spr_arrow_trail,0,320,480/2-64+32-16,1,1,0,c_white,0.25+0.75*(note_mode == note_modes.extend))
	draw_set_alpha(0.25+0.75*(note_mode == note_modes.extend))
	draw_rectangle(320-24,480/2-64+32-24,320+24,480/2-64+32+24,true)
	
	draw_set_alpha(1)
	
	draw_sprite_ext(playing ? spr_pause : spr_play,0,320,480/2+32,0.5,0.5,0,c_white,1)
	draw_rectangle(320-24,480/2+32-24,320+24,480/2+32+24,true)
	
	draw_sprite_ext(spr_help,0,320,480/2+32+64,0.5,0.5,0,c_white,1)
	draw_rectangle(320-24,480/2+32-24+64,320+24,480/2+32+24+64,true)
	
	draw_sprite_ext(spr_back,0,320,480/2+32+64*2,0.5,0.5,0,c_white,1)
	draw_rectangle(320-24,480/2+32-24+64*2,320+24,480/2+32+24+64*2,true)
	
	var arrow_colors = [
		make_colour_rgb(93,36,200),
		make_colour_rgb(70,83,245),
		make_colour_rgb(50,160,222),
		make_colour_rgb(147,60,188),
	]
	var plr_surf = surface_create(64*4,480-96)
	surface_set_target(plr_surf)
	draw_line(1,0,0,480-96)
	draw_line(64,0,64,480-96)
	draw_line(64*2,0,64*2,480-96)
	draw_line(64*3,0,64*3,480-96)
	draw_line(64*4,0,64*4,480-96)
	draw_line_width(0,1-scroll,64*4,1-scroll,3)
	draw_set_alpha(0.75)
	for (var i = (64-scroll)%64; i <= (480-96); i += 64) {
		draw_line(0,i,64*4,i)
	}
	draw_set_alpha(1)
	for (var i = 0; i < array_length(global.edit_song.notes); i++) {
		var arrow = global.edit_song.notes[i]
		if (arrow.side == sides.enemy) continue
		var angle
		switch (arrow.dir) {
			case dirs.left:
				angle = 180
				break
			case dirs.down:
				angle = 270
				break
			case dirs.up:
				angle = 90
				break
			case dirs.right:
				angle = 0
				break
		}
		if ((arrow[$"length"] ?? 0) != 0) draw_sprite_ext(spr_arrow_trail,0,32+64*arrow.dir,arrow.distance*global.edit_song.note_speed-scroll,1,arrow.length*global.edit_song.note_speed/64,0,arrow_colors[arrow.dir],1)
		draw_sprite_ext(spr_arrow,0,32+64*arrow.dir,arrow.distance*global.edit_song.note_speed-scroll,1,1,angle,arrow_colors[arrow.dir],1)
	}
	surface_reset_target()
	draw_surface(plr_surf,640/4-32-64-32,96)
	surface_free(plr_surf)
	var enemy_surf = surface_create(64*4,480-96)
	surface_set_target(enemy_surf)
	draw_line(1,0,0,480-96)
	draw_line(64,0,64,480-96)
	draw_line(64*2,0,64*2,480-96)
	draw_line(64*3,0,64*3,480-96)
	draw_line(64*4,0,64*4,480-96)
	draw_line_width(0,1-scroll,64*4,1-scroll,3)
	draw_set_alpha(0.75)
	for (var i = (64-scroll)%64; i <= (480-96); i += 64) {
		draw_line(0,i,64*4,i)
	}
	draw_set_alpha(1)
	for (var i = 0; i < array_length(global.edit_song.notes); i++) {
		var arrow = global.edit_song.notes[i]
		if (arrow.side == sides.player) continue
		var angle
		switch (arrow.dir) {
			case dirs.left:
				angle = 180
				break
			case dirs.down:
				angle = 270
				break
			case dirs.up:
				angle = 90
				break
			case dirs.right:
				angle = 0
				break
		}
		if ((arrow[$"length"] ?? 0) != 0) draw_sprite_ext(spr_arrow_trail,0,32+64*arrow.dir,arrow.distance*global.edit_song.note_speed-scroll,1,arrow.length*global.edit_song.note_speed/64,0,arrow_colors[arrow.dir],1)
		draw_sprite_ext(spr_arrow,0,32+64*arrow.dir,arrow.distance*global.edit_song.note_speed-scroll,1,1,angle,arrow_colors[arrow.dir],1)
	}
	surface_reset_target()
	draw_surface(enemy_surf,640*3/4-32-64-32,96)
	surface_free(enemy_surf)
} else {
	draw_set_valign(fa_middle)
	draw_rectangle(16,480/3-32-8,32,480/3-32+8,true)
	draw_text(32+8,480/3-32,string(text.song,global.edit_song.song))
	draw_rectangle(16,480/3-8,32,480/3+8,true)
	draw_text(32+8,480/3,string(text.player_voice,global.edit_song.player_voice))
	draw_rectangle(16,480/3+32-8,32,480/3+32+8,true)
	draw_text(32+8,480/3+32,string(text.enemy_voice,global.edit_song.enemy_voice))

	draw_rectangle(16,480*2/3-16-8,32,480*2/3-16+8,true)
	draw_text(32+8,480*2/3-16,string(text.note_speed,global.edit_song.note_speed))
	draw_rectangle(16,480*2/3+16-8,32,480*2/3+16+8,true)
	draw_text(32+8,480*2/3+16,text.note_editor)
	draw_rectangle(16,480*2/3+16+32-8,32,480*2/3+16+32+8,true)
	draw_text(32+8,480*2/3+16+32,text.back)
	draw_set_valign(fa_top)
}