#Colis reçus par partenaire        
Select count(nbColis) as nbColisPartenaire, nomPartenaire from Livraison_Entrante le
Join partenaire p on p.idPartenaire = le.idPartenaire
Group by nomPartenaire ;

#Livreurs avec 2 tournées ou plus        
Select nom, prenom, dateEmbauche, count(idTournee) as nbTournee from Livreur l
Join tournee t on t.idLivreur = l.idLivreur  
Group by nom, prenom, dateEmbauche
Having count(idTournee) >= 2
Order by 4;

#Villes avec poids livré > 50 kg        GROUP BY HAVING
Select c.nom, villeClient, sum(poids) as sommePoidsLivre from client c
Join livrer l on l.idClient = c.idClient
Join Livraison_Sortante ls on ls.idLivraisonS = l.idLivraisonS
Group by c.nom, villeClient
Having sum(poids) > 50
Order by 3 ;

#Partenaires sans tournée associée        Différence algébrique
Select p.idPartenaire, nomPartenaire, villePartenaire from partenaire p
Join Livraison_Entrante le on le.idPartenaire = p.idPartenaire
Where le.idLivraisonE not in (select pr.idLivraisonE from Provenir pr);

#Clients sans livraison en janvier 2026  Différence algébrique
Select c.idClient, c.villeClient, c.rueClient from Client c
Where c.idClient NOT IN (select  lv.idClient from Livrer lv
Join Livraison_Sortante ls ON lv.idLivraisonS = ls.idLivraisonS
Where ls.dateLivraison between '2026-01-01' AND '2026-01-31');

#Vue détail des tournées  Création de vue
create view detailTournee as
select t.idTournee, dateTournee, distanceEstimee_km_, prenom as prenomLivreur, nom as nomLivreur, categorie as vehiculeUtilise, sum(poids) as poidsTotal_kg, count(idLivraisonS) as nbLivraisonsSortantes from tournee t
join livreur l on l.idLivreur = t.idLivreur
join Livraison_Sortante ls on ls.idTournee = t.idTournee
join vehicule v on v.idTournee = t.idtournee
join type_vehicule tv on tv.idVehicule = v.idVehicule
group by t.idTournee, dateTournee, distanceEstimee_km_, prenom, nom, categorie ;

#Calculer le CO2 total émis par chaque livreur pour ses tournées de mars 2026.
SELECT l.nom, l.prenom, SUM(t.distanceEstimee_km_ * c.qteCO2_g_km_) as totalCO2_emis
FROM livreur l
JOIN tournee t ON l.idLivreur = t.idLivreur
JOIN vehicule v ON v.idTournee = t.idTournee
JOIN type_vehicule tv ON tv.idVehicule = v.idVehicule
JOIN co2 c ON c.idCO2 = tv.idCO2
WHERE t.dateTournee LIKE '2026-03%'
GROUP BY l.idLivreur
ORDER BY totalCO2_emis ASC;

#Tournées au-dessus de la moyenne         Réutilisation de la vue
SELECT prenomLivreur, nomLivreur, dateTournee, nbLivraisonsSortantes, poidsTotal_kg
FROM detailTournee
WHERE poidsTotal_kg > (SELECT AVG(poidsTotal_kg) FROM detailTournee)
ORDER BY poidsTotal_kg DESC ;

#Nombre de colis moyen par tournee
Select t.idTournee, avg(nbColis) as nbColisMoyen from tournee t
join provenir p on p.idTournee = t.idTournee
join Livraison_Entrante le on le.idLivraisonE = p.idLivraisonE
group by t.idTournee ;

#Suppression des livraisons entrantes > 2025 et partenaire inconnu
DELETE FROM Livraison_Entrante
WHERE dateReception < '2025-01-01'
AND idPartenaire NOT IN (
SELECT idPartenaire FROM Partenaire) ;
