extends Node

const Clock = preload("res://core/simulation_clock.gd")
const AirlineModel = preload("res://data/airline_data.gd")
const Fleet = preload("res://systems/fleet_system.gd")
const Catalog = preload("res://data/aircraft_catalog.gd")
const Operations = preload("res://systems/flight_operations.gd")
const Finance = preload("res://systems/finance_system.gd")

var clock
var airline
var fleet
var operations
var finance
var ui_layer: CanvasLayer
var content: VBoxContainer
var clock_label: Label
var log_box: RichTextLabel
var status_label: Label
var current_page := "Overview"

func _ready() -> void:
    clock = Clock.new()
    airline = AirlineModel.new()
    fleet = Fleet.new()
    operations = Operations.new()
    finance = Finance.new()
    _build_shell()
    _show_page("Overview")
    _log("Career started. Welcome to Northstar Regional.")

func _process(delta: float) -> void:
    clock.advance(delta)
    for event in operations.update_simulation(delta * 3.0 * clock.speed if not clock.paused else 0.0, airline):
        _log(event)
    for event in finance.update_simulation(delta * 3.0 * clock.speed if not clock.paused else 0.0, airline):
        _log(event)
    if is_instance_valid(clock_label):
        clock_label.text = "DAY %02d  •  %s  •  %s" % [clock.day, clock.time_string(), clock.speed_label()]

func _build_shell() -> void:
    ui_layer = get_node("Interface")
    var bg = ColorRect.new()
    bg.color = Color(0.025, 0.045, 0.075, 0.88)
    bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    ui_layer.add_child(bg)

    var root = VBoxContainer.new()
    root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    root.add_theme_constant_override("separation", 10)
    root.add_theme_constant_override("margin_left", 16)
    root.add_theme_constant_override("margin_right", 16)
    root.add_theme_constant_override("margin_top", 12)
    root.add_theme_constant_override("margin_bottom", 12)
    ui_layer.add_child(root)

    var header = PanelContainer.new()
    header.custom_minimum_size = Vector2(0, 62)
    root.add_child(header)
    var header_row = HBoxContainer.new()
    header_row.add_theme_constant_override("separation", 12)
    header.add_child(header_row)
    var brand = Label.new()
    brand.text = "SKY EMPIRE  /  EXECUTIVE"
    brand.add_theme_font_size_override("font_size", 23)
    brand.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    header_row.add_child(brand)
    clock_label = Label.new()
    clock_label.add_theme_font_size_override("font_size", 16)
    header_row.add_child(clock_label)
    header_row.add_child(_button("PAUSE", _toggle_pause))
    for multiplier in [1.0, 2.0, 5.0, 10.0]:
        header_row.add_child(_button("%sx" % int(multiplier), _set_speed.bind(multiplier)))

    var body = HBoxContainer.new()
    body.size_flags_vertical = Control.SIZE_EXPAND_FILL
    body.add_theme_constant_override("separation", 10)
    root.add_child(body)

    var sidebar = PanelContainer.new()
    sidebar.custom_minimum_size = Vector2(205, 0)
    body.add_child(sidebar)
    var nav = VBoxContainer.new()
    nav.add_theme_constant_override("separation", 7)
    sidebar.add_child(nav)
    var nav_title = Label.new()
    nav_title.text = "COMPANY SYSTEMS"
    nav_title.add_theme_font_size_override("font_size", 15)
    nav.add_child(nav_title)
    for page in ["Overview", "Fleet", "Flights", "Airports", "Maintenance", "Crew", "Finance", "Academy"]:
        nav.add_child(_button(page, _show_page.bind(page)))

    var main_panel = PanelContainer.new()
    main_panel.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    body.add_child(main_panel)
    var main_col = VBoxContainer.new()
    main_col.add_theme_constant_override("separation", 8)
    main_panel.add_child(main_col)
    content = VBoxContainer.new()
    content.size_flags_vertical = Control.SIZE_EXPAND_FILL
    content.add_theme_constant_override("separation", 10)
    main_col.add_child(content)

    var log_panel = PanelContainer.new()
    log_panel.custom_minimum_size = Vector2(0, 125)
    root.add_child(log_panel)
    var log_col = VBoxContainer.new()
    log_panel.add_child(log_col)
    var log_title = Label.new()
    log_title.text = "OPERATIONS LOG"
    log_col.add_child(log_title)
    log_box = RichTextLabel.new()
    log_box.custom_minimum_size = Vector2(0, 86)
    log_box.scroll_following = true
    log_col.add_child(log_box)

func _show_page(page: String) -> void:
    current_page = page
    for child in content.get_children():
        child.queue_free()
    var heading = Label.new()
    heading.text = page.to_upper()
    heading.add_theme_font_size_override("font_size", 25)
    content.add_child(heading)
    if page == "Overview":
        _render_overview()
    elif page == "Fleet":
        _render_fleet()
    elif page == "Flights":
        _render_flights()
    elif page == "Maintenance":
        _render_maintenance()
    elif page == "Finance":
        _render_finance()
    else:
        var note = Label.new()
        note.text = "This module is planned for a later milestone. Its architecture is reserved."
        note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        content.add_child(note)

func _render_overview() -> void:
    _add_metric("COMPANY", airline.company_name)
    _add_metric("CASH", _money(airline.cash))
    _add_metric("FLEET", str(airline.aircraft.size()) + " aircraft")
    _add_metric("REPUTATION", "%0.1f / 100" % airline.reputation)
    var intro = Label.new()
    intro.text = "Career mode: grow a regional airline into an international carrier. The 3D airport scene is rendered behind this operations console."
    intro.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    content.add_child(intro)
    content.add_child(_button("Open fleet management", _show_page.bind("Fleet")))
    content.add_child(_button("Schedule first available aircraft", _schedule_first_available))

