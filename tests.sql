-- 1
SELECT nom FROM focaccia ORDER BY nom ASC;

-- 2
SELECT COUNT(*) AS total_ingredients FROM ingredient;

-- 3
SELECT AVG(prix) AS prix_moyen FROM focaccia;

-- 4
SELECT b.nom AS boisson, m.nom AS marque
FROM boisson b JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom;

-- 5
SELECT i.nom FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE f.nom = 'Focaccia Raclette';

-- 6
SELECT f.nom, COUNT(*) AS nb_ing
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia;

-- 7
SELECT f.nom FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia ORDER BY COUNT(*) DESC LIMIT 1;

-- 8
SELECT f.nom FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';

-- 9
SELECT i.nom FROM ingredient i
LEFT JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_ingredient IS NULL;

-- 10
SELECT f.nom FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT id_focaccia FROM focaccia_ingredient fi
    JOIN ingredient i ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom = 'Champignon'
);
