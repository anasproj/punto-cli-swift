/*Type abstrait : Position
|| Représente une case du plateau de jeu.

Propriétés :
|| x : Coordonnée horizontale
|| y : Coordonnée verticale

créer_position : Int x Int --> Position
pour créer une position que l'on utilise pour poser, regarder une carte 

Egalité_position :
    || Rôle : Déterminer si deux positions désignent exactement la même case du plateau.

|| Pré : Les deux positions sont valides.
|| Post :
    || Aucune modification de l'état du jeu.
    || Fonction d'observation uniquement.
|| Résultat :
    || Renvoie Vrai si et seulement si les deux positions correspondent à  une même case du plateau.
    || Renvoie Faux sinon.
Egalité_position : Position x Position -> Bool
*/
protocol PositionProtocol {

    // Coordonnée horizontale
    var x: Int { get }

    // Coordonnée verticale
    var y: Int { get }
    //static func creer_position(x: Int, y: Int) -> Self
    /// Détermine si deux positions désignent la même case du plateau
    /// - Pre: Les deux positions sont valides
    /// - Post: Aucune modification de l'état du jeu (fonction d'observation)
    func egalite_position(_ pos: Position) -> Bool
}
struct Position: PositionProtocol {

    let x: Int
    let y: Int

    // creer_position : Int x Int -> Position
    // Crée une position à partir de ses coordonnées
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
    /*static func creer_position(x: Int, y: Int) -> PositionPlateau {
        return PositionPlateau(x: x, y: y)
    }*/
    // Egalité_position : Position x Position -> Bool
    func egalite_position(_ pos: Position) -> Bool {
        return self.x == pos.x && self.y == pos.y
    }
}

