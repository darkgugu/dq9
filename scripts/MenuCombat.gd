extends PanelContainer

# On émet un signal quand le joueur valide un choix, pour prévenir le script principal
signal action_choisie(index_action)

@onready var options_menu = [
	$Actions/Attaquer,
	$Actions/Aptitudes,
	$Actions/Sorts,
	$Actions/Objets,
	$Actions/Fuir
]

# Va chercher ton curseur (ajuste le chemin s'il est dans le parent ou à côté)
@onready var curseur : Label = $curseur

var index_selectionne : int = 0
var actif : bool = false # Le menu commence désactivé, le combat l'activera au tour du joueur

func _ready() -> void:
	await get_tree().process_frame
	mettre_a_jour_curseur()
	actif = true 
	options_menu[0].grab_focus()

func _process(_delta: float) -> void:
	if not actif:
		return
		
	if Input.is_action_just_pressed("ui_down"):
		index_selectionne = (index_selectionne + 1) % options_menu.size()
		mettre_a_jour_curseur()
		
	elif Input.is_action_just_pressed("ui_up"):
		index_selectionne = (index_selectionne - 1)
		if index_selectionne < 0:
			index_selectionne = options_menu.size() - 1
		mettre_a_jour_curseur()

	if Input.is_action_just_pressed("ui_accept"):
		actif = false # On bloque le menu pendant que l'action s'exécute
		action_choisie.emit(index_selectionne) # On envoie le choix au combat !

func mettre_a_jour_curseur() -> void:
	var option_cible = options_menu[index_selectionne]
	curseur.global_position.y = option_cible.global_position.y
	curseur.global_position.x = option_cible.global_position.x + 15

func activer() -> void:
	actif = true
	show() # On peut l'afficher si on l'avait caché

func desactiver() -> void:
	actif = false
