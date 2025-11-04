class_name WorkshopView extends ColorRect

@onready var production: VBoxContainer = $VBoxContainer/HBoxContainer/Production/Production
@onready var extentions: VBoxContainer = $VBoxContainer/HBoxContainer/Extentions/Extentions
var building:Building

const EXT_SLOT = preload("res://menus/extention_slot.tscn")
const FOLDING_MENU_BUTTON = preload("res://menus/folding_menu_button.tscn")
const FOLDABLE = preload("res://board/foldable_container.tscn")
@onready var field_hbox: HBoxContainer = $VBoxContainer/HBoxContainer2

@onready var field_1: Button = $VBoxContainer/HBoxContainer2/Field1
@onready var field_2: Button = $VBoxContainer/HBoxContainer2/Field2
@onready var field_3: Button = $VBoxContainer/HBoxContainer2/Field3
@onready var field_4: Button = $VBoxContainer/HBoxContainer2/Field4
@onready var field_5: Button = $VBoxContainer/HBoxContainer2/Field5
@onready var field_6: Button = $VBoxContainer/HBoxContainer2/Field6
@onready var field_buttons = [field_1,field_2,field_3,field_4,field_5,field_6]

var brown = "#7d4e3a"
var green = "#417f32"

func update_menu(b:Building):
	building=b
	set_production()
	if building.building_type==Building.TYPE.FARM:
		set_crops()	
	else:
		for x in field_buttons:
			x.visible=false
		field_hbox.visible=false
	set_extentions()
	GM.board.switch_top_view(self)
	
		
func _update_menu():
	update_menu(building)
		
func recieve_text(s:int):
	var activity = production.get_children()[s].title
	if activity in ["Hunt","Fish","Gather","Obtain","Chop Wood"]:
		building.producing_this_turn[s]=activity
	var word = activity.split(" ")[0]
	if word == "Obtain":
		GM.board.obtain_menu.update_menu(building,s)
	elif word in ["Hunt", "Fish", "Gather"]:
		GM.board.hunt_fish_forage.update_menu(building,word)
	elif word=="Chop":
		pass
	else:
		GM.board.production_menu.update_menu(building,s)

func set_production():
	for x in production.get_children():
		x.queue_free()
	for x in building.production_slots:
		var new_production = FOLDABLE.instantiate()
		production.add_child(new_production)
		var s:Array[String]=[]
		if building.hunt:
			s.append("Hunt")
		if building.gather:
			s.append("Gather")
		if building.fish:
			s.append("Fish")
		if building.chop_wood:
			s.append("Chop Wood")
		if building.hunt or building.fish or building.gather:
			s.append("Obtain")
		s.append("Craft")
			
		
		new_production.create(x,s,building)
		new_production.emit_activity.connect(recieve_text)
		var title = building.get_activity(x)
		if title:
			new_production.title=title
		else:
			new_production.title="---"
		if title=="Obtain":
			new_production.title="Obtain "+building.obtaining[x]
		if title=="Craft":
			new_production.title=building.producing_this_turn[x].name
			
func set_crops():
	field_hbox.visible=true
	for x in building.fields.size():
		field_buttons[x].visible=true
		
	for x in range(0,building.fields.size()):
		if building.fields[x]!=null:
			field_buttons[x].text=building.fields[x].name	
			field_buttons[x].self_modulate=green
		else:
			field_buttons[x].text="Fallow"
			field_buttons[x].self_modulate=brown

func _on_button_pressed() -> void:
	GM.board.switch_back_top_view()


func open_seed_selector(i:int):
	GM.board.seed_selector.update_menu(building,i)



func _on_field_1_pressed() -> void:
	open_seed_selector(0)
func _on_field_2_pressed() -> void:
	open_seed_selector(1)
func _on_field_3_pressed() -> void:
	open_seed_selector(2)
func _on_field_4_pressed() -> void:
	open_seed_selector(3)
func _on_field_5_pressed() -> void:
	open_seed_selector(4)
func _on_field_6_pressed() -> void:
	open_seed_selector(5)

func set_extentions():
	for x in extentions.get_children():
		x.queue_free()
	for x in building.upgrade_slots:
		var new_button = EXT_SLOT.instantiate()
		extentions.add_child(new_button)
		new_button.create(building,x)
		new_button.unselect.connect(unselect_extentions)

func unselect_extentions(z=null):
	for x in extentions.get_children():
		x._unselect()
	if z!=null:
		z.select()
