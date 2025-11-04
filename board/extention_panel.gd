class_name ExtentionPanel extends ColorRect

@onready var grid: GridContainer = $MarginContainer/VBoxContainer/GridContainer
var building:Building
var index:int

func update_menu(b:Building,i:int):
	building=b
	index=i
	for x in building.upgrade_buildings:
		if x in GM.unlocked_buildings:
			var button = Button.new()
			grid.add_child(button)
			button.text=x.name
			button.pressed.connect(func():process_upgrade.call(button.text))
	GM.board.switch_bottom_side(self)

func _update_menu():
	update_menu(building,index)

func process_upgrade(s:String):
	var u = RM.buildings[s]
	var stockpile = building.district_location.territory.stockpile
	var t = building.district_location.territory
	var proceed=true
	for x in u.construction_cost:
		proceed = stockpile.check_stuff_amount(x,u.construction_cost[x])
		if !proceed:
			GM.alert.emit("Not enough building materials.")
			return false
	for x in u.construcion_staff:
		if t.population.people[x]-u.construction_staff[x]<0:
			GM.alert.emit("Not enough builders.")
			return false
	var new_effect = BuildExtentionEffect.new()
	new_effect.building=building
	new_effect.index=index
	new_effect.extention=u
	var event = Event.new()
	event.create(u.turns_to_build)
	event.effects.append(new_effect)
	event.id=building.resource_name+str(index)+"building extention"
	GM.add_event(event)
	GM.board.workshop_view.unselect_extentions()
	GM.board.switch_back_bottom_side()
	GM.update_menus.emit()

func _on_button_pressed() -> void:
	GM.board.switch_back_bottom_side()
	GM.board.workshop_view.unselect_extentions()
