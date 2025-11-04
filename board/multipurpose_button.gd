class_name MultipurposeButton extends TextureButton

var territory:Territory
var building:Building
var district:District
var unit:Unit

signal show_production

func create(t:Territory=null,b:Building=null,d:District=null,u:Unit=null):
	territory=t
	building=b
	district=d
	unit=u

func _on_pressed() -> void:
	show_production.emit(building)
