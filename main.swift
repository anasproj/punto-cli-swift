/*var nom1 : String = "Eric"
var nom2 : String = "Sarah"

var c1 : Couleur = .bleu
var c2 : Couleur = .rouge

var j1 : Jeu = Jeu(nomJ1 : nom1, couleurJ1 : c1, nomJ2 : nom2,  couleurJ2: c2)

//var Jeu = Jeu()

print("done")*/

import Foundation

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
    Interface.reinitialiserAffichagePlateau()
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
        // --- PRÉPARATION DE LA MANCHE SUIVANTE ---
        Interface.message("\n🔄 Personne n'a encore 2 victoires. On lance la manche suivante !")
        
        // 1. On sauvegarde les scores actuels
        let scoreJ1 = jeu.j1.consulter_score()
        let scoreJ2 = jeu.j2.consulter_score()
        
        // 2. On recrée le Jeu et le Plateau (ce qui remet les pioches à neuf, mais score à 0)
        // Note: Ici on recrée carrément l'objet jeu pour être sûr que tout est propre
        let nom1 = jeu.j1.nom
        let c1 = jeu.j1.couleur
        let nom2 = jeu.j2.nom
        let c2 = jeu.j2.couleur
        
        jeu = Jeu(nomJ1: nom1, couleurJ1: c1, nomJ2: nom2, couleurJ2: c2)
        
        // 3. On restaure les scores en utilisant la fonction autorisée "ajouter_victoire_manche"
        // On boucle autant de fois que nécessaire pour revenir au score d'avant
        for _ in 0..<scoreJ1 {
            jeu.j1.ajouter_victoire_manche()
        }
        
        for _ in 0..<scoreJ2 {
            jeu.j2.ajouter_victoire_manche()
        }
        
        // 4. La boucle while(partieEnCours) va reprendre avec des joueurs tout neufs mais avec le bon score !
    }
}
