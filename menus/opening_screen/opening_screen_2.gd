class_name OpeningScreen2 extends ColorRect
@onready var container: GridContainer = $MarginContainer/VBoxContainer/HBoxContainer

var follower = ["A Runaway Slave", "A Baker", "An Onion Farmer", "A Carrot Farmer", 
"A Miner", "A Leather Tanner", "A Medium", "A Shepherd", "A Cowboy", "An Outcast", 
"A Rebel", "A Nobody", "A Pervert", "An Exiled Prince", "A True Believer", 
"A Cattle Rancher", "A Lawyer", "A Fool", "A Real Go-Getter", "A Pharmacist", "An Herbalist",
"A Savage", "An Idiot", "A Brawny Man", "A Ruined Lady", "A Smart Lady", "A Hard Worker",
"A Metallurgist","A Blacksmith","A Weaver","A Seamstress","A Lost Hunter","A Survivalist"]

func _ready():
	update_menu()
		
func update_menu():
	for x in container.get_children():
		x.queue_free()
	for x in 10:
		var s = follower.pick_random()
		var label = Label.new()
		container.add_child(label)
		label.text=s

func _on_no_pressed() -> void:
	update_menu()


func _on_yes_pressed() -> void:
	var people = []
	for x in container.get_children():
		people.append(x.text)
	for x in people:
		big_match_statement(x)	
	visible=false
	GM.start_game()


func big_match_statement(x:String):
	match x:
		"A Baker":
			pass
		"An Onion Farmer":
			pass 
		"A Carrot Farmer":
			pass
		"A Miner":
			pass 
		"A Leather Tanner":
			pass
		"A Medium":
			pass
		"A Shepherd":
			pass
		"A Cowboy":
			pass
		"An Exiled Prince":
			pass 
		"A True Believer":
			pass
		"A Cattle Rancher":
			pass
		"A Pharmacist":
			pass
		"An Herbalist":
			pass
		"A Metallurgist":
			pass
		"A Blacksmith":
			pass
		"A Weaver":
			pass
		"A Seamstress":
			pass
		"A Hunter":
			pass