func _render_fleet() -> void:
    _add_metric("CASH AVAILABLE", _money(airline.cash))
    var buy_title = Label.new()
    buy_title.text = "AIRCRAFT MARKET"
    buy_title.add_theme_font_size_override("font_size", 17)
    content.add_child(buy_title)
    for spec in Catalog.TYPES:
        var row = HBoxContainer.new()
        content.add_child(row)
        var info = Label.new()
        info.text = "%s  •  %s seats  •  %s km range  •  %s" % [spec.type, spec.capacity, spec.range_km, _money(spec.price)]
        info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        row.add_child(info)
        row.add_child(_button("BUY", _buy_aircraft.bind(spec.type)))
    var separator = HSeparator.new()
    content.add_child(separator)
    var owned = Label.new()
    owned.text = "OWNED AIRCRAFT"
    owned.add_theme_font_size_override("font_size", 17)
    content.add_child(owned)
    for aircraft in airline.aircraft:
        var card = PanelContainer.new()
        content.add_child(card)
        var col = VBoxContainer.new()
        card.add_child(col)
        var info = Label.new()
        info.text = "%s  |  %s  |  %s  |  Health %0.1f%%  |  %0.0f flight hours" % [aircraft.id, aircraft.type, aircraft.status, aircraft.health, aircraft.hours]
        info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        col.add_child(info)
        var actions = HBoxContainer.new()
        col.add_child(actions)
        actions.add_child(_button("SCHEDULE FLIGHT", _schedule_aircraft.bind(aircraft.id)))
        if aircraft.status == "Available":
            actions.add_child(_button("SEND TO MAINTENANCE", _send_maintenance.bind(aircraft.id)))
            actions.add_child(_button("SELL", _sell_aircraft.bind(aircraft.id)))
        elif aircraft.status == "Maintenance":
            var wait = Label.new()
            wait.text = "Scheduled maintenance: %s day(s)" % aircraft.maintenance_days
            actions.add_child(wait)

func _render_flights() -> void:
    content.add_child(_button("Schedule available aircraft", _schedule_first_available))
    for flight in operations.flights:
        var label = Label.new()
        label.text = "%s  |  %s → %s  |  %s  |  %d passengers  |  %d%%" % [flight.number, flight.origin, flight.destination, flight.status, flight.passengers, int(float(flight.progress) * 100.0)]
        label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
        content.add_child(label)

func _render_maintenance() -> void:
    for aircraft in airline.aircraft:
        var label = Label.new()
        label.text = "%s  |  %s  |  %s  |  Health: %0.1f%%" % [aircraft.id, aircraft.type, aircraft.status, aircraft.health]
        content.add_child(label)
        if aircraft.status == "Available":
            content.add_child(_button("Schedule maintenance for " + aircraft.id, _send_maintenance.bind(aircraft.id)))

func _render_finance() -> void:
    _add_metric("CURRENT BALANCE", _money(airline.cash))
    _add_metric("DAILY OVERHEAD", _money(airline.daily_overhead))
    _add_metric("REPUTATION", "%0.1f / 100" % airline.reputation)
    var note = Label.new()
    note.text = "Aircraft purchases, resale proceeds, completed-flight revenue and daily operating costs affect the company balance."
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    content.add_child(note)

func _add_metric(label_text: String, value_text: String) -> void:
    var panel = PanelContainer.new()
    content.add_child(panel)
    var row = HBoxContainer.new()
    panel.add_child(row)
    var label = Label.new()
    label.text = label_text
    label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    row.add_child(label)
    var value = Label.new()
    value.text = value_text
    row.add_child(value)

func _button(caption: String, action: Callable) -> Button:
    var button = Button.new()
    button.text = caption
    button.custom_minimum_size = Vector2(0, 34)
    button.pressed.connect(action)
    return button

func _buy_aircraft(type_name: String) -> void:
    var result = fleet.purchase_aircraft(airline, type_name)
    _log(result.message)
    _show_page("Fleet")

func _sell_aircraft(aircraft_id: String) -> void:
    var result = fleet.sell_aircraft(airline, aircraft_id)
    _log(result.message)
    _show_page("Fleet")

func _send_maintenance(aircraft_id: String) -> void:
    var result = fleet.send_to_maintenance(airline, aircraft_id)
    _log(result.message)
    _show_page("Fleet")

func _schedule_aircraft(aircraft_id: String) -> void:
    var result = operations.schedule_flight(airline, aircraft_id)
    _log(result.message)
    _show_page("Flights")

func _schedule_first_available() -> void:
    for aircraft in airline.aircraft:
        if aircraft.status == "Available":
            _schedule_aircraft(aircraft.id)
            return
    _log("No available aircraft. Check maintenance and flight status.")

func _toggle_pause() -> void:
    clock.toggle_pause()
    _log("Simulation " + ("paused." if clock.paused else "resumed."))

func _set_speed(multiplier: float) -> void:
    clock.set_speed(multiplier)
    _log("Simulation speed set to %sx." % int(multiplier))

func _log(message: String) -> void:
    if is_instance_valid(log_box):
        log_box.append_text("• " + message + "\n")

func _money(value: float) -> String:
    return "$%0.0f" % value
