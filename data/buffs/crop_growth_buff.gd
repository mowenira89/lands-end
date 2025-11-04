class_name CropGrowthBuff extends Buff

@export var amount:float
@export var crop:Array[Crop]

func crop_bonus(c:Crop):
	if !crop.is_empty():
		if c in crop:
			return amount
	else:
		return amount
