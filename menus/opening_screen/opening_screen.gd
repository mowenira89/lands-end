class_name OpeningScreen extends ColorRect

@onready var militancy: HSlider = $MarginContainer/VBoxContainer/HBoxContainer/Militancy
@onready var individualism: HSlider = $MarginContainer/VBoxContainer/HBoxContainer2/Individualism
@onready var creativity: HSlider = $MarginContainer/VBoxContainer/HBoxContainer3/Creativity
@onready var piety: HSlider = $MarginContainer/VBoxContainer/HBoxContainer4/Piety

func _on_button_pressed() -> void:
	GM.original_beliefs = Beliefs.new()
	var militancy=militancy.value/100
	var creativity=creativity.value/100
	var individualism=individualism.value/100
	var piety=piety.value/100
	GM.original_beliefs.stats[Beliefs.STATS.MILITANCY]=militancy
	GM.original_beliefs.stats[Beliefs.STATS.PIETY]=piety
	GM.original_beliefs.stats[Beliefs.STATS.CREATIVITY]=creativity
	GM.original_beliefs.stats[Beliefs.STATS.INDIVIDUALISM]=individualism
	visible=false
