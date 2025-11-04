class_name GranaryButton extends Control
@onready var label: Label = $ColorRect/Label
@onready var color_rect: ColorRect = $ColorRect


signal granary_button_clicked
signal granary_button_right_clicked
var territory:Territory
var stuff:Stuff
var kind:String

func create(s:Stuff,t:Territory):
	territory=t
	stuff=s
	if stuff.qualities.has(Stuff.QUALITIES.FOOD):
		kind="Food"
	elif stuff.animal:
		kind="Animal"
	else:
		kind="Other"
	var num = str(int(territory.stockpile.stuff[s]))
	label.text = num + " "+s.name


func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Right Click"):
		granary_button_right_clicked.emit(self)
	elif event.is_action_released("Click"):
		granary_button_clicked.emit(self)

func find_index():
	if kind=="Other":
		return territory.stockpile.other_order.find(stuff)
	elif kind=="Animal":
		return territory.stockpile.animal_order.find(stuff)
	else:
		return territory.stockpile.food_order.find(stuff)

func allow():
	color_rect.color=GM.GREEN
	
func disallow():
	color_rect.color=GM.RED
