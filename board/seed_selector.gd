class_name SeedSelector extends ColorRect

@onready var grid: GridContainer = $MarginContainer/VBoxContainer/GridContainer

var building:Building
var index:int

func update_menu(b:Building,i:int):
	building=b
	index=i
	for x in grid.get_children():
		x.queue_free()
	for x in GM.unlocked_crops:
		var new_button = Button.new()
		grid.add_child(new_button)
		new_button.text=x.name
		new_button.pressed.connect(func():seed_selected.call(new_button.text))
	GM.board.switch_bottom_side(self)
	
func _update_menu():
	update_menu(building,index)

func seed_selected(s:String):
	building.fields[index]=RM.crops[s]
	GM.board.switch_back_bottom_side()
	GM.update_menus.emit()


func _on_button_pressed() -> void:
	GM.board.switch_back_bottom_side()
