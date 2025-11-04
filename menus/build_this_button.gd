class_name BuildThisButton extends TextureButton

var building:Building

signal emit_building

func create(b:Building):
	building=b
	texture_normal=building.image


func _on_pressed() -> void:
	emit_building.emit(building)
