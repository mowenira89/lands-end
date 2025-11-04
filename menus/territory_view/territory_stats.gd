class_name TerritoryStats extends ColorRect
@onready var resources: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer/Resources
@onready var flora: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer2/Flora
@onready var fauna: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer3/Fauna
var territory:Territory

func update_menu(t:Territory):
	territory=t
	var r_string=""
	var flora_string=""
	var fauna_string=""
	for x in t.discovered_resources:
		r_string+=x.name+" ."
	for x in t.discovered_flora:
		flora_string+=x.name+" ."
	for x in t.discovered_game:
		fauna_string+=x.name+" ."
		
	resources.text=r_string
	flora.text=flora_string
	fauna.text=fauna_string
	
	GM.board.switch_top_view(self)

func _update_menu():
	update_menu(territory)
