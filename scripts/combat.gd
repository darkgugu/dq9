extends Node3D

@onready var label_message: Label = %Label
@onready var barre_pv_joueur: ProgressBar = $CanvasLayer/GridContainer/Char_carte/VBoxContainer/VBoxContainer/HBoxContainer/Panel/PV
@onready var menu_combat = $CanvasLayer/MenuCombat
@onready var historique = $CanvasLayer/ScrollContainer/RichTextLabel
@export var monstre_data : StatistiquesMonstre
@export var mon_hud : GridContainer # Remplace 'Control' par le type de ton nœud HUD (ex: CanvasLayer ou Node)

var monstre_nom
var monstre_pv_actuels
var monstre_attaque
var monstre_defense


func _ready() -> void:
	mon_hud.animer_cartes(false)
	barre_pv_joueur.max_value = PlayerData.pv_max
	barre_pv_joueur.value = PlayerData.pv_actuels
	
	await get_tree().create_timer(1.0).timeout
	
	if monstre_data:
		monstre_pv_actuels = monstre_data.pv_max
		monstre_nom = monstre_data.nom
		monstre_attaque = monstre_data.attaque
		monstre_defense = monstre_data.defense
		mon_hud.animer_cartes(false)
		label_message.text = "Un " + monstre_data.nom + " sauvage apparaît !"
		historique.ajouter_log(label_message.text)
	
	# On connecte le menu une seule fois ici
	menu_combat.action_choisie.connect(_on_action_menu_choisie)
	
	await get_tree().create_timer(2.0).timeout
	donner_tour_joueur()

# --- C'EST LA SEULE FONCTION QUI GÈRE LES CHOIX ---
func _on_action_menu_choisie(index_action: int) -> void:
	match index_action:
		0: executer_attaque()   # ATTAQUER
		4: executer_fuite()     # FUIR
		_: 
			label_message.text = "Non implémenté..."
			historique.ajouter_log(label_message.text)
			await get_tree().create_timer(1.0).timeout
			donner_tour_joueur()

# --- LOGIQUE D'ATTAQUE ---
func executer_attaque() -> void:
	var degats = max(1, PlayerData.force - monstre_defense)
	monstre_pv_actuels -= degats
	label_message.modulate.a = 100
	mon_hud.animer_cartes(false)
	label_message.text = "Vous attaquez ! Le " + monstre_nom + " perd " + str(degats) + " PV."
	historique.ajouter_log(label_message.text)
	await get_tree().create_timer(2).timeout
	
	if monstre_pv_actuels <= 0:
		phase_victoire()
	else:
		tour_du_monstre()

# --- LOGIQUE MONSTRE ---
func tour_du_monstre() -> void:
	var degats = max(1, monstre_data.attaque - PlayerData.resilience)
	PlayerData.pv_actuels -= degats
	barre_pv_joueur.value = PlayerData.pv_actuels
	label_message.modulate.a = 100
	mon_hud.animer_cartes(false)
	label_message.text = "Le " + monstre_nom + " attaque ! Vous perdez " + str(degats) + " PV."
	historique.ajouter_log(label_message.text)
	await get_tree().create_timer(2).timeout
	mettre_a_jour_interface()
	#label_message.text = "Aïe ! Vous perdez " + str(degats_monstre) + " PV."
	
	if PlayerData.pv_actuels <= 0:
		label_message.text = "Vous avez succombé..."
		historique.ajouter_log(label_message.text)
	else:
		donner_tour_joueur()

# --- UTILITAIRES ---
func donner_tour_joueur() -> void:
	label_message.text = "Que voulez-vous faire ?"
	historique.ajouter_log(label_message.text)
	await get_tree().create_timer(1.5).timeout
	label_message.modulate.a = 0
	mon_hud.animer_cartes(true)
	menu_combat.activer()

func executer_fuite() -> void:
	label_message.text = "Impossible de fuir !"
	historique.ajouter_log(label_message.text)
	await get_tree().create_timer(1.0).timeout
	donner_tour_joueur()

func phase_victoire() -> void:
	label_message.text = "Le " + monstre_nom + " est K.O. !"
	historique.ajouter_log(label_message.text)
	
func mettre_a_jour_interface() -> void:
	# On s'assure que la barre ne dépasse pas les bornes
	barre_pv_joueur.value = PlayerData.pv_actuels
