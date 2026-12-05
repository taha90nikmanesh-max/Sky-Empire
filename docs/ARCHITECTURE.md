# SKY EMPIRE Architecture

## Product direction
Career-mode airline management with a hybrid management interface and 3D airport environment. The player starts with a small regional carrier and expands its fleet, network, staff and operational capabilities.

## Runtime layers
- **Presentation:** Godot Control UI and 3D airport scene.
- **Core:** simulation clock and shared game-state coordination.
- **Domain data:** airline, aircraft catalog, routes and staff.
- **Systems:** fleet transactions, flight lifecycle and finance.
- **Future systems:** airport services, crew scheduling, passenger demand, maintenance planning, ATC visualization, training academy and livery studio.

## Version 0.2 fleet rules
- Aircraft are purchased from a catalog only when the company can afford them.
- Aircraft have registration, type, status, health, accumulated hours, capacity and book value.
- Aircraft in flight or maintenance cannot be sold.
- Only available aircraft can be dispatched or sent to maintenance.
- Aircraft below the health dispatch threshold cannot be dispatched.
- Completed flights return the aircraft to service and credit ticket revenue.
- Maintenance restores condition after its scheduled game-day interval.
- Sale proceeds are based on book value and condition.

## Simulation time
The clock supports pause and 1x, 2x, 5x and 10x. Simulation systems receive scaled game-time, not wall-clock time.

## Data integrity
All starter airline and route data are fictional placeholders. No live aviation, airline, airport or weather service is connected in this prototype.
