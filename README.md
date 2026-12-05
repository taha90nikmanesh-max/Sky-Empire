# SKY EMPIRE

**Version:** 0.2.0  
**Engine:** Godot 4.3+  
**Renderer:** GL Compatibility  
**Platform target:** Windows 10/11

SKY EMPIRE is a career-mode airline-management simulation with a hybrid management console and a 3D airport environment. Begin with a small regional carrier and grow its fleet, routes and operations.

## Version 0.2 features
- Career-mode starter airline and fictional route network
- Aircraft catalog with prices, seat capacity, range and cruise speed
- Buy and sell aircraft with affordability and condition checks
- Fleet records: registration, status, health, flight hours and book value
- Dispatch aircraft to flights, with availability and minimum-health checks
- Flight lifecycle: boarding, taxi, en-route, approach and arrival
- Ticket revenue credited when a flight arrives
- Scheduled maintenance with automatic release after one simulated day
- Finance screen with balance, overhead and reputation
- Simulation controls: pause, 1x, 2x, 5x and 10x
- Primitive 3D airport blockout rendered behind the management interface

## Run the project
1. Install Godot 4.3 or newer.
2. Clone or download this repository.
3. Open the root `project.godot` in Godot.
4. Press F6/F5 or click Run Project.

## Main folders
- `core/` — simulation clock
- `data/` — airline state and aircraft catalog
- `systems/` — fleet, flight operations and finance
- `scripts/` — main interface and 3D airport blockout
- `scenes/` — main scene
- `docs/` — architecture notes
- `archive/v0.1/` — selected original 0.1 foundation files

## Current limitations
This is an early playable prototype, not a finished commercial simulator. The airport and aircraft visuals are primitive blockout geometry. Airport, airline, route and operational data are fictional. There is no live ADS-B feed, real-world ATC, detailed aircraft systems, online multiplayer or Windows executable export yet.

See [CHANGELOG.md](CHANGELOG.md) and [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).
