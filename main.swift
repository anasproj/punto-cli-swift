/*var nom1 : String = "Eric"
var nom2 : String = "Sarah"

var c1 : Couleur = .bleu
var c2 : Couleur = .rouge

var j1 : Jeu = Jeu(nomJ1 : nom1, couleurJ1 : c1, nomJ2 : nom2,  couleurJ2: c2)

//var Jeu = Jeu()

print("done")*/

import Foundation

<<<<<<< HEAD
// 1. Introduction
Interface.introduction()

// 2. Initialisation du Jeu
// On pourrait demander les noms via l'interface, mais on les fixe ici pour l'instant
let j1Nom = "Joueur 1"
let j2Nom = "Joueur 2"

var jeu = Jeu(nomJ1: j1Nom, couleurJ1: .rouge, nomJ2: j2Nom, couleurJ2: .bleu)

// Variable pour savoir si on continue de jouer
var partieEnCours = true

while partieEnCours {
    
    // --- DÉBUT D'UNE MANCHE ---
    var mancheTerminee = false
    
    // On affiche le plateau vide au début
    Interface.afficherPlateau(plateau: jeu.plateau)
    
    while !mancheTerminee {
        
        // A. Identifier le joueur dont c'est le tour
        // Attention : 'jeu' est une struct, on doit modifier la copie stockée dans jeu
        var joueurActuel = jeu.j1.sonTour ? jeu.j1 : jeu.j2
        
        // B. Tirer une carte
        if joueurActuel.est_vide_pioche() {
            Interface.message("La pioche de \(joueurActuel.nom) est vide ! Il passe son tour.")
            jeu.changement_joueur()
            continue
        }
        
        let carteTiree = joueurActuel.tirer()
        
        // Mise à jour immédiate du joueur dans la structure Jeu (car struct = copie)
        if jeu.j1.sonTour { jeu.j1 = joueurActuel } else { jeu.j2 = joueurActuel }
        
        Interface.afficherTirage(joueur: joueurActuel, carte: carteTiree)
        
        // C. Boucle de saisie valide
        var coupValide = false
        while !coupValide {
            let pos = Interface.demanderPosition()
            
            if jeu.plateau.possibilité_poser_carte(carteTiree, pos) {
                jeu.plateau.poser_carte(carteTiree, pos)
                coupValide = true
                Interface.message("Carte posée avec succès !")
            } else {
                Interface.erreur("Coup impossible (Règles : Adjacence, Recouvrement, Aire 6x6). Réessayez.")
            }
        }
        
        // D. Affichage après le coup
        Interface.afficherPlateau(plateau: jeu.plateau)
        
        // E. Vérification victoire manche
        if let gagnantManche = jeu.plateau.victoire_manche() {
            Interface.afficherFinManche(gagnant: gagnantManche)
            
            // Mise à jour des scores
            if gagnantManche.couleur == jeu.j1.couleur {
                jeu.j1.ajouter_victoire_manche()
            } else {
                jeu.j2.ajouter_victoire_manche()
            }
            
            Interface.afficherScore(j1: jeu.j1, j2: jeu.j2)
            mancheTerminee = true
            
        } else {
            // Si personne n'a gagné la manche et que le plateau est plein (36 cartes)
            // Note: ta fonction victoire_manche gère déjà l'égalité normalement, 
            // mais on peut ajouter une sécurité si besoin.
            // Ici, on passe juste au joueur suivant.
            jeu.changement_joueur()
        }
    }
    
    // --- FIN DE MANCHE ---
    
    // Vérification victoire JEU (2 manches gagnantes)
    if jeu.victoire_jeu(joueur: jeu.j1) {
        Interface.afficherVainqueurJeu(joueur: jeu.j1)
        partieEnCours = false
    } else if jeu.victoire_jeu(joueur: jeu.j2) {
        Interface.afficherVainqueurJeu(joueur: jeu.j2)
        partieEnCours = false
    } else {
        // Préparation manche suivante (Réinitialisation plateau, etc.)
        // IMPORTANT : Dans cette version simple, comme Jeu est une Struct immuable sur certains points,
        // le plus simple pour "relancer" une manche proprement avec des nouvelles pioches serait de recréer les objets
        // ou d'avoir une fonction "resetManche".
        // Pour l'instant, le programme s'arrête ici car on n'a pas codé la réinitialisation de la pioche.
        Interface.message("Fin de la manche. Relancez le programme pour jouer la suite (Version V1).")
        partieEnCours = false
    }
}
=======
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
>>>>>>> main
