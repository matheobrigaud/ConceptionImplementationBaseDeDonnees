import csv
import mysql.connector
from datetime import datetime

db = mysql.connector.connect(
    host="127.0.0.1",
    user="root",
    password="",
    database="sae"
)
c = db.cursor()

def lire_csv(nom_fichier):
    with open(nom_fichier, 'r', encoding='utf-8') as f:
        reader = csv.reader(f, delimiter=';')
        lignes = [row for row in reader]
    return lignes[1:]

def nettoyer(valeur):
    return valeur.strip()

def normaliser_nom(valeur):
    return valeur.strip().title()

def convertir_date(valeur):
    valeur = valeur.strip()
    if not valeur:
        return None
    try:
        return datetime.strptime(valeur, "%d/%m/%Y").date()
    except ValueError:
        return None

def nettoyer_poids(valeur):
    valeur = valeur.strip().lower().replace('kg', '').strip()
    try:
        return int(float(valeur))
    except ValueError:
        return None

def nettoyer_entier(valeur):
    valeur = valeur.strip()
    try:
        return int(valeur)
    except ValueError:
        return None
    
def nettoyer_adresse(adresse):
    adresse = adresse.strip()

    for sep in [" - ", ",", "-"]:
        adresse = adresse.replace(sep, " ")

    while "  " in adresse:
        adresse = adresse.replace("  ", " ")

    mots = adresse.split(" ")

    cp    = None
    index_cp = None

    for i, mot in enumerate(mots):
        if mot.isdigit() and len(mot) == 5:
            cp = mot
            index_cp = i
            break

    if index_cp is not None:
        rue   = " ".join(mots[:index_cp]).strip()
        ville = " ".join(mots[index_cp + 1:]).strip()
    else:

        rue   = adresse.strip()
        ville = None

    rue   = normaliser_nom(rue)   if rue   else None
    ville = normaliser_nom(ville) if ville else None

    return rue, cp, ville
    
print("→ Injection Partenaire...")
tabPartenaire = lire_csv('partenaire.csv')

tabPartenaire = lire_csv('partenaire.csv')
partenaires_vus = set()  
noms_vus = set()          

for row in tabPartenaire:
    if len(row) < 2:
        continue
    nom   = normaliser_nom(row[0])
    ville = normaliser_nom(row[1])

    if not nom or not ville:
        continue

    if nom in noms_vus:  
        continue

    rue = input("Saisissez la rue du partenaire " + str(nom) + " : ")
    cp = int(input("Saisissez le code postal du partenaire " + str(nom) + " : "))
    # while len(str(cp))!=5:
    #     cp = int(input("Veuillez saisir un code postal valide (5 chiffres) : "))

    cle = (nom, rue, cp, ville)
    if cle in partenaires_vus:
        continue

    partenaires_vus.add(cle)
    noms_vus.add(nom)    

    c.execute("""
        INSERT IGNORE INTO Partenaire (nomPartenaire, ruePartenaire, cpPartenaire, villePartenaire)
        VALUES (%s, %s, %s, %s)
    """, (nom, rue, cp, ville))

db.commit()
print(len(partenaires_vus), "partenaires insérés.")

print("→ Injection Livreur...")
tabVehicule = lire_csv('vehicule_livreur.csv')

livreurs_vus = set()
for row in tabVehicule:
    if len(row) < 7:
        continue
    nom          = normaliser_nom(row[4])
    prenom       = normaliser_nom(row[5])
    dateEmbauche = convertir_date(row[6])

    if not nom:
        continue
    if nom in livreurs_vus:
        continue
    livreurs_vus.add(nom)

    c.execute("""
        INSERT IGNORE INTO Livreur (nom, prenom, dateEmbauche)
        VALUES (%s, %s, %s)
    """, (nom, prenom, dateEmbauche))

db.commit()
print(len(livreurs_vus), "livreurs insérés.")

print("→ Injection Livraison_Entrante...")
tabEntree = lire_csv('entree.csv')

entrees_vus = set()
nb_entrees = 0
for row in tabEntree:
    if len(row) < 3:
        continue
    dateReception = convertir_date(row[0])
    nbColis       = nettoyer_entier(row[1])
    nomPartenaire = normaliser_nom(row[2])

    if not dateReception or not nomPartenaire:
        continue

    cle = (dateReception, nbColis, nomPartenaire)
    if cle in entrees_vus:
        continue
    entrees_vus.add(cle)

    c.execute("SELECT idPartenaire FROM Partenaire WHERE nomPartenaire = %s LIMIT 1", (nomPartenaire,))
    result = c.fetchone()
    if not result:
        print("Partenaire introuvable :", nomPartenaire, "— ligne ignorée")
        continue

    c.execute("""
        INSERT INTO Livraison_Entrante (dateRéception, nbColis, idPartenaire)
        VALUES (%s, %s, %s)
    """, (dateReception, nbColis, result[0]))
    nb_entrees += 1

