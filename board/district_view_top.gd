class_name DistrictViewTop extends ColorRect

var district:District
@onready var resources: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer/Resources
@onready var flora: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer2/Flora
@onready var fauna: RichTextLabel = $MarginContainer/VBoxContainer/HBoxContainer3/Fauna
@onready var district_label: Label = $MarginContainer/VBoxContainer/DistrictLabel
@onready var survey_button: Button = $MarginContainer/HBoxContainer/SurveyButton
@onready var build: Button = $MarginContainer/HBoxContainer/Build

signal show_build_menu

func _ready():
	GM.next_turn_start.connect(untoggle)

func update_menu(d:District):
	district=d
	district_label.text=District.KIND.keys()[district.kind]+" "+Biome.TERRAIN.keys()[district.biome.terrain]
	build.visible=true
	if !district.surveyed:
		district_label.text="WILD?"
		resources.text="???"
		flora.text="???"
		fauna.text="???"
		survey_button.visible=true
	else:
		var r_string=""
		var flora_string=""
		var fauna_string=""
		for x in district.biome.mineables:
			r_string+=x.name+"  "
		for x in district.biome.forage:
			r_string+=x.name+"  "
		for x in district.biome.fauna:
			fauna_string+=x.name+"  "
		for x in district.biome.flora:
			flora_string+=x.name+"  "
		resources.text=r_string
		flora.text=flora_string
		fauna.text=fauna_string
		survey_button.visible=false
	if district.territory not in GM.owned_territories.values():
		survey_button.visible=false
		build.visible=false
	if GM.territory_buttons[district.territory.cell].travelers.visible:
		build.visible=true
		survey_button.visible=true
	if district.building:
		build.visible=false
		
	GM.board.switch_top_view(self)

func _update_menu():
	update_menu(district)

func _on_button_2_pressed() -> void:
	GM.board.switch_back_top_view()

func _on_survey_button_toggled(toggled_on: bool) -> void:
	if toggled_on:
		var event = Event.new()
		var e = SurveyEffect.new()
		e.district=district
		event.effects.append(e)
		var id_string = district.territory.name+"_survey"
		event.id=id_string
		GM.add_event(event)
	else:
		var s = district.territory.name+"_survey"
		for x in GM.event_queue:
			if x.id==s:
				x.remove()


func _on_build_pressed() -> void:
	GM.board.build_menu.update_menu(district)

func untoggle():
	survey_button.button_pressed=false
