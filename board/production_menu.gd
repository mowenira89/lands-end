class_name ProductionMenu extends ColorRect
@onready var vbox: VBoxContainer = $VBox

const CRAFTING_BUTTON = preload("res://menus/production/crafting_button.tscn")

var building:Building
var index:int

const unselected = Color(Color.BLACK)
const selected = "#272727"

func update_menu(b:Building,i:int):
	building=b
	index=i
	var recipes = building.this_building_recipes.values()
	for x in vbox.get_children():
		x.queue_free()
	for x in recipes:
		if x.unlocked:
			var button = CRAFTING_BUTTON.instantiate()
			vbox.add_child(button)
			button.create(x,i)
			button.return_recipe.connect(get_recipe)
			if building.producing_this_turn[index] is Recipe and x==building.producing_this_turn[index]:
				button.select()
	GM.board.switch_bottom_side(self)
			
func _update_menu():
	update_menu(building,index)
			
func get_recipe(r:Recipe):
	if building.producing_this_turn[index]==r:
		pass
	else:
		building.producing_this_turn[index]=r
		building.turn_til_recipe_completes[index]=r.turns
	GM.board.switch_back_bottom_side()
	GM.board.workshop_view._update_menu()
