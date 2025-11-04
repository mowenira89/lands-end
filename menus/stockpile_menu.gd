class_name StockpileMenu extends PanelContainer

@onready var granary: VBoxContainer = $VBoxContainer/HBoxContainer/Granary
@onready var storeroom: VBoxContainer = $VBoxContainer/HBoxContainer/Storeroom
@onready var animals: VBoxContainer = $VBoxContainer/HBoxContainer/Animals

const GRANARY_BUTTON = preload("res://menus/granary_button.tscn")
const STUFF_BUTTON = preload("res://menus/stockpile/stockpile_stuff_icon.tscn")
var territory:Territory

var first_food_clicked
var first_animal_clicked
var first_other_clicked

func update_menu(t:Territory):
	territory=t
	set_items()
	
func _update_menu():
	update_menu(territory)
	
func set_items():
	for x in granary.get_children():
		x.queue_free()
	for x in storeroom.get_children():
		x.queue_free()
	for x in animals.get_children():
		x.queue_free()
	for x in territory.stockpile.food_order:
		var label = GRANARY_BUTTON.instantiate()
		granary.add_child(label)
		label.create(x,territory)
		label.granary_button_clicked.connect(granary_button_clicked)
	for x in territory.stockpile.other_order:
		var label = GRANARY_BUTTON.instantiate()
		storeroom.add_child(label)
		label.create(x,territory)
		label.granary_button_clicked.connect(granary_button_clicked)
	for x in territory.stockpile.animal_order:
		var label = GRANARY_BUTTON.instantiate()
		animals.add_child(label)
		label.create(x,territory)
		label.granary_button_clicked.connect(granary_button_clicked)
	first_other_clicked=null
	first_animal_clicked=null
	first_other_clicked=null
		
			
func granary_button_clicked(x):
	match x.kind:
		"Other":
			if first_other_clicked==null:
				first_other_clicked=x
			else:
				var first_index = first_other_clicked.find_index()
				var second_index = x.find_index()
				var temp = first_other_clicked.stuff
				territory.stockpile.other_order[first_index]=x.stuff
				territory.stockpile.other_order[second_index]=temp
				set_items()
		"Food":
			if first_food_clicked==null:
				first_food_clicked=x
			else:
				var first_index = first_food_clicked.find_index()
				var second_index = x.find_index()
				var temp = first_food_clicked.stuff
				territory.stockpile.food_order[first_index]=x.stuff
				territory.stockpile.food_order[second_index]=temp
				set_items()
		"Animal":
			if first_animal_clicked==null:
				first_animal_clicked=x
			else:
				var first_index = first_animal_clicked.find_index()
				var second_index = x.find_index()
				var temp = first_animal_clicked.stuff
				territory.stockpile.animal_order[first_index]=x.stuff
				territory.stockpile.animal_order[second_index]=temp
				set_items()
				
				
func granary_button_right_clicked(x):
	if x.kind=="Food":
		if x.stuff in territory.edible_food:
			x.disallow()
			territory.edible_food.erase(x.stuff)
		else:
			x.allow()
			territory.edible_food.append(x.stuff)
