/*var nom1 : String = "Eric"
var nom2 : String = "Sarah"

var c1 : Couleur = .bleu
var c2 : Couleur = .rouge

var j1 : Jeu = Jeu(nomJ1 : nom1, couleurJ1 : c1, nomJ2 : nom2,  couleurJ2: c2)

//var Jeu = Jeu()

print("done")*/

import Foundation

print("--- Test du jeu Punto ---")

// 1. Initialisation du Jeu
// Initialise le plateau et les deux joueurs avec leurs pioches de 18 cartes
var monJeu = Jeu(nomJ1: "Alice", couleurJ1: .rouge, nomJ2: "Bob", couleurJ2: .bleu)
print("Jeu initialisé : \(monJeu.j1.nom) (\(monJeu.j1.couleur)) vs \(monJeu.j2.nom) (\(monJeu.j2.couleur))")

// 2. Test du premier tour (Alice)
print("\n--- Tour 1 : \(monJeu.j1.nom) ---")
let carteAlice = monJeu.j1.tirer() // Alice tire une carte de sa pioche
print("\(monJeu.j1.nom) a tiré une carte de valeur \(carteAlice.valeur)")

let pos1 = Position(x: 0, y: 0) // Création d'une position

// Vérification de la possibilité de poser
if monJeu.plateau.possibilité_poser_carte(carteAlice, pos1) {
    monJeu.plateau.poser_carte(carteAlice, pos1) // Pose la carte sur le plateau
    print("Carte posée en (0,0)")
}

// Changement de joueur
monJeu.changement_joueur() // Alterne le tour vers Bob
print("C'est maintenant au tour de : \(monJeu.j1.sonTour ? monJeu.j1.nom : monJeu.j2.nom)")

// 3. Test du deuxième tour (Bob)
print("\n--- Tour 2 : \(monJeu.j2.nom) ---")
let carteBob = monJeu.j2.tirer()
print("\(monJeu.j2.nom) a tiré une carte de valeur \(carteBob.valeur)")

// Bob essaie de poser à côté (en 0,1) pour respecter la règle d'adjacence
let pos2 = Position(x: 0, y: 1)
if monJeu.plateau.possibilité_poser_carte(carteBob, pos2) {
    monJeu.plateau.poser_carte(carteBob, pos2)
    print("Carte posée en (0,1)")
} else {
    print("Coup invalide pour Bob")
}

// 4. Vérification de l'état
print("\n--- État final du test ---")
if let carteCentrale = monJeu.plateau.carte_position(pos1) {
    print("La carte en (0,0) est de couleur \(carteCentrale.couleur) et de valeur \(carteCentrale.valeur)")
}

print("Nombre de cartes restantes pour Alice : \(monJeu.j1.pioche.count)")
print("Nombre de cartes restantes pour Bob : \(monJeu.j2.pioche.count)")

// Test des conditions de victoire (doit être nil car seulement 2 cartes posées)
if let gagnant = monJeu.plateau.victoire_manche() {
    print("Gagnant de la manche : \(gagnant.nom)")
} else {
    print("Pas encore de gagnant pour la manche.")
}

print("--- Fin du test ---")
