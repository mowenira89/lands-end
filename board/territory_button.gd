class_name TerritoryButton extends TextureButton

var territory:Territory
var cell:Vector2i
@onready var travelers: TextureRect = $Travelers

@onready var selected: TextureRect = $Selected
@onready var owned: TextureRect = $Owned


const DESERT = "res://images/territory_tiles/desert.png"
const LAKE = "res://images/territory_tiles/lake.png"
const RIVER = "res://images/territory_tiles/river.png"
const ROCK = "res://images/territory_tiles/rock.png"
const SWAMP = "res://images/territory_tiles/swamp.png"

var images = [RIVER,DESERT,SWAMP,LAKE,ROCK]


signal territory_button_clicked

func create(t:Territory,c:Vector2i):
	territory=t
	cell=c
	set_image()
	GM.board.unselect.connect(unselect)
	GM.board.select.connect(select)

func set_image():
	texture_normal = load(images.pick_random())

func set_travelers():
	for x in territory.NPCs:
		if x.traveling:
			travelers.visible=true
			break
		else:
			travelers.visible=false

func _on_pressed() -> void:
	territory_button_clicked.emit(territory)

func unselect(t:Territory):
	if territory==t:
		selected.visible=false
	
func select(t:Territory):
	if territory==t:
		selected.visible=true
	
func take_possession(t:Territory):
	if territory==t:
		owned.visible=true
	
func lose_posession(t:Territory):
	if territory==t:
		owned.visible=false
		
