class_name Event extends Resource

@export var turns_til_event:int=1
@export var effects:Array[Effect]
@export var id:String



func end_turn():
	turns_til_event-=1
	for x in effects:
		x.per_turn()
	if turns_til_event<=0:
		remove()
	

func create(t:int):
	turns_til_event=t
	
func on_removal():
	for x in effects:
		x.on_removal()
	
func remove():
	on_removal()
	GM.event_queue.erase(self)
