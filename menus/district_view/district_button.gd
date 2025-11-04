class_name DistrictButton extends ColorRect
@onready var building_button: TextureButton = $BuildingButton
@onready var construction: ColorRect = $BuildingButton/Construction
@onready var label: Label = $BuildingButton/Construction/Label
@onready var frame: TextureRect = $Frame

@export var territory:Territory
@export var district:District

const QUESTION = preload("res://board/question_window.tscn")
signal district_pressed

var district_colors = {
	District.KIND.WILD:"#956666",
	District.KIND.AGRICULTURE:"#59a542",
	District.KIND.SACRED:"#d0c263"
}

func create(t:Territory,i:int):
	territory=t
	district=territory.districts[i]
	if !district.building:
		building_button.mouse_filter=Control.MOUSE_FILTER_PASS
		building_button.texture_normal=null
	else:
		building_button.mouse_filter=Control.MOUSE_FILTER_STOP
		building_button.texture_normal=district.building.image
		
	if district.surveyed:
		color=district_colors[district.kind] 
		
	if district.construction>0:
		set_construction()
	else:
		construction.visible=false



func _on_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Click"):
		district_pressed.emit(district)

func select():
	frame.visible=true
	
func unselect():
	frame.visible=false


func _on_building_button_pressed() -> void:
	if building_button.texture_normal==null:
		pass
	else:
		match district.building.building_type:
			Building.TYPE.CAMP:
				GM.board.workshop_view.update_menu(district.building) 
			Building.TYPE.FARM:
				GM.board.workshop_view.update_menu(district.building)
		
func set_construction():
	construction.visible=true
	label.text=str(district.construction)


func _on_construction_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Right Click"):
		cancel_build()
		
func cancel_build():
	var s = "build"+district.territory.name+str(district.index)
	for x in GM.event_queue:
		if x.id==s:
			x.remove()
			break


func _on_building_button_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Right Click"):
		var q = QUESTION.instantiate()
		get_tree().get_first_node_in_group("CanvasLayer").add_child(q)
		q.yes.connect(destroy_building)
		q.create("Destroy "+district.building.name+"? You will lose all experience and recover half construction costs.")
		
func destroy_building():
	district.building.destroy()
