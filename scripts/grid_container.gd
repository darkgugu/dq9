extends GridContainer

@onready var message_principal = %Label

func animer_cartes(descendre: bool):
	var cible_y = 448 if descendre else 620 # Remplace 200 par ta valeur de descente
	var tween = create_tween()
	print("la fonction marche") 
	# On anime la position du conteneur de tes cartes
	tween.tween_property($".", "position:y", cible_y, 0.5).set_trans(Tween.TRANS_CUBIC)

# Et maintenant, quand tu as un message, c'est super simple :
func afficher_message(texte: String):
	animer_cartes(true) # Descend
	message_principal.text = texte
	# ... logique d'attente ...
	# animer_cartes(false) # Remonte
