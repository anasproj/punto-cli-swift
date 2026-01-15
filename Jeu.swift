import Foundation

/*
 Type abstrait : Jeu
 Invariant :
 ||J1.SonTour != J2.SonTour (Un seul joueur peut jouer à la fois).
 */

protocol ProtocolJeu {
    var j1: Joueur { get set }
    var j2: Joueur { get set }
    
    // var plateau: Plateau { get set } // EN ATTENTE DE TON COLLÈGUE
    
    // init_jeu : Nom1 x Couleur1 x Nom2 x Couleur2 -> Jeu
    init(nomJ1: String, couleurJ1: Couleur, nomJ2: String, couleurJ2: Couleur)

    mutating func changement_joueur() -> Joueur x Joueur

    func victoire_jeu(joueur: Joueur) -> Bool
}

struct Jeu: ProtocolJeu {
    
    var j1: Joueur
    var j2: Joueur
    
    // var plateau: Plateau // EN ATTENTE

    init(nomJ1: String, couleurJ1: Couleur, nomJ2: String, couleurJ2: Couleur) {
        
        // 1. On crée les deux joueurs
        self.j1 = Joueur(nom: nomJ1, couleur: couleurJ1)
        self.j2 = Joueur(nom: nomJ2, couleur: couleurJ2)
        
        // Par défaut, le Joueur 1 commence
        self.j1.sonTour = true
        self.j2.sonTour = false
        
        
        // self.plateau = Plateau() //ATTENTE

    
    }

    mutating func changement_joueur() {
        
    }
    
    func victoire_jeu(joueur: Joueur) -> Bool {
        
    }
}