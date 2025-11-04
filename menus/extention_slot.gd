class_name ExtentionSlot extends Control

@onready var texture_rect: TextureRect = $TextureRect
@onready var color_rect: ColorRect = $ColorRect
@onready var label: Label = $ColorRect/Label
@onready var frame: TextureRect = $Frame

@export var building:Building
@export var extention:Building
@export var index:int

signal unselect

func create(b:Building,i:int):
	building=b
	index=i
	extention = building.extentions[i]
	if extention!=null:
		texture_rect.texture=extention.image
		texture_rect.visible=true
	if building.extention_construction[index]>0:
		color_rect.visible=true
		label.text=str(building.extention_construction[index])	

func _unselect():
	frame.visible=false
	
func select():
	frame.visible=true

func _on_button_pressed() -> void:
	GM.board.extention_panel.update_menu(building,index)
	unselect.emit(self)


func _on_color_rect_gui_input(event: InputEvent) -> void:
	if event.is_action_released("Right Click"):
		var id=building.resource_name+str(index)+"building extention"
		for x in GM.event_queue:
			if x.id==id:
				x.remove()
	
