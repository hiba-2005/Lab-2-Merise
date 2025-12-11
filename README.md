# Lab 2 — Gestion de stock (Sortie) : Dictionnaire, Règles, MCD, MLD

## 🎯 2. Objectifs pédagogiques

Construire un dictionnaire de données cohérent.

Traduire l’énoncé en règles de gestion (cardinalités, contraintes).

Modéliser les entités et associations dans un MCD Merise.

Transformer le MCD en MLD relationnel (tables, PK, FK).


##   MCD (Modèle Conceptuel de Données)

### Entités :

CLIENT(IdClient, NomClient, PrenomClient, AdresseClient)

PRODUIT(CodeProd, LibProd, PrixUnit)

COMMANDE(NumCmd, DateCmd, AdresseLiv)

### Associations :

🔵 PASSER

Relie CLIENT ↔ COMMANDE

CLIENT (0,N) — PASSER — (1,1) COMMANDE

🔵 CONTENIR (avec QteCmd)

Relie COMMANDE ↔ PRODUIT

COMMANDE (1,N) — CONTENIR(QteCmd) — (0,N) PRODUIT

QteCmd est un attribut d’association, car il dépend du couple (commande, produit).


#### Résultat visuel
<div align="center"> <img src="image/MCD.jpg" alt="Résultat image1" width="1000"/> <p><em>Figure 1</em></p> </div>

## MPD

#### Résultat visuel
<div align="center"> <img src="image/MPD.jpg" alt="Résultat image1" width="1000"/> <p><em>Figure 1</em></p> </div>

## 🔧 Comment ouvrir le fichier SQL 

Ouvre MySQL Workbench.

Menu File → Open SQL Script….

Choisis ton fichier : Base de donnees tp1.sql.

Si Workbench affiche : "Unknown File Encoding"
➤ Tape UTF-8 puis clique OK.

Le fichier s’ouvre dans l’éditeur SQL.
