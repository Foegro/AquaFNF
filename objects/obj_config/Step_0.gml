if (keyboard_check_pressed(vk_anykey)) {
	if (editing_keybind != "") {
		global.controls[$editing_keybind] = keyboard_lastkey
		ini_open("config.ini")
		ini_write_real("Controls",editing_keybind,keyboard_lastkey)
		ini_close()
		editing_keybind = ""
	}
}