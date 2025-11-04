class_name Board extends Node2D
@onready var water: TileMapLayer = $Water
@onready var ground: TileMapLayer = $Ground
@onready var side_menu: ColorRect = $CanvasLayer/SideMenu
@onready var bottom_menu: ColorRect = $CanvasLayer/BottomMenu

const TERRITORY_BUTTON = preload("res://board/territory_button.tscn")
@onready var district_view: DistrictView = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/DistrictView
@onready var stockpile: StockpileMenu = $CanvasLayer/BottomMenu/MarginContainer/Stockpile
@onready var territory_stats: TerritoryStats = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/TopPanel/TerritoryStats
@onready var end_turn_window: EndTurnWindow = $CanvasLayer/EndTurnWindow
@onready var pop_hud: PopHud = $CanvasLayer/MarginContainer/PopHUD
@onready var district_view_top: DistrictViewTop = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/TopPanel/DistrictViewTop
@onready var grid: GridContainer = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/DistrictView/Grid
@onready var build_menu: BuildMenu = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/TopPanel/BuildMenu
@onready var farm_view: ColorRect = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/TopPanel/FarmView
@onready var workshop_view: WorkshopView = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/TopPanel/WorkshopView
@onready var obtain_menu: ObtainMenu = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/ObtainMenu
@onready var hunt_fish_forage: HuntFishForageMenu = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/HuntFishForage
@onready var production_menu: ProductionMenu = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/ProductionMenu
@onready var seed_selector: SeedSelector = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/SeedSelector
@onready var extention_panel: ExtentionPanel = $CanvasLayer/SideMenu/MarginContainer/VBoxContainer/BottomPanel/ExtentionPanel

@onready var granary: VBoxContainer = $CanvasLayer/BottomMenu/MarginContainer/Stockpile/VBoxContainer/HBoxContainer/Granary
@onready var storeroom: VBoxContainer = $CanvasLayer/BottomMenu/MarginContainer/Stockpile/VBoxContainer/HBoxContainer/Storeroom
@onready var animals: VBoxContainer = $CanvasLayer/BottomMenu/MarginContainer/Stockpile/VBoxContainer/HBoxContainer/Animals


@onready var camera: Camera = $Camera
var selected_territory:Territory

var previous_coords:Vector2i
var selected_coords:Vector2i

var current_top_view
var current_side_bottom_view
var current_bottom_bottom_view

var prev_current_top_view
var prev_current_side_bottom_view
var prev_current_bottom_bottom_view


signal unselect
signal select

var panning=false

func _ready():
	GM.board=self
	create()
	GM.next_turn_start.connect(next_turn_start)
	GM.update_menus.connect(update_menus)

func create():
	var tiles = ground.get_used_cells()
	for x in tiles:
		var b = Beliefs.new()
		b.create_random_culture()
		var new_territory = Territory.new()
		new_territory.create(x,b)
		var new_button = TERRITORY_BUTTON.instantiate()
		ground.add_child(new_button)
		new_button.create(new_territory,x)
		var new_coord = ground.map_to_local(x)
		new_button.position=new_coord-Vector2(60,60)
		new_button.territory_button_clicked.connect(territory_button_clicked)
		GM.territories[x]=new_territory
		GM.territory_buttons[x]=new_button
	GM.camera=camera
	for x in grid.get_children():
		x.district_pressed.connect(district_pressed)
	
	
func district_pressed(d:District):
	district_view_top.update_menu(d)
	current_top_view=district_view_top
	
func territory_button_clicked(t:Territory):
	selected_territory=t
	side_menu.visible=true
	district_view.update_menu(t)
	bottom_menu.visible=true
	stockpile.update_menu(t)
	territory_stats.update_menu(t)
	current_top_view=territory_stats
	current_side_bottom_view=district_view
	current_bottom_bottom_view=stockpile
	pop_hud.update_menu(t)
	pop_hud.visible=true
	
	previous_coords=selected_coords
	selected_coords=t.cell
	unselect.emit(GM.territories[previous_coords])
	select.emit(GM.territories[selected_coords])
	center_camera(t.cell)
	
	district_view.unselect_all()
	district_view.visible=true
	district_view.move_to_front()
	current_side_bottom_view=district_view

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Middle Click"):	
		panning=true
	if event.is_action_released("Middle Click"):
		panning=false
	if panning and event is InputEventMouseMotion:
		camera.global_position+=-event.relative
	if event.is_action_released("Right Click"):
		side_menu.visible=false
		bottom_menu.visible=false
		pop_hud.visible=false

func center_camera(cell:Vector2i):
	camera.position=ground.map_to_local(cell)+Vector2(250,100)

func _on_side_x_pressed() -> void:
	side_menu.visible=false
	pop_hud.visible=false
	bottom_menu.visible=false

func set_camera_bounds():
	var c = water.get_used_rect()
	camera.limit_bottom=c.size.y
	camera.limit_left=c.position.x
	camera.limit_right=c.size.x
	camera.limit_top=c.position.y

func _on_end_turn_pressed() -> void:
	GM.end_turn()

func next_turn_start():
	update_menus()
	
func update_menus():
	current_bottom_bottom_view._update_menu()
	current_side_bottom_view._update_menu()
	current_top_view._update_menu()
	pop_hud._update_menu()
	

func _on_side_menu_mouse_entered() -> void:
	camera.dont_zoom=true

func _on_side_menu_mouse_exited() -> void:
	camera.dont_zoom=false


func _on_bottom_menu_mouse_entered() -> void:
	camera.dont_zoom=true
	
func _on_bottom_menu_mouse_exited() -> void:
	camera.dont_zoom=false

func switch_top_view(x):
	if x!=current_top_view:
		prev_current_top_view=current_top_view
	current_top_view=x
	x.move_to_front()
	x.visible=true

func switch_bottom_side(x):
	if x!=current_side_bottom_view:
		prev_current_side_bottom_view=current_side_bottom_view
	current_side_bottom_view=x
	x.move_to_front()
	x.visible=true
	
func switch_back_top_view():
	prev_current_top_view._update_menu()

func switch_back_bottom_side():
	prev_current_side_bottom_view._update_menu()
