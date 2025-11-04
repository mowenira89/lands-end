class_name ObtainMenu extends ColorRect
@onready var grid: GridContainer = $MarginContainer/VBoxContainer/GridContainer

const OBTAIN_BUTTON = preload("res://menus/obtain_button.tscn")

var building:Building
var index:int

func update_menu(b:Building,i:int):
	building=b
	index=i
	for x in grid.get_children():
		x.queue_free()
	var territory = building.district_location.territory
	var options = []
	for x in territory.districts:
		if x.kind==District.KIND.WILD:
			if building.hunt:
				for s in x.biome.fauna:
					if s in territory.discovered_game:
						if s not in options:
							options.append(s)
			if building.fish:
				for s in x.biome.fish:
					if s in territory.discovered_game:
						if s not in options:
							options.append(s)
			if building.gather:
				for s in x.biome.flora:
					if s in territory.discovered_flora:
						if s not in options:
							options.append(s) 
	var bg = ButtonGroup.new()
	for x in options:
		var new_button = OBTAIN_BUTTON.instantiate()
		grid.add_child(new_button)
		new_button.species=x
		new_button.index=i
		new_button.emit_species.connect(change_obtaining)
		new_button.button_group=bg
	GM.board.switch_bottom_side(self)
	
func _update_menu():
	update_menu(building,index)

func change_obtaining(s:Species,i:int):
	building.obtaining[i]=s.name


func _on_button_pressed() -> void:
	GM.board.switch_back_bottom_side()
