extends VBoxContainer

@onready var barre_pv = $VBoxContainer/HBoxContainer/Panel/PV
@onready var nom = $Nom
@onready var niveau = $Niveau
@onready var barre_pm = $VBoxContainer/HBoxContainer2/Panel/PM
@onready var message_principal = $"../../../Label"

func _ready() -> void:
	PlayerData.pv_changes.connect(rafraichir_interface)
	# Appel initial
	rafraichir_interface(PlayerData.pv_actuels, PlayerData.pv_max)

func rafraichir_interface(pv_actuels, pv_max):
	
	niveau.text = "Niveau : " + str(PlayerData.niveau)
	nom.text = str(PlayerData.pseudo)
	barre_pv.max_value = pv_max
	barre_pv.value = pv_actuels
	barre_pm.value = PlayerData.pm_actuels
