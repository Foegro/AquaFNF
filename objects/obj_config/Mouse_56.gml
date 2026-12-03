if (point_in_rectangle(mouse_x,mouse_y,16,16,16+16,16+16)) {
	global.downscroll = !global.downscroll
	ini_open("config.ini")
	ini_write_real("Gameplay","downscroll",global.downscroll)
	ini_close()
}
if (point_in_rectangle(mouse_x,mouse_y,16,16+32,16+16,16+16+32)) {
	global.right_side = !global.right_side
	ini_open("config.ini")
	ini_write_real("Gameplay","right_side",global.right_side)
	ini_close()
}
if (point_in_rectangle(mouse_x,mouse_y,16,16+32*2,16+16,16+16+32*2)) {
	global.botplay = !global.botplay
	ini_open("config.ini")
	ini_write_real("Gameplay","botplay",global.botplay)
	ini_close()
}
if (point_in_rectangle(mouse_x,mouse_y,16,480-32-8-32,16+16,480-32+8-32)) {
	edit_id = get_string_async(text.select_song_edit,"")
}
if (point_in_rectangle(mouse_x,mouse_y,16,480-32-8,16+16,480-32+8)) {
	play_id = get_string_async(text.select_song_play,"")
}
if (point_in_rectangle(mouse_x,mouse_y,320+16,16,320+16+16,16+16)) {
	editing_keybind = "left"
}
if (point_in_rectangle(mouse_x,mouse_y,320+16,16+32,320+16+16,16+16+32)) {
	editing_keybind = "down"
}
if (point_in_rectangle(mouse_x,mouse_y,320+16,16+32*2,320+16+16,16+16+32*2)) {
	editing_keybind = "up"
}
if (point_in_rectangle(mouse_x,mouse_y,320+16,16+32*3,320+16+16,16+16+32*3)) {
	editing_keybind = "right"
}