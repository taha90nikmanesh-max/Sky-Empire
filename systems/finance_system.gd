extends RefCounted
class_name FinanceSystem

var elapsed_minutes: float = 0.0

func update_simulation(sim_minutes: float, airline) -> Array[String]:
    elapsed_minutes += sim_minutes
    var events: Array[String] = []
    while elapsed_minutes >= 1440.0:
        elapsed_minutes -= 1440.0
        apply_daily_costs(airline)
        events.append("Daily operating costs applied.")
    return events

func apply_daily_costs(airline) -> void:
    airline.cash -= airline.daily_overhead
    for aircraft in airline.aircraft:
        if aircraft.status == "Maintenance":
            aircraft.maintenance_days = int(aircraft.maintenance_days) - 1
            if int(aircraft.maintenance_days) <= 0:
                aircraft.status = "Available"
                aircraft.health = min(100.0, float(aircraft.health) + 18.0)
                aircraft.maintenance_days = 0
        else:
            aircraft.health = max(0.0, float(aircraft.health) - 0.025)
