function localize(key,file = "en.lang"){
	switch (typeof(key)) {
		case "string":
			return json_read(file)[$key]
		case "array":
			var text = {}
			var json = json_read(file)
			for (var i = 0; i < array_length(key); i++) {
				text[$key[i]] = json[$key[i]]
			}
			return text
	}
}