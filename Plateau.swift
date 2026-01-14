/*Type Abstrait : Plateau

Invariant : 
||Le nombre total de cartes posées est <= 36.
|| Une carte visible sur le plateau a toujours une valeur strictement supérieure à  celle qu'elle recouvre (si elle recouvre quelque chose).
||Toute carte (sauf la toute première de la manche) doit être adjacente (côté ou coin) à  au moins une autre carte.

init :
||Rôle : Crée et initialise un plateau vide 
||Pré :
||Post : Le plateau est vide 
|Résultat : Renvoie un plateau ne contenant aucune carte (toutes les cases sont libres) 
init : -> Plateau

Possibilité_poser_carte :
|| Rôle : Vérifie si la carte peut être posée à  la case choisie 
|| Pré : La carte est la position fournies sont valides *(1).
|| Post : Aucune modification du plateau (fonction d'observation uniquement)
|| Résultat : Renvoie Vrai si toutes les conditions sont respectées, Faux sinon 
Possibilité_poser_carte : Plateau x Carte x Position -> Bool
 
Poser_carte : 
||Rôle : Pose une carte sur le plateau à  la position 
||Pré : posibilité_poser_carte(carte) = True
||Post : 
||Résultat : renvoie le plateau avec un changement  d'état (pose la carte à  la case choisie)
Poser_carte : Plateau x Carte  x Position -> Plateau

Victoire_manche  : 
||Rôle : â€” Détermine l'issue de la manche à  partir de l'état du plateau selon les conditions de victoire établies *(2).
||Pré : Le plateau est valide 
||Post : Aucun
||Résultat :
    || Renvoie le joueur gagnant si la manche est remportée,
    || Renvoie Aucun sinon.
Victoire_manche : Plateau -> Joueur U {Aucun}

//PAS A LA BONNE PLACE
// Ajouter_victoire_manche :
|| Rôle : Incrémente le nombre de victoires de manche d'un joueur.

// PAS A LA BONNE PLACE|| Pré :
    || Le joueur est valide.
    || Le nombre de victoires de manche du joueur est strictement inférieur à  2.
|| Post : Le nombre de victoires de manche du joueur est augmenté de 1.
|| Résultat :Renvoie le joueur mis à  jour.
Ajouter_victoire_manche : Joueur -> Joueur


Carte_Position : 
||Rôle : voir quelle carte? il y a ur le Plateau à  une position donnée 
||Pré : Il faut  que la Position se trouve à  l'intérieur du Plateau
||Post : Aucun
||Résultat : Renvoie l'éléemnt se trouvant à  la Position sur le Plateau
Carte_Position : Plateau x Position -> Carte?

*(1) condition poser carte : Adjacence : Sauf pour la première carte, toute carte doit être adjacente (côté ou diagonale) à  une carte déjà  présente.
Recouvrement : On peut poser sur une case vide ou sur une carte existante si la valeur de la nouvelle carte est strictement supérieure.
Aire de jeu : Le plateau est limité à  un rectangle virtuel de 6x6 cases. Aucune carte ne peut être posée si elle porte la distance entre les deux cartes les plus éloignées à  plus de 6 cases (en largeur ou en hauteur).

*(2) condition de victoire : 
Victoire immédiate : Un joueur aligne 5 cartes de sa couleur (horizontalement, verticalement ou diagonalement).
Fin de pioche (36 cartes posées) : Si personne n'a aligné 5 cartes, on compare les alignements inférieurs par ordre de priorité :
Le joueur ayant le plus grand nombre de séries de 4 cartes alignées gagne.
En cas d'égalité, le plus grand nombre de séries de 3 cartes.
En cas d'égalité, le plus grand nombre de séries de 2 cartes.
Si l'égalité persiste, la manche est nulle.*/
protocol PlateauProtocol{
    init()
    func possibilité_poser_carte(_ c : ProtocolCarte,_ pos : PositionProtocol) -> Bool
    mutating func poser_carte(_ c : ProtocolCarte,_ pos : PositionProtocol)
    func victoire_manche()-> Joueur?
    func carte_position(_ pos : PositionProtocol)->Carte?

}

struct PlateauStruct : PlateauProtocol{
    private var tab :[[ProtocolCarte?]]
    init(){
        self.tab=Array(repeating: Array(repeating : nil ,count :6),count:6)
    }
    func possibilité_poser_carte(_ c : ProtocolCarte,_ pos : PositionProtocol)->Bool{
        //vérifier si la position et la carte fournie sont valides
        assert(c.valeur >=1 && c.valeur <=9 && pos.x >=0 && pos.x <=6 && pos.y>=0 && pos.y<=6,"préconditions non respectées"

        }
    }
}