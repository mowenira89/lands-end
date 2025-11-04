class_name ChangeJobsEffect extends Effect

@export var territory:Territory
@export var workers={}
@export var temporary:bool

func create(t:Territory, followers=0,artists=0,soldiers=0,monks=0):
	territory=t
	workers[Population.CLASS.FOLLOWER]=followers
	workers[Population.CLASS.MONK]=monks
	workers[Population.CLASS.SOLDIER]=soldiers
	workers[Population.CLASS.ARTIST]=artists
	
func init():
	territory.change_jobs(Population.CLASS.FOLLOWER,workers[Population.CLASS.FOLLOWER])
	territory.change_jobs(Population.CLASS.MONK,workers[Population.CLASS.MONK])
	territory.change_jobs(Population.CLASS.SOLDIER,workers[Population.CLASS.SOLDIER])
	territory.change_jobs(Population.CLASS.ARTIST,workers[Population.CLASS.ARTIST])
