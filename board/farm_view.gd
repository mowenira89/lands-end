class_name FarmView extends ColorRect
@onready var production: VBoxContainer = $VBoxContainer/HBoxContainer2/VBoxContainer/Production
@onready var extentions: VBoxContainer = $VBoxContainer/HBoxContainer2/VBoxContainer2/Extentions
@onready var field_1: Button = $VBoxContainer/HBoxContainer/Field1
@onready var field_2: Button = $VBoxContainer/HBoxContainer/Field2
@onready var field_3: Button = $VBoxContainer/HBoxContainer/Field3
@onready var field_4: Button = $VBoxContainer/HBoxContainer/Field4
@onready var field_5: Button = $VBoxContainer/HBoxContainer/Field5
@onready var field_6: Button = $VBoxContainer/HBoxContainer/Field6

var building:Building
@onready var buttons = [field_1,field_2,field_3,field_4,field_5,field_6]
var brown = "#7d4e3a"
var green = "#417f32"

func update_menu(b:Building):
	building=b
	set_crops()
	GM.board.switch_top_view(self)
	
func _update_menu():
	update_menu(building)

func set_crops():
	for x in range(0,5):
		if building.fields[x]!=null:
			buttons[x].text=building.fields[x].name	
			buttons[x].self_modulate=green
		else:
			buttons[x].text="Fallow"
			buttons[x].self_modulate=brown

func open_seed_selector(i:int):
	GM.board.seed_selector.update_menu(building,i)



func _on_field_4_pressed() -> void:
	open_seed_selector(3)
func _on_field_5_pressed() -> void:
	open_seed_selector(4)
func _on_field_6_pressed() -> void:
	open_seed_selector(5)
func _on_field_3_pressed() -> void:
	open_seed_selector(2)
func _on_field_2_pressed() -> void:
	open_seed_selector(1)
func _on_field_1_pressed() -> void:
	open_seed_selector(0)
