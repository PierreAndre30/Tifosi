INSERT INTO ingredient (id_ingredient, nom) VALUES
(1, 'Ail'),(2, 'Ananas'),(3, 'Artichaut'),(4, 'Bacon'),(5, 'Base Tomate'),
(6, 'Base crème'),(7, 'Champignon'),(8, 'Chevre'),(9, 'Cresson'),(10, 'Emmental'),
(11, 'Gorgonzola'),(12, 'Jambon cuit'),(13, 'Jambon fumé'),(14, 'Oeuf'),(15, 'Oignon'),
(16, 'Olive noire'),(17, 'Olive verte'),(18, 'Parmesan'),(19, 'Piment'),(20, 'Poivre'),
(21, 'Pomme de terre'),(22, 'Raclette'),(23, 'Salami'),(24, 'Tomate cerise'),(25, 'Mozarella');

INSERT INTO marque (id_marque, nom) VALUES
(1, 'San Pellegrino'),(2, 'Coca Cola'),(3, 'Orangina'),(4, 'PepsiCo'),
(5, 'Lipton'),(6, 'Evian'),(7, 'Monster'),(8, 'Cristalline');

INSERT INTO boisson (id_boisson, nom, id_marque) VALUES
(1, 'Coca-cola zéro', 2),(2, 'Coca-cola original', 2),(3, 'Fanta citron', 2),
(4, 'Fanta orange', 2),(5, 'Capri-sun', 2),(6, 'Pepsi', 4),(7, 'Pepsi Max Zéro', 4),
(8, 'Lipton zéro citron', 5),(9, 'Lipton Peach', 5),(10, 'Monster energy ultra gold', 7),
(11, 'Monster energy ultra blue', 7),(12, 'Eau de source', 8);

INSERT INTO focaccia (id_focaccia, nom, prix) VALUES
(1,'Focaccia Classica',7.50),(2,'Focaccia Regina',8.50),(3,'Focaccia Quattro Formaggi',9.00),
(4,'Focaccia Mediterranea',8.00),(5,'Focaccia Raclette',9.50),(6,'Focaccia Diavola',8.50),
(7,'Focaccia Ortolana',8.00),(8,'Focaccia Parma',9.50),(9,'Focaccia Speciale',10.00);
