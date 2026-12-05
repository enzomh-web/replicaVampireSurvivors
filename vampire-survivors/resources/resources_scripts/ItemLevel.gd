extends Resource
class_name ItemLevel

@export var params: Dictionary
@export_multiline var description: String

func get_text() -> String:
	return description.format(params)
