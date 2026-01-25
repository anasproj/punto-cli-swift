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

protocol ProtocolJoueur {
    var pioche: [Carte] {get set}
    var nom: String {get}
    var couleur : Couleur {get}
    var score : Int {get}
    var sonTour : Bool {get set}

    init(nom:String, couleur: Couleur)

    //||Pré : Est_vide_pioche(Joueur) == false
    //||Post :la taille de la Pioche diminue de 1, l'état du joueur est mis à  jour. 
    //Tirer : Joueur -> Joueur x Carte
    mutating func tirer()->Carte

    //Est_vide_pioche : Joueur -> Bool
    func est_vide_pioche()->Bool

    //Consulter_score : Jouer -> Entier
    func consulter_score()->Int

    //Ajouter_victoire_manche : Joueur -> Joueur
    mutating func ajouter_victoire_manche()

    static func changement_joueur(j1: Joueur, j2: Joueur) -> (Joueur, Joueur)


}


struct Joueur: ProtocolJoueur {
    public var nom:String  
    public var couleur: Couleur
    public private(set) var score: Int
    public var sonTour: Bool
    var pioche: [Carte]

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

        //Creer une carte sans importance, qui sers à juste remplir le tableau
        let carteParDefaut = Carte(couleur: self.couleur, valeur: 1)!

        self.pioche = Array(repeating: carteParDefaut, count: 18)
        
        for i in 0..<9 {
            self.pioche[i]=Carte(couleur: self.couleur, valeur: i+1)!
        }
        for j in 9..<18 {
            self.pioche[j]=Carte(couleur:self.couleur, valeur: j-8)!
        }


        
        //MELANGE DES CARTES

        // Création d'un Tuple par défaut pour initialiser le tableau fixe
        let associationParDefaut = (carte: self.pioche[0], valAleatoire: Float(0.0))
        
        //Création du tableau de mélange
        var tableauMelange = Array(repeating: associationParDefaut, count: 18)
        
        //Remplissage case par case , en associant une valeur aleatoire
        for k in 0..<18 {
            let valeur_aleatoire = Float.random(in: 0...1)
            // On remplace la case k par le vrai couple (Carte, Aleatoire)
            tableauMelange[k] = (carte: self.pioche[k], valAleatoire: valeur_aleatoire)
        }
        
        //Tri du tableau
        for i in 0..<18 {
            for j in 1..<18-i {
                if tableauMelange[j-1].valAleatoire > tableauMelange[j].valAleatoire {
                    let temp = tableauMelange[j-1]
                    tableauMelange[j-1] = tableauMelange[j]
                    tableauMelange[j] = temp
                }
            }
        }   
        // Recopie les cartes mélangées dans la pioche
        for k in 0..<18 {
            self.pioche[k] = tableauMelange[k].carte
        }

    }
          
    /*||Rôle : Retire la carte situé au sommet de la pioche (le joueur tire la carte  au somme de la pioche)
    ||Pré : Est_vide_pioche(Joueur) == false
    ||Post :la taille de la Pioche diminue de 1, l'état du joueur est mis à  jour. 
    ||Résultat : renvoie une carte de sa pioche et l'état du joueur est mis à  jour
    ||Invariant : Le nombre total de carte (dans la Pioche + poser sur le plateau) est égal à  18 pour chaque joueur
    Tirer : Joueur -> Joueur x Carte */
    mutating func tirer() -> Carte {
            assert(self.est_vide_pioche() == false, "Erreur : Pioche Vide !")
            let indexDerniereCarte = self.pioche.count-1
            let carteTiree = self.pioche[indexDerniereCarte]
            

            var nouvellePioche = Array(repeating:self.pioche[0], count:indexDerniereCarte)

            // On recopie la pioche sans la derniere carte
            for i in 0..<indexDerniereCarte {
                nouvellePioche[i]=self.pioche[i]
            }
            self.pioche=nouvellePioche
            return carteTiree  
    }




    /*Est_vide_pioche : Joueur -> Bool
    Role : indique si le joueur n'a plus de cates (utile pour la condition d'égalité/fin de manche)*/
    func est_vide_pioche() -> Bool {
        return self.pioche.count == 0
    }


    /*Consulter_score : Jouer -> Entier
    Role : renvoie le nombre de manches gagnées*/
    func consulter_score() -> Int {
        return self.score
    }

    
    /*|| Rôle : Incrémente le nombre de victoires de manche d'un joueur.
    || Pré :
    || Le joueur est valide.
    || Le nombre de victoires de manche du joueur est strictement inférieur à  2.
    || Post : Le nombre de victoires de manche du joueur est augmenté de 1.
    || Résultat :Renvoie le joueur mis à  jour.
    Ajouter_victoire_manche : Joueur -> Joueur*/
    mutating func ajouter_victoire_manche() {
        assert(self.score < 2, "Erreur : Le joueur a déjà 2 victoires.")
        self.score += 1
    }


    /*||Rôle : Change le joueur qui joue
    ||Pré : 
    ||Post : le nouveau joueur n'est pas le même que l'ancien
    ||Résultat : Donne la Pioche à  l'autre joueur :
    Change SonTour à  Vrai l'autre joueur et Faux au joueur actuel*/
     static func changement_joueur(j1: Joueur, j2: Joueur) -> (Joueur, Joueur) {

        var nouveauJ1 = j1
        var nouveauJ2 = j2

        if j1.sonTour {
            nouveauJ1.sonTour = false
            nouveauJ2.sonTour = true
        } else {
            nouveauJ1.sonTour = true
            nouveauJ2.sonTour = false
        }

        return (nouveauJ1, nouveauJ2)
    }


 }