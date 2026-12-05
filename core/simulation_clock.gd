extends RefCounted
class_name SimulationClock

var day: int = 1
var minutes: int = 7 * 60
var speed: float = 1.0
var paused: bool = false

func advance(real_delta: float) -> void:
    if paused:
        return
    minutes += int(real_delta * 3.0 * speed)
    while minutes >= 1440:
        minutes -= 1440
        day += 1

func set_speed(value: float) -> void:
    speed = value
    paused = false

func toggle_pause() -> void:
    paused = not paused

func advance_day() -> void:
    day += 1
    minutes = 7 * 60

func time_string() -> String:
    return "%02d:%02d" % [minutes / 60, minutes % 60]

func speed_label() -> String:
    return "PAUSED" if paused else "%sx" % int(speed)
