extends Node3D

func _ready() -> void:
    _make_environment()
    _make_runway()
    _make_terminal()
    _make_tower()
    _make_aircraft()

func _box(size: Vector3, pos: Vector3, color: Color) -> MeshInstance3D:
    var node = MeshInstance3D.new()
    var mesh = BoxMesh.new()
    mesh.size = size
    node.mesh = mesh
    node.position = pos
    var mat = StandardMaterial3D.new()
    mat.albedo_color = color
    node.material_override = mat
    add_child(node)
    return node

func _make_environment() -> void:
    var world = WorldEnvironment.new()
    var env = Environment.new()
    env.background_mode = Environment.BG_SKY
    env.sky = Sky.new()
    env.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    env.ambient_light_color = Color(0.55, 0.65, 0.8)
    env.ambient_light_energy = 0.7
    world.environment = env
    add_child(world)
    var sun = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-55, -25, 0)
    sun.light_energy = 1.4
    add_child(sun)
    var camera = Camera3D.new()
    camera.position = Vector3(0, 19, 28)
    camera.rotation_degrees = Vector3(-32, 0, 0)
    camera.current = true
    add_child(camera)

func _make_runway() -> void:
    _box(Vector3(7, 0.12, 38), Vector3(0, 0, 0), Color(0.12, 0.14, 0.16))
    for z in range(-16, 18, 4):
        _box(Vector3(0.25, 0.03, 1.6), Vector3(0, 0.08, z), Color(0.92, 0.92, 0.86))
    _box(Vector3(65, 0.08, 65), Vector3(0, -0.13, 0), Color(0.16, 0.32, 0.19))

func _make_terminal() -> void:
    _box(Vector3(18, 3.5, 6), Vector3(16, 1.7, -7), Color(0.48, 0.58, 0.66))
    _box(Vector3(19, 0.35, 7), Vector3(16, 3.55, -7), Color(0.18, 0.24, 0.3))
    for i in range(3):
        _box(Vector3(0.18, 2.1, 0.18), Vector3(9 + i * 6, 1.5, -3.8), Color(0.18, 0.7, 0.85))

func _make_tower() -> void:
    _box(Vector3(2.2, 8, 2.2), Vector3(-13, 4, -10), Color(0.62, 0.66, 0.7))
    _box(Vector3(4, 1.5, 4), Vector3(-13, 8.6, -10), Color(0.12, 0.3, 0.42))

func _make_aircraft() -> void:
    _box(Vector3(1.2, 0.7, 7), Vector3(5, 0.7, 10), Color(0.85, 0.88, 0.92))
    _box(Vector3(8, 0.18, 1.3), Vector3(5, 0.85, 10), Color(0.82, 0.84, 0.88))
