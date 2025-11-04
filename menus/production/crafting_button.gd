class_name CraftingButton extends ColorRect

var recipe:Recipe
@onready var name_label: Label = $MarginContainer/HBoxContainer/Name
@onready var input: VBoxContainer = $MarginContainer/HBoxContainer/Input
@onready var output: VBoxContainer = $MarginContainer/HBoxContainer/Output
@onready var turns: Label = $MarginContainer/HBoxContainer/Turns

var for_slot_index:int

signal return_recipe

func create(r:Recipe,i:int):
	recipe=r
	for_slot_index=i
	name_label.text = recipe.name
	for x in recipe.input:
		var label = Label.new()
		input.add_child(label)
		label.text=str(recipe.input[x])+" "+x.name
	for x in recipe.output:
		var label = Label.new()
		output.add_child(label)
		label.text=str(recipe.output[x])+" "+x.name
	turns.text=str(recipe.turns)+" turns"
		



func _on_control_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Click"):
		return_recipe.emit(recipe)
		GM.board.switch_back_bottom_side()
		
func unselect():
	color="#000000"

func select():
	color="#417f32"
