extends RefCounted
class_name FlightOperations

var flights: Array[Dictionary] = []
var next_flight_number: int = 1001

func schedule_flight(airline, aircraft_id: String, route_index: int = 0) -> Dictionary:
    var aircraft: Dictionary = {}
    for item in airline.aircraft:
        if item.id == aircraft_id:
            aircraft = item
            break
    if aircraft.is_empty():
        return {"ok":false, "message":"Aircraft not found."}
    if aircraft.status != "Available":
        return {"ok":false, "message":"Aircraft is not available for dispatch."}
    if float(aircraft.health) < 35.0:
        return {"ok":false, "message":"Aircraft health is below dispatch threshold."}
    if airline.routes.is_empty():
        return {"ok":false, "message":"No routes are configured."}
    var route: Dictionary = airline.routes[clampi(route_index, 0, airline.routes.size() - 1)]
    var flight_number = "NS%d" % next_flight_number
    next_flight_number += 1
    var passengers = int(float(aircraft.capacity) * float(route.demand))
    flights.append({
        "number":flight_number, "aircraft_id":aircraft_id,
        "origin":route.origin, "destination":route.destination,
        "status":"Boarding", "progress":0.0, "passengers":passengers,
        "revenue":0.0
    })
    aircraft.status = "In Flight"
    return {"ok":true, "message":"Flight %s dispatched: %s to %s." % [flight_number, route.origin, route.destination]}

func update_simulation(sim_minutes: float, airline) -> Array[String]:
    var events: Array[String] = []
    for flight in flights:
        if flight.status == "Arrived":
            continue
        flight.progress = min(1.0, float(flight.progress) + sim_minutes / 180.0)
        if flight.progress < 0.12:
            flight.status = "Boarding"
        elif flight.progress < 0.22:
            flight.status = "Taxiing"
        elif flight.progress < 0.88:
            flight.status = "En route"
        elif flight.progress < 1.0:
            flight.status = "Approach"
        else:
            flight.status = "Arrived"
            var revenue = float(flight.passengers) * 95.0
            flight.revenue = revenue
            airline.cash += revenue
            airline.reputation = min(100.0, airline.reputation + 0.3)
            for aircraft in airline.aircraft:
                if aircraft.id == flight.aircraft_id:
                    aircraft.status = "Available"
                    aircraft.hours = float(aircraft.hours) + 1.5
                    aircraft.health = max(0.0, float(aircraft.health) - 0.15)
                    break
            events.append("%s arrived. Revenue: $%0.0f." % [flight.number, revenue])
    return events
