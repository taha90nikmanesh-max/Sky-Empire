extends RefCounted
class_name AirlineData

var company_name := "Northstar Regional"
var cash := 12500000.0
var reputation := 52.0
var aircraft: Array[Dictionary] = [
    {"id":"NS-101", "type":"A320neo", "status":"Available", "health":96.0, "hours":1240.0},
    {"id":"NS-202", "type":"ATR 72-600", "status":"Available", "health":98.0, "hours":830.0}
]
var routes: Array[Dictionary] = [
    {"origin":"Kassel (KSF)", "destination":"Berlin (BER)", "distance_km":285, "demand":0.72}
]
var staff := {"pilots":8, "cabin_crew":14, "engineers":5}
var daily_overhead := 18500.0
