extends Node3D

# On précharge la scène de combat pour l'avoir sous la main
var scene_combat = preload("res://combat.tscn")

func lancer_combat(monstre_a_charger : StatistiquesMonstre):
	# 1. On crée une instance de la scène de combat
	var instance = scene_combat.instantiate()
	
	# 2. On lui donne le "CD" du monstre (le fichier .tres)
	instance.monstre_data = monstre_a_charger
	
	# 3. On l'ajoute à l'arbre pour qu'elle s'affiche
	get_tree().root.add_child(instance)
	
	# 4. (Optionnel) Tu peux cacher ta carte pendant le combat
	self.visible = false
