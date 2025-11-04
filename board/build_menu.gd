class_name BuildMenu extends ColorRect

@onready var potential_buildings: GridContainer = $MarginContainer/VBoxContainer/HBoxContainer/PotentialBuildings

const BUILD_THIS_BUTTON = preload("res://menus/build_menu/build_this_button.tscn")
@onready var building_name: Label = $MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/BuildingName
@onready var building_image: TextureRect = $MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/BuildingImage
@onready var building_details: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/BuildingDetails
@onready var button: Button = $MarginContainer/VBoxContainer/HBoxContainer/VBoxContainer/Button

var district:District
var selected_building:Building

func update_menu(d:District):
	district=d
	populate_buildings()
	building_name.text=""
	building_image.texture=null
	building_details.text=""
	button.visible=false
	GM.board.switch_top_view(self)

func _update_menu():
	update_menu(district)

func populate_buildings():
	for x in potential_buildings.get_children():
		x.queue_free()
	for x in GM.unlocked_buildings:
		if x.upgrade_only:
			continue
		var proceed=true
		for y in x.build_conditions:
			proceed=y.check(district)
			if !proceed: break
		if !proceed: continue	
		var nb = BUILD_THIS_BUTTON.instantiate()
		potential_buildings.add_child(nb)
		nb.create(x)
		nb.emit_building.connect(display)
		
func display(b:Building):
	building_name.text=b.name
	building_image.texture=b.image
	var s = b.desc+"\n\n"
	if b.pop_cap>0:
		s+="Population Capacity: "+str(b.pop_cap)+"\n\n"
	s+="To Build:\n"
	for x in b.construction_cost:
		var amt = str(b.construction_cost[x])
		s+=amt+" "+x.name+"\n"
	for x in b.construcion_staff:
		s+=str(b.construcion_staff[x])+" "+Population.CLASS.keys()[x]+". "
	s+="\n\nTo Staff: "
	for x in b.staff:
		s+=str(b.staff[x])+" "+Population.CLASS.keys()[x]+". "
	building_details.text=s
	selected_building=b
	button.visible=true
	
func build():
	if selected_building:
		if check_building_materials():
			if check_building_staff():
				var new_event=Event.new()
				new_event.create(selected_building.turns_to_build)
				new_event.id="build"+district.territory.name+str(district.index)
				var e = BuildEffect.new()
				e.building=selected_building
				e.district=district
				new_event.effects.append(e)
				GM.add_event(new_event)
				GM.board.switch_back_top_view()
			else:
				GM.alert.emit("Not enough builders.")
		else:
			GM.alert.emit("Not enough materials.")
		
func check_building_materials():
	for x in selected_building.construction_cost:
		var s = district.territory.stockpile.check_stuff_amount(x, selected_building.construction_cost[x])
		if !s: 
			return false
	return true

func check_building_staff():
	for x in selected_building.construcion_staff:
		var num = selected_building.construcion_staff[x]
		var s = district.territory.population.get_persons(x)
		var jobs= district.territory.jobs[x]
		if jobs+num>s:
			return false
	return true


func _on_button_pressed() -> void:
	build()


func _on_x_pressed() -> void:
	GM.board.switch_back_top_view()
