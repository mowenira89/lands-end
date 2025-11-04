class_name Unit extends Resource

@export var leader:Person
@export var stockpile:Stockpile
@export var followers:Population
@export var origin_territory:Territory
@export var current_territory:Territory
@export var destination_coords:Vector2i
@export var friend:bool=true
@export var traveling=false

func create_traveling_party(ot:Territory, dest:Vector2i, l:Person=null,stock:Stockpile=null,f:int=0,monks:int=0,soldiers:int=0,artists:int=1):
	origin_territory=ot
	leader=l
	stockpile=stock
	var dict = {Population.CLASS.MONK:monks,
	Population.CLASS.ARTIST:artists,
	Population.CLASS.SOLDIER:soldiers,
	Population.CLASS.FOLLOWER:f}
	followers = ot.population.join_traveling_party(dict)
	destination_coords=dest
	ot.add_unit(self)
	
func travel():
	var cc = current_territory.cell
	var dc=destination_coords
	if cc.x!=dc.x:
		if cc.x>dc.x:
			cc.x-=1
		else:
			cc.x+=1
	else:
		if cc.y>dc.y:
			cc.y-=1
		else:
			cc.y+=1
			
		
	current_territory.NPCs.erase(self)
	GM.territory_buttons[current_territory.cell].set_travelers()
	current_territory.population.travelers_leave(followers)
	
	current_territory=RM.territories[cc]
	current_territory.NPCs.append(self)
	GM.territory_buttons[current_territory.cell].set_travelers()
	current_territory.population.merge_population(followers)
	
