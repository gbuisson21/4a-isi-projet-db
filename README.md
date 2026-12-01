# 4a-isi-projet-db

| Fichier | Rôle |
|---|---|
| `tables.sql` | Schéma de la base SQLite |
| `data.sql` | Données : produits, menus, comptes, commandes, fermetures |

Le back crée `kfet.db` à partir de `tables.sql` + `data.sql` au premier lancement, si le fichier n'existe pas. Pour repartir de ces données, supprimer `4a-isi-projet-back/kfet.db` puis relancer le back.

## Comptes

| Identifiant | Mot de passe | Rôle |
|---|---|---|
| `admin` | `admin1234` | Administrateur |
| `alice` | `alice1234` | Cliente (commandes le 2, le 3 et le 10 décembre + historique) |
| `bob` | `bob1234` | Client, 3 commandes non retirées (alerte « souvent absents ») |
| `chloe` | `chloe1234` | Compte bloqué (connexion refusée) |
| `dylan`, `emma`, `hugo`, `ines`, `lucas` | identifiant + `1234` | Clients (`hugo` : 2 commandes non retirées) |

## Contenu

- **40 produits**, dont 2 épuisés (Kinder bueno white, Soupe du jour) et 2 presque épuisés (Lion, Muffin myrtille).
- **8 menus** : Formule Pizza + soda (novembre–décembre), Formule Midi et Petit-déj révisions (en cours), Menu de la semaine (du lundi 30/11 au vendredi 04/12), Menu du jour (mercredi 02/12 seulement), Spécial partiels (du 07/12 au 11/12), et deux menus terminés.
- **Jours de fermeture** : 20/11, 04/12 (journée portes ouvertes), 25/12, 01/01.
- **34 commandes** :

  | Jour | Commandes |
  |---|---|
  | du 17/11 au 01/12 | historique : retirées, non retirées, et une commande jamais traitée (« Date passée ») |
  | **mer 02/12** | **7** : 5 à retirer (dont celle d'Alice, à scanner) et 2 déjà retirées |
  | jeu 03/12 | 4 à retirer (dont Alice) |
  | ven 04/12 | Kfet fermée |
  | lun 07/12, mar 08/12 | 3 et 2 à retirer |
  | jeu 10/12 | 1 à retirer (Alice, menu Spécial partiels) |

## Scénario de démonstration conseillé (mercredi 2 décembre)

1. **Visiteur** : planning de la semaine (jour fermé, menus par jour), produits (épuisés / stock faible).
2. **Alice** : réserver un menu, voir « Mes réservations » (QR code de la commande du jour), annuler une commande à venir.
3. **Chloé** : connexion refusée (compte bloqué).
4. **Admin** :
   - Commandes du jour : scanner le QR d'Alice (ou coller son code de retrait), marquer un client « Non venue » ;
   - Comptes : alerte sur Bob et Hugo, bloquer / débloquer un compte ;
   - Produits, Menus, Fermetures : modifier un stock, créer un menu, ajouter un jour de fermeture.
