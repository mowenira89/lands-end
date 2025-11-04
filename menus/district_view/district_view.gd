class_name DistrictView extends ColorRect

@onready var grid: GridContainer = $Grid
var territory:Territory

func _ready():
	var children = grid.get_children()
	for x in 8:
		children[x].district_pressed.connect(select_district)

func update_menu(t:Territory):
	var children = grid.get_children()
	for x in 8:
		children[x].create(t,x)	
	territory=t
	GM.board.switch_bottom_side(self)
	
func _update_menu():
	update_menu(territory)
	
	
func select_district(d:District):
	var children = grid.get_children()
	for x in children:
		x.unselect()
		if x.district==d:
			x.select()
	
func unselect_all():
	for x in grid.get_children():
		x.unselect()
	
func set_construction(i:int):
	grid.get_children()[i].set_construction()
