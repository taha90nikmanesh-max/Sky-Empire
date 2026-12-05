extends RefCounted
class_name AirlineData

var company_name: String = "Northstar Regional"
var cash: float = 12500000.0
var reputation: float = 52.0
var next_aircraft_number: int = 103
var aircraft: Array[Dictionary] = [
    {"id":"NS-101", "type":"Airbus A320neo", "status":"Available", "health":96.0, "hours":1240.0, "capacity":180, "value":32000000.0, "maintenance_days":0},
    {"id":"NS-102", "type":"ATR 72-600", "status":"Available", "health":98.0, "hours":830.0, "capacity":70, "value":11000000.0, "maintenance_days":0}
]
var routes: Array[Dictionary] = [
    {"origin":"Kassel (KSF)", "destination":"Berlin (BER)", "distance_km":285, "demand":0.72},
    {"origin":"Berlin (BER)", "destination":"Hamburg (HAM)", "distance_km":255, "demand":0.68}
]
var staff: Dictionary = {"pilots":8, "cabin_crew":14, "engineers":5}
var daily_overhead: float = 18500.0
