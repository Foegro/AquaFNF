function localize_keybind(key){
	if ((key >= ord("A") && key <= ord("Z")) || (key >= ord("0") && key <= ord("9"))) return chr(key)
	var locs = localize("keybinds")
	if (key >= vk_f1 && key <= vk_f12) return string(locs.f,key-vk_f1+1)
	if (key >= vk_numpad0 && key <= vk_numpad9) return string(locs.numpad,key-vk_numpad0+1)
	switch (key) {
		case vk_left:
			return locs.left
		case vk_down:
			return locs.down
		case vk_up:
			return locs.up
		case vk_right:
			return locs.right
		case vk_add:
			return locs.add
		case vk_alt:
			return locs.alt
		case vk_backspace:
			return locs.backspace
		case vk_control:
			return locs.ctrl
		case vk_decimal:
			return locs.decimal
		case vk_delete:
			return locs[$"delete"]
		case vk_divide:
			return locs.divide
		case vk_end:
			return locs[$"end"]
		case vk_enter:
			return locs.enter
		case vk_escape:
			return locs.esc
		case vk_home:
			return locs.home
		case vk_insert:
			return locs.insert
		case vk_multiply:
			return locs.multiply
		case vk_pagedown:
			return locs.page_down
		case vk_pageup:
			return locs.page_up
		case vk_pause:
			return locs.pause
		case vk_printscreen:
			return locs.print
		case vk_return:
			return locs[$"return"]
		case vk_shift:
			return locs.shift
		case vk_space:
			return locs.space
		case vk_subtract:
			return locs.substract
		case vk_tab:
			return locs.tab
		default:
			return string(locs.key,key)
	}
}