db.commit()
print(nb_entrees, "livraisons entrantes insérées.")

print("→ Injection Tournee...")
tabTournee = lire_csv('tournee.csv')

tournees_vus = set()
nb_tournees = 0
for row in tabTournee:
    if len(row) < 5:
        continue
    dateTournee = convertir_date(row[0])
    nomLivreur  = normaliser_nom(row[4])
    distanceEstimee_km = None

    while distanceEstimee_km is None:
        saisie = input(
            "Saisissez la distance estimée de la tournée effectuée par "
            + str(nomLivreur) + " le " + str(dateTournee) + " en km : ")
        try:
            distanceEstimee_km = float(saisie)
        except ValueError:
            print("Veuillez saisir un nombre valide.")
    
    if not dateTournee or not nomLivreur:
        continue

    cle = (dateTournee, nomLivreur)
    if cle in tournees_vus:
        continue
    tournees_vus.add(cle)

    c.execute("SELECT idLivreurs FROM Livreur WHERE nom = %s LIMIT 1", (nomLivreur,))
    result = c.fetchone()
    if not result:
        print("Livreur introuvable :",nomLivreur, "— ligne ignorée")
        continue

    c.execute("""
        INSERT INTO Tournee (dateTournee, distanceEstimée_km_, idLivreurs)
        VALUES (%s, %s, %s)
    """, (dateTournee, distanceEstimee_km, result[0]))
    nb_tournees += 1

db.commit()
print(nb_tournees, "tournées insérées.")

print("→ Injection Client...")
tabLivraison = lire_csv('livraison.csv')
clients_vus = set()

for row in tabLivraison:
    if len(row) < 6:
        continue

    adresse = row[5]
    nomClient = normaliser_nom(row[1])
    rue, cp, ville = nettoyer_adresse(adresse)  

    if not ville:
        ville = normaliser_nom(row[2])

    if not ville:
        continue

    cle = (rue, cp, ville)
    if cle in clients_vus:
        continue
    clients_vus.add(cle)

    c.execute("""
        INSERT INTO Client (rueClient, cpClient, villeClient, nom)
        VALUES (%s, %s, %s, %s)
    """, (rue, cp, ville, nomClient))

db.commit()
print(len(clients_vus), "clients insérés.")

print("→ Injection Livraison_Sortante + Livrer...")
livraisons_vus = set()
nb_livraisons = 0

for row in tabLivraison:
    if len(row) < 8:
        continue
    dateLivraison = convertir_date(row[0])
    nomClient     = normaliser_nom(row[1])
    villeClient   = normaliser_nom(row[2])
    adresse       = nettoyer(row[5])
    poids         = nettoyer_poids(row[4])
    nomLivreur    = normaliser_nom(row[7])   

    if not dateLivraison or not nomLivreur:
        continue

    if poids is None:
        poids = int(input(
            "Veuillez saisir le poids total de la livraison effectuée par "
            + str(nomLivreur) + " le " + str(dateLivraison)
            + " à l'adresse -> " + str(adresse) + " : "))

    cle = (str(dateLivraison), villeClient.lower(), adresse.lower(), nomLivreur.lower())

    if cle in livraisons_vus:
        print("Doublon détecté ->", cle)
        continue
    livraisons_vus.add(cle)

    c.execute("""
        SELECT t.idTournee FROM Tournee t
        JOIN Livreur l ON t.idLivreurs = l.idLivreurs
        WHERE l.nom = %s AND DATE(t.dateTournee) = %s
        LIMIT 1
    """, (nomLivreur, str(dateLivraison)))
    result = c.fetchone()
    if not result:
        print("Tournée introuvable pour", nomLivreur, "le", dateLivraison, "— ligne ignorée")
        continue
    idTournee = result[0]
    
    rue_norm, cp, ville_norm = nettoyer_adresse(adresse)
    if not ville_norm:
        ville_norm = villeClient

    c.execute("""
        SELECT idClient FROM Client
        WHERE villeClient = %s AND rueClient = %s
        LIMIT 1
    """, (ville_norm, rue_norm))
    result = c.fetchone()
    if not result:
        print("Client introuvable :", nomClient, "— ligne ignorée")
        continue
    idClient = result[0]

    c.execute("""
        INSERT INTO Livraison_Sortante (dateLivraison, poids, idTournee)
        VALUES (%s, %s, %s)
    """, (str(dateLivraison), poids, idTournee))
    idLivraisonS = c.lastrowid

    c.execute("""
        INSERT IGNORE INTO Livrer (idLivraisonS, idClient)
        VALUES (%s, %s)
    """, (idLivraisonS, idClient))

    nb_livraisons += 1

db.commit()
print(nb_livraisons, "livraisons sortantes insérées.")

db.close()