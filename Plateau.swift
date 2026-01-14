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
    private func recouvrement_valide(_ c : ProtocolCarte,_ pos : PositionProtocol)->Bool{
        guard tab[pos.y][pos.x]!=nil else {
        return true
    }
        guard c.valeur > tab[pos.y][pos.x].valeur else {
            return false
        }
        return true
    }
    private func plateau_est_vide() -> Bool {
    var estVide = true
    var y = 0

    while y < tab.count && estVide {
        var x = 0
        while x < tab[y].count && estVide {
            if tab[y][x] != nil {
                estVide = false 
            }
            x += 1
        }
        y += 1
    }

    return estVide
}


    private func adjacence_valide(_ c: ProtocolCarte, _ pos: PositionProtocol) -> Bool {
    //Si plateau vide, on peut poser la première carte
    if plateau_est_vide() {
        return true
    }

    //Vérifier les cases adjacentes
    var trouveAdjacente = false
    var dy = -1

    while dy <= 1 && !trouveAdjacente {
        var dx = -1
        while dx <= 1 && !trouveAdjacente {
            // on ignore la case elle-même
            if dx != 0 || dy != 0 {
                let nx = pos.x + dx
                let ny = pos.y + dy

                // vérifier qu’on reste dans le plateau
                if nx >= 0 && nx < 6 && ny >= 0 && ny < 6 {
                    if tab[ny][nx] != nil {
                        trouveAdjacente = true
                    }
                }
            }
            dx += 1
        }
        dy += 1
    }

    return trouveAdjacente
}

    func possibilité_poser_carte(_ c : ProtocolCarte,_ pos : PositionProtocol)->Bool{
        
        //vérifier si la position et la carte fournie sont valides
        assert(c.valeur >=1 && c.valeur <=9 && pos.x >=0 && pos.x <=6 && pos.y>=0 && pos.y<=6,"préconditions non respectées")
        // 2. Vérifier la règle de recouvrement
        guard recouvrement_valide(c, pos) else {
            return false
        }

        // 3. Vérifier la règle d’adjacence
        guard adjacence_valide(pos) else {
            return false
        }

        // 4. Vérifier la contrainte d’aire de jeu (6x6 virtuel)
        guard aire_de_jeu_valide(pos) else {
            return false
        }

        return true
            }
        
}