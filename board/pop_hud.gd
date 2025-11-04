class_name PopHud extends ColorRect

@onready var monks: PopNum = $MarginContainer/HBoxContainer/VBoxContainer5/Monks
@onready var monks_2: PopNum = $MarginContainer/HBoxContainer/VBoxContainer5/Monks2
@onready var soldiers: PopNum = $MarginContainer/HBoxContainer/VBoxContainer2/Soldiers
@onready var soldiers_2: PopNum = $MarginContainer/HBoxContainer/VBoxContainer2/Soldiers2
@onready var artists: PopNum = $MarginContainer/HBoxContainer/VBoxContainer3/Artists
@onready var artists_2: PopNum = $MarginContainer/HBoxContainer/VBoxContainer3/Artists2
@onready var follower: PopNum = $MarginContainer/HBoxContainer/VBoxContainer4/Follower
@onready var follower_2: PopNum = $MarginContainer/HBoxContainer/VBoxContainer4/Follower2


var territory:Territory

func update_menu(t:Territory):
	territory=t
	var breakdown = t.population.get_population_breakdown()
	var jobs = t.jobs	 

	monks.set_num(clamp(breakdown[Population.CLASS.MONK]-jobs[Population.CLASS.MONK],0,breakdown[Population.CLASS.MONK]-jobs[Population.CLASS.MONK]))	
	monks_2.set_num(jobs[Population.CLASS.MONK])
	if int(monks_2.text)>breakdown[Population.CLASS.MONK]:
		monks_2.add_theme_color_override("font_color",GM.RED)
	else:
		monks_2.add_theme_color_override("font_color",Color.WHITE)
		
	soldiers.set_num(clamp(breakdown[Population.CLASS.SOLDIER]-jobs[Population.CLASS.SOLDIER],0,breakdown[Population.CLASS.SOLDIER]-jobs[Population.CLASS.SOLDIER]))	
	soldiers_2.set_num(jobs[Population.CLASS.SOLDIER])
	if int(soldiers_2.text)>breakdown[Population.CLASS.SOLDIER]:
		soldiers_2.add_theme_color_override("font_color",GM.RED)
	else:
		soldiers_2.add_theme_color_override("font_color",Color.WHITE)

	artists.set_num(clamp(breakdown[Population.CLASS.ARTIST]-jobs[Population.CLASS.ARTIST],0,breakdown[Population.CLASS.ARTIST]-jobs[Population.CLASS.ARTIST]))	
	artists_2.set_num(jobs[Population.CLASS.ARTIST])
	if int(artists_2.text)>breakdown[Population.CLASS.ARTIST]:
		artists_2.add_theme_color_override("font_color",GM.RED)
	else:
		artists_2.add_theme_color_override("font_color",Color.WHITE)

	follower.set_num(clamp(breakdown[Population.CLASS.FOLLOWER]-jobs[Population.CLASS.FOLLOWER],0,breakdown[Population.CLASS.FOLLOWER]-jobs[Population.CLASS.FOLLOWER]))	
	follower_2.set_num(jobs[Population.CLASS.FOLLOWER])
	if int(follower_2.text)>breakdown[Population.CLASS.FOLLOWER]:
		follower_2.add_theme_color_override("font_color",GM.RED)
	else:
		follower_2.add_theme_color_override("font_color",Color.WHITE)

	

func _update_menu():
	update_menu(territory)
