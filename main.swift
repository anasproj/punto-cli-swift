import Foundation

// 1. Introduction
Interface.introduction()

// 2. Initialisation du Jeu
let j1Nom = "Joueur 1"
let j2Nom = "Joueur 2"

var j1CommenceLaManche = true
var jeu = Jeu(nomJ1: j1Nom, couleurJ1: .rouge, nomJ2: j2Nom, couleurJ2: .bleu)

// Variable pour savoir si on continue de jouer
var partieEnCours = true

while partieEnCours {
    
    //DEBUT D'UNE MANCHE
    var mancheTerminee = false
    
    // On définit qui commence cette manche précise
    jeu.j1.sonTour = j1CommenceLaManche
    jeu.j2.sonTour = !j1CommenceLaManche

    // On affiche le plateau vide au début
    Interface.reinitialiserAffichagePlateau()
    Interface.afficherPlateau(plateau: jeu.plateau)
    
    while !mancheTerminee {
        
        // A. Identifier le joueur dont c'est le tour
        //'Jeu' est une struct, on doit modifier la copie stockée dans jeu
        var joueurActuel: Joueur
        if jeu.j1.sonTour {
            joueurActuel = jeu.j1
        } else {
            joueurActuel = jeu.j2
        }

        
        // B. Tirer une carte
        if joueurActuel.est_vide_pioche() {
            //On vérifie si l'autre joueur a encore des cartes
            let autreJoueur: Joueur
            if jeu.j1.sonTour {
                autreJoueur = jeu.j2
            } else {
                autreJoueur = jeu.j1
            }

            
            if autreJoueur.est_vide_pioche() {
                // Si les deux n'ont plus de cartes, la manche est finie
                let gagnantFinal = jeu.plateau.victoire_manche()
                Interface.afficherFinManche(gagnant: gagnantFinal)
                
                // On attribue le point au gagnant du tie-break (si il y en a un)
                if let g = gagnantFinal {
                    if g.couleur == jeu.j1.couleur { jeu.j1.ajouter_victoire_manche() }
                    else { jeu.j2.ajouter_victoire_manche() }
                    Interface.afficherScore(j1: jeu.j1, j2: jeu.j2)
                }
                
                mancheTerminee = true
                continue
            }
            
            // Si seul le joueur actuel est vide, il passe juste son tour
            Interface.message("La pioche de \(joueurActuel.nom) est vide ! Il passe son tour.")
            // On récupère le tuple (nouveauJ1, nouveauJ2)
            let (nouveauJ1, nouveauJ2) = Joueur.changement_joueur(j1: jeu.j1, j2: jeu.j2)

            // On met à jour l'état du jeu
            jeu.j1 = nouveauJ1
            jeu.j2 = nouveauJ2
            continue
        }
        
        let carteTiree = joueurActuel.tirer()
        
        // Mise à jour immédiate du joueur dans la structure Jeu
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
            
        } 
        else if jeu.j1.est_vide_pioche() && jeu.j2.est_vide_pioche() {
            // Cas d'égalité : Plus de cartes et aucun gagnant 
            Interface.afficherFinManche(gagnant: nil)
            mancheTerminee = true
        }
        else {
            //On passe juste au joueur suivant.
            // On récupère le tuple (nouveauJ1, nouveauJ2)
            let (nouveauJ1, nouveauJ2) = Joueur.changement_joueur(j1: jeu.j1, j2: jeu.j2)

            // On met à jour l'état du jeu
            jeu.j1 = nouveauJ1
            jeu.j2 = nouveauJ2
        }
    }
    
    //FIN DE MANCHE
    
    // Vérification victoire JEU (2 manches gagnantes)
    if jeu.victoire_jeu(joueur: jeu.j1) {
        Interface.afficherVainqueurJeu(joueur: jeu.j1)
        partieEnCours = false
    } else if jeu.victoire_jeu(joueur: jeu.j2) {
        Interface.afficherVainqueurJeu(joueur: jeu.j2)
        partieEnCours = false
    } else {
        //PRÉPARATION DE LA MANCHE SUIVANTE
        Interface.message("\n Personne n'a encore 2 victoires. On lance la manche suivante !")

        // On inverse qui commencera la prochaine fois
        j1CommenceLaManche = !j1CommenceLaManche
        
        // 1. On sauvegarde les scores actuels
        let scoreJ1 = jeu.j1.consulter_score()
        let scoreJ2 = jeu.j2.consulter_score()
        
        // 2. On recrée le Jeu et le Plateau (ce qui remet les pioches à neuf, mais score à 0)
        // Ici on recrée l'objet jeu pour être sûr que tout est propre
        let nom1 = jeu.j1.nom
        let c1 = jeu.j1.couleur
        let nom2 = jeu.j2.nom
        let c2 = jeu.j2.couleur
        
        jeu = Jeu(nomJ1: nom1, couleurJ1: c1, nomJ2: nom2, couleurJ2: c2)
        
        // 3. On restaure les scores en utilisant la fonction "ajouter_victoire_manche"
        // On boucle autant de fois que nécessaire pour revenir au score d'avant
        for _ in 0..<scoreJ1 {
            jeu.j1.ajouter_victoire_manche()
        }
        
        for _ in 0..<scoreJ2 {
            jeu.j2.ajouter_victoire_manche()
        }
        
        // 4. La boucle while(partieEnCours) va reprendre avec des "nouveaux" joueurs mais avec le bon score
    }
}
