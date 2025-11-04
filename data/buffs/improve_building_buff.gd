class_name ImproveBuildingBuff extends Buff

@export var hp:int
@export var pop_cap:int
@export var pop_type:Population.CLASS

func init(o):
	super(o)
	o.hp+=hp
	owner.district_location.territory.pop_cap[pop_type]+=pop_cap	
	
func on_remove():
	owner.hp-=hp
	owner.district_location.territory.pop_cap[pop_type]-=pop_cap	
