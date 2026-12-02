if (async_load[?"status"]) {
	switch (async_load[?"id"]) {
		case edit_id:
			if (!file_exists($"songs/{async_load[?"result"]}.json")) file_copy("song_template.json",$"songs/{async_load[?"result"]}.json")
			global.edit_song_file = $"songs/{async_load[?"result"]}.json"
			global.edit_song = json_read(global.edit_song_file)
			room_goto(rm_song_editor)
			break
		case play_id:
			if (!file_exists($"songs/{async_load[?"result"]}.json")) {
				show_message_async(text.song_not_found)
				break
			}
			var song_file = $"songs/{async_load[?"result"]}.json"
			global.song = json_read(song_file)
			room_goto(rm_testsong)
			break
	}
}