class_name ObtainButton extends Button

var species:Species
var index:int
signal emit_species

func _on_pressed() -> void:
	emit_species.emit(species,index)
