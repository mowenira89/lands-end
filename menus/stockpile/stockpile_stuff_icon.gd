class_name StockpileStuffIcon extends Control

@onready var texture_button: TextureButton = $HBoxContainer/TextureButton
@onready var label: Label = $HBoxContainer/Label
@onready var back: Button = $HBoxContainer/Back
@onready var forth: Button = $HBoxContainer/Forth

var stuff:Stuff
var territory:Territory

func create(s:Stuff,t:Territory):
	stuff=s
	territory=t
	show_label()
	
func show_label():
	label.text=str(territory.stockpile.check_stuff_amount(stuff))

func show_for_travel():
	back.visible=true
	forth.visible=true
