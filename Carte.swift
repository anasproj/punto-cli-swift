import Foundation

//Type Abstrait : Carte
//Propriétés :
//-Couleur : {jaune, rouge, bleu, vert}
//-Valeur : Entier de 1 à  9 inclus.

//Invariant : 
//||Une carte ne peut pas changer de valeur ou de couleur après sa création.


//Contraintes : 
//|| Chaque joueur possède initialement 18 cartes de sa couleur respective. 
//|| Il possède chaque valeur (de 1 à  9) en double. 
//|| Toutes les cartes sont disposées face cachée dans la pile (pioche) du joueur*

protocol ProtocolCarte {
    var couleur : Couleur { get }
    var valeur : Int { get }
}

enum Couleur: String {
    case bleu
    case rouge
    case vert
    case jaune
}

struct Carte: ProtocolCarte {
    let couleur : Couleur //let car non modifiable
    let valeur: Int

    init?(couleur:Couleur, valeur:Int) {
        guard ( valeur >= 1 && valeur <= 9) else {
            return nil
        }
        self.couleur = couleur
        self.valeur = valeur
    } 
}