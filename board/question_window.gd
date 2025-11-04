class_name QuestionWindow extends ColorRect
@onready var question: RichTextLabel = $Panel/MarginContainer/VBoxContainer/Question

signal yes
signal no

func create(s:String):
	question.text=s

func _on_yes_pressed() -> void:
	yes.emit()
	queue_free()

func _on_no_pressed() -> void:
	no.emit()
	queue_free()
