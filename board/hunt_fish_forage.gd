class_name HuntFishForageMenu extends ColorRect
@onready var grid: GridContainer = $MarginContainer/VBoxContainer/GridContainer

var building:Building
var setting:String
var permitted=[]
const HUNTFISHFORAGEBUTTON=preload("res://menus/production/hunt_fish_forage_button.tscn")


func update_menu(b:Building, s:String):
	setting=s
	building=b
	for x in grid.get_children():
		x.queue_free()
	var src = []
	var territory = building.district_location.territory
	
	match setting:
		"Hunt":
			src = territory.discovered_game
			permitted=building.allowed_game
		"Fish":
			src = territory.discovered_fish
			permitted=building.allowed_fish
		"Gather":
			src = territory.discovered_forage
			permitted=building.allowed_gatherables
	var anything_button = HUNTFISHFORAGEBUTTON.instantiate()
	grid.add_child(anything_button)
	anything_button.text="Anything"
	match setting:
		"Hunt":
			if building.hunt_anything:
				anything_button.button_pressed=true
		"Gather":
			if building.gather_anything:
				anything_button.button_pressed=true
		"Fish":
			if building.fish_anything:
				anything_button.button_pressed=true
	anything_button.emit_info.connect(button_pressed)
	for x in src:
		var button = HUNTFISHFORAGEBUTTON.instantiate()
		grid.add_child(button)
		button.text=x.name
		if x in permitted:
			button.button_pressed=true
		button.emit_info.connect(button_pressed)
	
	
	GM.board.switch_bottom_side(self)
	
	
func _update_menu():
	update_menu(building,setting)
		
func button_pressed(t):
	if t[1]=="Anything":
		match setting:
			"Hunt":
				building.hunt_anything=t[0]
			"Fish":
				building.fish_anything=t[0]
			"Gather":
				building.gather_anything=t[0]		
	else:
		match setting:
			"Hunt":
				if t[0]:
					building.allowed_game.append(RM.species[t[1]])
				else:
					building.allowed_game.erase(RM.species[t[1]])
			"Fish":
				if t[0]:
					building.allowed_fish.append(RM.species[t[1]])
				else:
					building.allowed_fish.erase(RM.species[t[1]])
			"Gather":
				if t[0]:		
					building.allowed_gatherables.append(RM.stuff[t[1]])
				else:
					building.allowed_gatherables.erase(RM.stuff[t[1]])					


func _on_button_pressed() -> void:
	GM.board.switch_back_bottom_side()
