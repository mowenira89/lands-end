class_name PeopleMenu extends ColorRect

var territory:Territory
const UNIT_ICON = preload("uid://dr613xonqt2ow")
@onready var friends: HBoxContainer = $MarginContainer/VBoxContainer/Friends
@onready var foes: HBoxContainer = $MarginContainer/VBoxContainer/Foes

func update_menu(t:Territory):
	territory=t
	for x in territory.NPCs:
		var new_icon = UNIT_ICON.instantiate()
		new_icon.create(x)
		if x.friendly:
			friends.add_child(new_icon)
		else:
			foes.add_child(new_icon)
