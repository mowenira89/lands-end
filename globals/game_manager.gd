extends Node


enum months {VERDUS, SPRINGSHINE, HIGHSUN, EQUINOXIA, HARVEST, FALLOWFELL, DREAMTIME, FIMBUL, THAWBRAWN}
var current_month=0

var original_beliefs:Beliefs
var current_beliefs:Beliefs
#empire-wide stats
var empire_stats={}

var territories:Dictionary[Vector2i,Territory]

var owned_territories:Dictionary[Vector2i,Territory]

var territory_buttons:Dictionary[Vector2i,TerritoryButton]

var unlocked_buildings:Array[Building]
var unlocked_recipes:Array[Recipe]
var unlocked_crops:Array[Crop]

@onready var camera: Camera
var demo:bool=true

signal send_message
signal next_turn_start
signal move_camera
signal update_menus
signal alert

var board:Board
var turn:int = 0

var event_queue:Array[Event]

const GREEN="#417f32"
const RED="#c12546"

func start_game():
	var c = GM.territories.keys().pick_random()
	var t = GM.territories[c]
	owned_territories[c]=t
	territory_buttons[c].take_possession(t) #this sets the frame on the button
	camera.find_cell(c)
	owned_territories[c].population.change_persons(Population.CLASS.FOLLOWER,10)
	owned_territories[c].population.people[Population.CLASS.FOLLOWER].beliefs=GM.original_beliefs.duplicate()
	unlocked_buildings.append(RM.buildings["Camp"])
	board.camera.dont_zoom=false
	owned_territories[c].stockpile.add_stuff(RM.stuff["Wood"],20)
	owned_territories[c].stockpile.add_stuff(RM.stuff["Canvas"],20)
	if demo:
		owned_territories[c].districts[0].building=RM.buildings["Farm"].duplicate()
		owned_territories[c].districts[0].building.init(owned_territories[c].districts[0])
		for x in RM.crops.values():
			unlocked_crops.append(x)
		owned_territories[c].districts[1].building=RM.buildings["Camp"].duplicate()
		owned_territories[c].districts[1].building.init(owned_territories[c].districts[1])
		for x in RM.buildings.values():
			unlocked_buildings.append(x)
		owned_territories[c].population.change_persons(Population.CLASS.FOLLOWER,30)


func end_turn():
	
	for x in owned_territories.values():
		for y in x.districts:
			if y.building!=null:
				y.building.end_turn()
	
	for x in event_queue:
		x.end_turn()
	turn+=1
	current_month+=1
	if current_month==months.size():
		current_month=0
	next_turn_start.emit()

func unlock_building(b:String):
	var z = RM.buildings[b]
	if z not in unlocked_buildings:
		unlocked_buildings.append(z)
	
func unlock_recipe(r:String):
	var z = RM.recipes[r]
	if z not in unlocked_recipes:
		unlocked_recipes.append(z)

func add_event(e:Event):
	event_queue.append(e)
	for x in e.effects:
		x.init()

func remove_event(id:String):
	for x in event_queue:
		if x.id==id:
			x.remove()


func set_stats():
	var cumulative = {
		"Creativity":0,
		"Loyalty":0,
		"Happiness":0,
		"Individualism":0,
		"Militarism":0,
		"Piety":0,
		"Health":0,
		"Persons":0
	}	
	var total=0
	for x in owned_territories.values():
		total+=1
		var stats = x.population.get_pop_stats()
		for y in stats:
			cumulative[y]+=stats[y]
	for x in cumulative:
		cumulative[x]/=total
	empire_stats=cumulative.duplicate()
	
