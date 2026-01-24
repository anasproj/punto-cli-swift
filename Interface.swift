import Foundation

struct Interface {
    
    // --- GESTION DES COULEURS CONSOLE ---
    // (Pour rendre le jeu plus joli dans le terminal)
    private static let reset = "\u{001B}[0m"
    private static let rouge = "\u{001B}[31m"
    private static let vert = "\u{001B}[32m"
    private static let jaune = "\u{001B}[33m"
    private static let bleu = "\u{001B}[34m"
    private static let gras = "\u{001B}[1m"

    // --- AFFICHAGE ---

    /// Affiche le message de bienvenue
    private static var centreAffichage: Position? = nil

    static func introduction() {
        print("\n\(gras)=========================================")
        print("      BIENVENUE DANS LE JEU PUNTO      ")
        print("=========================================\(reset)\n")
    }

    /// Affiche un message d'information simple
    static func message(_ texte: String) {
        print(texte)
    }

    /// Affiche une erreur (en rouge si le terminal le supporte)
    static func erreur(_ texte: String) {
        print("\(rouge)ERREUR : \(texte)\(reset)")
    }

    /// Affiche l'état du plateau de jeu
    static func afficherPlateau(plateau: Plateau) {

    // Si le centre n'est pas encore défini et que le plateau n'est pas vide
    if centreAffichage == nil {
        // On récupère UNE position existante (la première carte posée)
        if let premierePosition = plateau.premierePosition() {
            centreAffichage = premierePosition
        }
    }

        print("\n   \(gras)--- PLATEAU DE JEU ---\(reset)")
        
        // On affiche une zone virtuelle de -4 à 8 (suffisant pour voir l'action)
        // Les indices des colonnes (X)
        let rayon = 6   // taille de la fenêtre (modifiable)

let centreX = centreAffichage?.x ?? 0
let centreY = centreAffichage?.y ?? 0

let minX = centreX - rayon
let maxX = centreX + rayon
let minY = centreY - rayon
let maxY = centreY + rayon

        print("    ", terminator: "")
        for x in minX...maxX {
            print(String(format: "%2d ", x), terminator: "")
        }
        print("")

        // Les lignes (Y)
        
        for y in minY...maxY{
            print(String(format: "%2d |", y), terminator: "") // Indice ligne
            
            for x in minX...maxX {
                let pos = Position(x: x, y: y)
                if let carte = plateau.carte_position(pos) {
                    // Récupère la couleur pour l'affichage
                    let codeCouleur: String
                    let lettre: String
                    
                    switch carte.couleur {
                    case .rouge: 
                        codeCouleur = rouge
                        lettre = "R"
                    case .vert: 
                        codeCouleur = vert
                        lettre = "V"
                    case .jaune: 
                        codeCouleur = jaune
                        lettre = "J"
                    case .bleu: 
                        codeCouleur = bleu
                        lettre = "B"
                    }
                    
                    // Affiche ex: R5 (Rouge 5)
                    print("\(codeCouleur)\(lettre)\(carte.valeur)\(reset) ", terminator: "")
                } else {
                    // Case vide
                    print(" . ", terminator: "")
                }
            }
            print("") // Saut de ligne après chaque ligne du plateau
        }
        print("------------------------------------------\n")
    }

    /// Affiche quelle carte vient d'être tirée
    static func afficherTirage(joueur: Joueur, carte: Carte) {
        // Petite traduction pour l'affichage console
        let codeCouleur: String
        switch carte.couleur {
            case .rouge: codeCouleur = rouge
            case .vert: codeCouleur = vert
            case .jaune: codeCouleur = jaune
            case .bleu: codeCouleur = bleu
        }
        
        print("\nC'est au tour de \(gras)\(joueur.nom)\(reset).")
        print("Carte tirée : \(codeCouleur)\(carte.couleur) \(carte.valeur)\(reset)")
    }

    /// Affiche le vainqueur de la manche
    static func afficherFinManche(gagnant: Joueur?) {
        print("\n\(gras)-----------------------------------------")
        if let j = gagnant {
            print("🏆 FIN DE MANCHE ! Vainqueur : \(j.nom)")
        } else {
            print("😐 MANCHE NULLE (Égalité)")
        }
        print("-----------------------------------------\(reset)")
    }
    
    /// Affiche les scores actuels
    static func afficherScore(j1: Joueur, j2: Joueur) {
        print("Scores actuels :")
        print("   - \(j1.nom) : \(j1.score) victoire(s)")
        print("   - \(j2.nom) : \(j2.score) victoire(s)\n")
    }

    /// Affiche le grand vainqueur de la partie
    static func afficherVainqueurJeu(joueur: Joueur) {
        print("\n\(gras)\(jaune)VICTOIRE FINALE ")
        print("Félicitations à \(joueur.nom) qui remporte la partie !")
        print("=========================================\(reset)\n")
    }

    // --- SAISIES UTILISATEUR ---

    /// Demande un entier à l'utilisateur de manière sécurisée
    private static func lireEntier(message: String) -> Int {
        while true {
            print(message, terminator: " ")
            
            // SÉCURITÉ ANTI-BOUCLE INFINIE
            // Si readLine ne renvoie rien (bug terminal), on arrête tout de suite le programme.
            guard let input = readLine() else {
                print("\nErreur critique : Impossible de lire le clavier.")
                exit(0) // Coupe le programme net
            }

            if let nombre = Int(input) {
                return nombre
            }
            print("Ce n'est pas un nombre valide. Réessayez.")
        }
    }

    /// Demande une position (x, y) au joueur
    static func demanderPosition() -> Position {
        print("Où voulez-vous poser votre carte ?")
        let x = lireEntier(message: "Colonne (x) :")
        let y = lireEntier(message: "Ligne   (y) :")
        return Position(x: x, y: y)
    }
    static func reinitialiserAffichagePlateau() {
    centreAffichage = nil
}

}