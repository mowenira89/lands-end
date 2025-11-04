class_name UnitIcon extends TextureRect
@onready var travel_icon: ColorRect = $TravelIcon

@export var unit:Unit

func create(u:Unit):
	unit=u
	if unit.person:
		texture=unit.leader.image
	else:
		texture=load("res://images/npc_images/anonymous.png")
	if unit.traveling:
		travel_icon.visible=true
	else:
		travel_icon.visible=false
