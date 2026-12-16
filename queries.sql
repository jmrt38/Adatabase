/*1.Combien d'objets avons-nous reçus le mois dernier, et quel poids total ?*/
SELECT COUNT(objet.id),SUM(objet.poids) FROM objet
INNER JOIN depot ON objet.depot_id = depot.id
WHERE date_depot >= '2026-11-01'
AND date_depot < '2026-12-01';

/*2.Quels objets sont actuellement en rayon, et depuis combien de temps ?*/
SELECT(objet.id),situation, date_mise_en_rayon, AGE(CURRENT_DATE, date_mise_en_rayon)
FROM objet
WHERE situation = 'en rayon';


/*3.Quelle catégorie se vend le mieux ? Laquelle rapporte le plus ?*/
SELECT categorie.libelle, COUNT(objet.id)
FROM categorie
INNER JOIN objet ON objet.categorie_id = categorie.id
WHERE objet.vente_id IS NOT NULL
GROUP BY categorie.libelle
ORDER BY COUNT(objet.id) DESC;


SELECT categorie.libelle, SUM(objet.prix)
FROM categorie
INNER JOIN objet ON objet.categorie_id = categorie.id
WHERE objet.vente_id IS NOT NULL
GROUP BY categorie.libelle
ORDER BY SUM(objet.prix) DESC;

/*4.Combien d'heures de bénévolat ont été consacrées à la réparation cette année ?*/

/*5.Quel est le taux de réussite des réparations, par bénévole et globalement ?*/

/*6.Quelles personnes nous ont fait plus de trois dépôts ?*/

/*7.Quel poids total avons-nous détourné de la déchetterie (tout ce qui n'est pas recyclé) ?*/

/*8.Quel est le taux de présence réelle sur nos ateliers ?*/

/*9.Quels bénévoles ont la compétence « électricité » ?*/
SELECT(benevole.nom),(benevole.prenom)
FROM benevole
INNER JOIN benevole_competence ON benevole_competence.benevole_id = benevole.id
INNER JOIN competence ON benevole_competence.competence_id = competence.id
WHERE competence.nom = 'Électricité';

/*10.Quels objets sont en rayon depuis plus de six mois et devraient être sortis ?*/
SELECT(objet.id),date_mise_en_rayon, situation
FROM objet
WHERE situation = 'en rayon'
AND date_mise_en_rayon <'2026-06-16';