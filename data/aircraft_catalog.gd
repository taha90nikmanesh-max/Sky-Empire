extends RefCounted
class_name AircraftCatalog

const TYPES: Array[Dictionary] = [
    {"type":"Dash 8 Q400", "price":8500000.0, "capacity":78, "range_km":2040, "cruise_kts":360, "category":"Turboprop"},
    {"type":"ATR 72-600", "price":11000000.0, "capacity":70, "range_km":1528, "cruise_kts":275, "category":"Turboprop"},
    {"type":"Airbus A319", "price":14500000.0, "capacity":144, "range_km":6950, "cruise_kts":447, "category":"Narrowbody"},
    {"type":"Airbus A320neo", "price":32000000.0, "capacity":180, "range_km":6300, "cruise_kts":447, "category":"Narrowbody"},
    {"type":"Boeing 737-800", "price":18500000.0, "capacity":189, "range_km":5435, "cruise_kts":453, "category":"Narrowbody"}
]

static func find_type(type_name: String) -> Dictionary:
    for item in TYPES:
        if item.type == type_name:
            return item.duplicate(true)
    return {}
