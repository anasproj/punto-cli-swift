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
    init(joueurs:[Joueur])
    func possibilité_poser_carte(_ c : Carte,_ pos : Position) -> Bool
    mutating func poser_carte(_ c : Carte,_ pos : Position)
    func victoire_manche()-> Joueur?
    func carte_position(_ pos : Position)->Carte?

}

struct Plateau : PlateauProtocol{
    private var tab :[Position:Carte]=[:]
    private var joueurs: [Joueur]

    init(joueurs:[Joueur]){
        self.tab=[:]
        self.joueurs=joueurs
    }
    private func recouvrement_valide(_ c : Carte,_ pos : Position)->Bool{
        if let ancienne=tab[pos]{
            return c.valeur>ancienne.valeur
        }
        return true
    }
    private func plateau_est_vide() -> Bool {
        return tab.isEmpty
}


    private func adjacence_valide(_ pos: Position) -> Bool {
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
                    let voisin = Position(x:pos.x+dx,y:pos.y+dy)
                    if tab[voisin]!=nil{
                        trouveAdjacente=true
                    }
                }
                dx += 1
            }
            dy += 1
        }
        return trouveAdjacente
    }
    private func aire_de_jeu_valide(_ pos: Position) -> Bool {
            // si le plateau est vide, largeur et hauteur = 1 -> OK
        if plateau_est_vide() {
            return true
        }
            
        // initialisation min/max avec la nouvelle carte
        var minX = pos.x
        var maxX = pos.x
        var minY = pos.y
        var maxY = pos.y
        
        // parcourir toutes les cartes déjà posées
        for cartePos in tab.keys {
            if cartePos.x < minX {
                minX = cartePos.x
            }
            if cartePos.x > maxX {
                maxX = cartePos.x
            }
            if cartePos.y < minY {
                minY = cartePos.y
            }
            if cartePos.y > maxY {
                maxY = cartePos.y
            }
        }
            
        let largeur = maxX - minX + 1
        let hauteur = maxY - minY + 1
            
        // vérifier que la largeur et la hauteur ne dépassent pas 6
        if largeur <= 6 && hauteur <= 6 {
            return true
        } else {
            return false
        }
    }
    func possibilité_poser_carte(_ c : Carte,_ pos : Position)->Bool{
        
        //vérifier si la position et la carte fournie sont valides
        assert(c.valeur >=1 && c.valeur <=9 ,"préconditions non respectées")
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
    mutating func poser_carte(_ c: Carte, _ pos: Position) {
        assert(possibilité_poser_carte(c, pos), "Coup invalide")
        tab[pos] = c
    }
    func carte_position(_ pos: Position) -> Carte? {
        return tab[pos]
    }
    // Vérifie s'il y a un alignement de n cartes pour une couleur donnée
    /*private func compteAlignements(_ n: Int, couleur: Couleur) -> Int {
    let directions = [(1,0),(0,1),(1,1),(1,-1)]
    var total = 0

    for pos in tab.keys {
        guard tab[pos]?.couleur == couleur else { continue }

        for (dx, dy) in directions {
            // Vérifier que pos est le DÉBUT de l’alignement
            let precedent = Position(x: pos.x - dx, y: pos.y - dy)
            if tab[precedent]?.couleur == couleur { continue }

            // Compter la longueur
            var longueur = 1
            while longueur < n {
                let p = Position(x: pos.x + dx * longueur,
                                 y: pos.y + dy * longueur)
                if tab[p]?.couleur == couleur {
                    longueur += 1
                } else {
                    break
                }
            }

            // Vérifier que c’est EXACTEMENT n
            let suivant = Position(x: pos.x + dx * longueur,
                                    y: pos.y + dy * longueur)

            if longueur == n && tab[suivant]?.couleur != couleur {
                total += 1
            }
        }
    }
    return total
}*/

    private func compteAlignements(_ n: Int, couleur: Couleur) -> Int { //possible erreur dans le comptage des alignements<5
        var compte = 0

        for pos in tab.keys {
            guard let carte = tab[pos], carte.couleur == couleur else { continue }

            // directions : horizontal, vertical, diagonales
            let directions = [
                (dx: 1, dy: 0),   // horizontal
                (dx: 0, dy: 1),   // vertical
                (dx: 1, dy: 1),   // diagonale haut-droite
                (dx: 1, dy: -1)   // diagonale bas-droite
            ]

            for dir in directions {
                var countDir = 1
                var x = pos.x
                var y = pos.y

                while countDir < n {
                    x += dir.dx
                    y += dir.dy
                    let posSuivante = Position(x: x, y: y)
                    if let c = tab[posSuivante], c.couleur == couleur {
                        countDir += 1
                    } else {
                        break
                    }
                }
                if countDir == n {
                    compte += 1
                }
            }
        }
        return compte
    }

    func victoire_manche() -> Joueur? {

        var gagnant: Joueur? = nil

        //Vérification victoire immédiate (5 cartes alignées)
        var i = 0
        while i < joueurs.count && gagnant == nil {
            let joueur = joueurs[i]
            let nbAlign5 = compteAlignements(5, couleur: joueur.couleur)
            if nbAlign5 > 0 {
                gagnant = joueur
            }
            i += 1
        }

        //Vérification fin de pioche / plateau rempli
        if gagnant == nil && tab.count >= 36 {

        var meilleurJoueur: Joueur? = nil
        var maxS4 = -1
        var maxS3 = -1
        var maxS2 = -1
        var egalite = false

        var j = 0
        while j < joueurs.count {
            let joueur = joueurs[j]
            let s4 = compteAlignements(4, couleur: joueur.couleur)
            let s3 = compteAlignements(3, couleur: joueur.couleur)
            let s2 = compteAlignements(2, couleur: joueur.couleur)

            if s4 > maxS4 ||    (s4 == maxS4 && s3 > maxS3) ||   (s4 == maxS4 && s3 == maxS3 && s2 > maxS2) {
                // Nouveau leader
                meilleurJoueur = joueur
                maxS4 = s4
                maxS3 = s3
                maxS2 = s2
                egalite = false
            } else if s4 == maxS4 && s3 == maxS3 && s2 == maxS2 {
                // Égalité avec le leader actuel
                egalite = true
            }

                j += 1
        }

        if !egalite {
            gagnant = meilleurJoueur
        }
        // sinon gagnant reste nil en cas d'égalité
        }

        //Retour final
        return gagnant
    }

}
