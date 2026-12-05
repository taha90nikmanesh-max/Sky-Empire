extends RefCounted
class_name FleetSystem

const Catalog = preload("res://data/aircraft_catalog.gd")

func purchase_aircraft(airline, type_name: String) -> Dictionary:
    var spec: Dictionary = Catalog.find_type(type_name)
    if spec.is_empty():
        return {"ok":false, "message":"Aircraft type not found."}
    if airline.cash < float(spec.price):
        return {"ok":false, "message":"Insufficient funds for this aircraft."}
    airline.cash -= float(spec.price)
    var aircraft_id = "NS-%03d" % airline.next_aircraft_number
    airline.next_aircraft_number += 1
    airline.aircraft.append({
        "id":aircraft_id, "type":spec.type, "status":"Available",
        "health":100.0, "hours":0.0, "capacity":spec.capacity,
        "value":spec.price, "maintenance_days":0
    })
    return {"ok":true, "message":"Purchased %s (%s)." % [spec.type, aircraft_id]}

func sell_aircraft(airline, aircraft_id: String) -> Dictionary:
    for i in range(airline.aircraft.size()):
        var aircraft: Dictionary = airline.aircraft[i]
        if aircraft.id == aircraft_id:
            if aircraft.status == "In Flight" or aircraft.status == "Maintenance":
                return {"ok":false, "message":"Aircraft must be available before sale."}
            var resale_value: float = float(aircraft.value) * 0.65 * (float(aircraft.health) / 100.0)
            airline.cash += resale_value
            airline.aircraft.remove_at(i)
            return {"ok":true, "message":"Aircraft sold for $%s." % _money(resale_value)}
    return {"ok":false, "message":"Aircraft not found."}

func send_to_maintenance(airline, aircraft_id: String) -> Dictionary:
    for aircraft in airline.aircraft:
        if aircraft.id == aircraft_id:
            if aircraft.status != "Available":
                return {"ok":false, "message":"Only available aircraft can enter maintenance."}
            aircraft.status = "Maintenance"
            aircraft.maintenance_days = 1
            return {"ok":true, "message":"%s entered scheduled maintenance." % aircraft_id}
    return {"ok":false, "message":"Aircraft not found."}

func release_from_maintenance(airline, aircraft_id: String) -> Dictionary:
    for aircraft in airline.aircraft:
        if aircraft.id == aircraft_id:
            if aircraft.status != "Maintenance":
                return {"ok":false, "message":"Aircraft is not in maintenance."}
            aircraft.status = "Available"
            aircraft.health = min(100.0, float(aircraft.health) + 18.0)
            aircraft.maintenance_days = 0
            return {"ok":true, "message":"%s released to service." % aircraft_id}
    return {"ok":false, "message":"Aircraft not found."}

func _money(value: float) -> String:
    return "%0.0f" % value
