extends RefCounted
class_name FlightOperations

var flights: Array[Dictionary] = []
var next_flight_number := 1001

func create_demo_flight(airline) -> String:
    if airline.aircraft.is_empty():
        return "Cannot schedule flight: no aircraft in fleet."
    var aircraft = airline.aircraft[0]
    var route = airline.routes[0]
    var flight = {
        "number":"NS%d" % next_flight_number,
        "aircraft_id":aircraft.id,
        "origin":route.origin,
        "destination":route.destination,
        "status":"Preparing",
        "progress":0.0,
        "passengers":142 if aircraft.type == "A320neo" else 58,
        "revenue":0.0
    }
    flights.append(flight)
    next_flight_number += 1
    return "Flight %s scheduled: %s → %s." % [flight.number, flight.origin, flight.destination]

func update_simulation(sim_minutes: float, airline) -> void:
    for flight in flights:
        if flight.status == "Arrived":
            continue
        flight.progress += sim_minutes / 180.0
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
            flight.progress = 1.0
            flight.revenue = flight.passengers * 95.0
            airline.cash += flight.revenue
            airline.reputation = min(100.0, airline.reputation + 0.3)
