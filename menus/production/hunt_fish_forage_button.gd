class_name HuntFishForageButton extends Button

signal emit_info

func _on_toggled(toggled_on: bool) -> void:
	emit_info.emit([toggled_on, text])
	release_focus()
