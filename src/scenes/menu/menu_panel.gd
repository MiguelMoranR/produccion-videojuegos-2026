extends Control

@onready var btn_inscripcion: Button = $VBoxcontainer/BtnInscripcion
@onready var btn_iniciar: Button = $VBoxcontainer/BtnIniciar
@onready var btn_config: Button = $VBoxcontainer/BtnConfig
@onready var btn_salir: Button = $VBoxcontainer/BtnSalir

func _ready() -> void:
	# Conectar botones mediante funciones anónimas (lambdas) inline de emisión global
	#btn_inscripcion.pressed.connect(func() -> void:
		#EventBus.navigation_requested.emit("res://src/scenes/menu/inscripcion")
	#)
	btn_iniciar.pressed.connect(func() -> void:
		EventBus.navigation_requested.emit("res//src/scenes/RuletaScene")
	#)
#	btn_config.pressed.connect(func() -> void:
	#	EventBus.navigation_requested.emit("res://src/scenes/config/config_panel.tscn")
	#)
	btn_salir.pressed.connect(func() -> void:
		get_tree().quit()
	)	
