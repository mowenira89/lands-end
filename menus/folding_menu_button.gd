class_name FoldingMenuButton extends Button

signal emit_text

func _on_pressed() -> void:
	emit_text.emit(text)
