@tool
extends EditorPlugin

func put_script(eid: String, script: String):
	var file := FileAccess.open("res://generated/" + eid + ".gd", FileAccess.WRITE)
	file.store_string("extends UserScript\n\nfunc user_script():\n\t%s" % "\n\t".join(script.split("\n")))
	file.close()

func build_map(filename: String):
	var map := JSON.parse_string(FileAccess.get_file_as_string("res://dat/"+filename))
	for level in map["levels"]:
		for entity in level["layerInstances"][0]["entityInstances"]:
			var eid = entity["iid"]
			for field in entity["fieldInstances"]:
				if field["__identifier"] != "Script":
					continue
				put_script(eid, field["__value"])

func clear_generated():
	var files := DirAccess.get_files_at("res://generated")
	for file in files:
		DirAccess.remove_absolute("res://generated/" + file)

func _build() -> bool:
	clear_generated()
	build_map("map.json")
	return true
