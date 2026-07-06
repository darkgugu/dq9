extends RichTextLabel

func ajouter_message(message: String):
	# Ajoute une nouvelle ligne avec un saut de ligne
	append_text(message + "\n")
	
	# Optionnel : Si tu veux mettre une couleur différente pour les dégâts
	# append_text("[color=red]" + message + "[/color]\n")

func _ready():
	# Active le BBCode pour pouvoir mettre des couleurs
	bbcode_enabled = true

# Cette fonction peut être appelée de n'importe où
func ajouter_log(texte: String, couleur: String = "white"):
	append_text("[color=" + couleur + "]" + texte + "[/color]\n")
