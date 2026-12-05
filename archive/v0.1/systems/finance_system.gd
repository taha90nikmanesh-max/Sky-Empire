extends RefCounted
class_name FinanceSystem

var elapsed_minutes := 0.0

func update_simulation(sim_minutes: float, airline) -> void:
    elapsed_minutes += sim_minutes
    if elapsed_minutes >= 1440.0:
        var days = int(elapsed_minutes / 1440.0)
        elapsed_minutes -= days * 1440.0
        for i in range(days):
            apply_daily_costs(airline)

func apply_daily_costs(airline) -> void:
    airline.cash -= airline.daily_overhead
    for aircraft in airline.aircraft:
        if aircraft.status != "Maintenance":
            aircraft.health = max(0.0, aircraft.health - 0.025)
