extends Label

func _process(_Delta: float) -> void:
	var CurrentTime = Time.get_time_dict_from_system()
	var Minute = CurrentTime.minute
	var Hour = CurrentTime.hour
	var Period = "AM" if Hour < 12 else "PM"
	Hour %= 12
	if Hour == 0: Hour = 12
	text = "%02d:%02d %s" % [Hour, Minute, Period]
