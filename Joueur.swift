import Foundation

/*
Type abstrait : Joueur 

-Pioche : Pile de cartes de la couleur du joueur
-Nom :  Nom pour le distinger
-Couleur : {rouge, jaune, vert, bleu}
-Score  : Entier de 0 à  2 
- SonTour : Bool, désigne la personne qui doit jouer (True si la personne joue, False sinon)

Invariant : 
||Toutes les cartes dans la Pioche ont la même Couleur que le joueur.
||La Pioche contient exactement 18 cartes initialement (chaque valeur de 1 à  9 en double).
||Le score ne peut pas dépasser 2.
*/

struct Joueur {
    var pioche: [Carte]
    let nom: String
    let couleur : Couleur
    var score : Int
    var sonTour : Bool

    /*init : 
    ||Rôle : Crée un nouveau joueur 
    ||Pre : La couleur choisie n'est pas déjà  prise par un autre joueur 
    ||Post : le score est égal à  0, le nom et la couleur correspondent aux paramètres saisis dans la fonction 
    ||Résultat : renvoie un joueur avec sa Pioche, son nom, sa couleur et son nombre de victoire de partie = 0
    init :  Nom x Couleur  -> Joueur
*/
    init(nom:String, couleur:Couleur) {
        self.nom = nom
        self.couleur = couleur
        self.score = 0
        self.sonTour = false
        self.pioche = []

        for v in 1...9 {
            if let c1 = Carte(couleur: couleur, valeur: v) {
                self.pioche = self.pioche + [c1]
            }
            if let c2 = Carte(couleur: couleur, valeur: v) {
                self.pioche = self.pioche + [c2]
            }
        }
    }


  
    

}