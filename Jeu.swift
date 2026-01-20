import Foundation

/*
 Type abstrait : Jeu
 Invariant :
 ||J1.SonTour != J2.SonTour (Un seul joueur peut jouer à la fois).
 */

protocol ProtocolJeu {
    var j1: Joueur { get set }
    var j2: Joueur { get set }
    
    var plateau: Plateau { get set }  
    
    // init_jeu : Nom1 x Couleur1 x Nom2 x Couleur2 -> Jeu
    init(nomJ1: String, couleurJ1: Couleur, nomJ2: String, couleurJ2: Couleur)

    mutating func changement_joueur()

    func victoire_jeu(joueur: Joueur) -> Bool
}

struct Jeu: ProtocolJeu {
    
    var j1: Joueur
    var j2: Joueur
    
    var plateau: Plateau

    init(nomJ1: String, couleurJ1: Couleur, nomJ2: String, couleurJ2: Couleur) {

        print("je doit faire l'init d'un Jeu")        
        // 1. On crée les deux joueurs
        self.j1 = Joueur(nom: nomJ1, couleur: couleurJ1)
        self.j2 = Joueur(nom: nomJ2, couleur: couleurJ2)
        
        // Par défaut, le Joueur 1 commence
        self.j1.sonTour = true
        self.j2.sonTour = false
        
        
        self.plateau = Plateau(joueurs: [self.j1, self.j2])
    }


    /*||Rôle : Change le joueur qui joue
    ||Pré : 
    ||Post : le nouveau joueur n'est pas le même que l'ancien
    ||Résultat : Donne la Pioche à  l'autre joueur :
    Change SonTour à  Vrai l'autre joueur et Faux au joueur actuel*/
    mutating func changement_joueur() {
        //Si c'etait le tour du j1
        if (self.j1.sonTour == true) {
            self.j1.sonTour = false
            self.j2.sonTour = true
        }
        //Si c'etait le tour du j2
        else {
            self.j2.sonTour = false
            self.j1.sonTour = true
        }

    }


    /*||Rôle : Compte le nombre de parties gagnées, et regarde si égale 2 
    ||Pré : 
    ||Post : 
    ||Résultat : renvoie true si un joueur à  deux parties gagnées, false sinon  
    ||Invariant : le nombre de parties gagnées pour chaque joueur est strictement inférieur à  trois*/
    func victoire_jeu(joueur: Joueur) -> Bool {
        return joueur.consulter_score() == 2 
    }
}
    
    
