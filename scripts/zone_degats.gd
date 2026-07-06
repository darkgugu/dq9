extends Area3D

func _ready() -> void:
	print("Le script du piège est bien vivant !")
	
	# FORCE LE BRANCHEMENT : On dit manuellement à Godot d'écouter les contacts
	body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node3D) -> void:
	# Regarde dans ta console pour voir quel objet a triché au lancement !
	print("Objet qui a touché la zone : ", body.name)
	
	# SÉCURITÉ : On n'applique les dégâts QUE si le nom de l'objet contient "Joueur" ou "CharacterBody3D"
	# (Adapte les mots entre guillemets si le nœud de ton personnage a un autre nom)
	if "player" in body.name or "CharacterBody3D" in body.name:
		PlayerData.pv_actuels -= 10
		if PlayerData.pv_actuels < 0:
			PlayerData.pv_actuels = 0
		print("Dégâts appliqués au joueur ! PV restants : ", PlayerData.pv_actuels)
		
		
