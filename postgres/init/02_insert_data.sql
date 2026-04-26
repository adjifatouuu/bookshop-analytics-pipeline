-- Insertion des données fictives

-- Categories
INSERT INTO category (intitule) VALUES
('Informatique'),
('Science'),
('Littérature'),
('Histoire'),
('Mathématiques');

-- Books
INSERT INTO books (category_id, code, intitule, isbn_10, isbn_13) VALUES
(1, 'BK001', 'Python pour les nuls', '2744021823', '9782744021823'),
(1, 'BK002', 'Clean Code', '0132350882', '9780132350882'),
(1, 'BK003', 'Docker en pratique', '1617294802', '9781617294808'),
(2, 'BK004', 'Une brève histoire du temps', '0553380168', '9780553380163'),
(2, 'BK005', 'Le gène égoïste', '0198788606', '9780198788607'),
(3, 'BK006', 'Le Petit Prince', '2070612759', '9782070612758'),
(3, 'BK007', 'Les Misérables', '2070409228', '9782070409228'),
(4, 'BK008', 'Sapiens', '0062316117', '9780062316110'),
(5, 'BK009', 'Introduction aux probabilités', '2100583546', '9782100583546'),
(5, 'BK010', 'Algèbre linéaire', '2100700057', '9782100700059');

-- Customers
INSERT INTO customers (code, first_name, last_name) VALUES
('CU001', 'Amadou', 'Diallo'),
('CU002', 'Fatou', 'Sow'),
('CU003', 'Moussa', 'Ndiaye'),
('CU004', 'Aissatou', 'Ba'),
('CU005', 'Ibrahim', 'Diop'),
('CU006', 'Mariama', 'Fall'),
('CU007', 'Ousmane', 'Sarr'),
('CU008', 'Rokhaya', 'Kane');

-- Factures
INSERT INTO factures (code, date_edit, customers_id, qte_totale, total_amount, total_paid) VALUES
('FA001', '20240115', 1, 3, 75000, 75000),
('FA002', '20240210', 2, 2, 45000, 45000),
('FA003', '20240312', 3, 4, 92000, 90000),
('FA004', '20240405', 4, 1, 18000, 18000),
('FA005', '20240520', 5, 5, 110000, 100000),
('FA006', '20240615', 6, 2, 36000, 36000),
('FA007', '20240720', 7, 3, 54000, 54000),
('FA008', '20240810', 8, 2, 42000, 42000),
('FA009', '20240905', 1, 1, 22000, 22000),
('FA010', '20241010', 2, 4, 88000, 88000);

-- Ventes
INSERT INTO ventes (code, date_edit, factures_id, books_id, pu, qte) VALUES
('VT001', '20240115', 1, 1, 15000, 1),
('VT002', '20240115', 1, 2, 20000, 1),
('VT003', '20240115', 1, 3, 40000, 1),
('VT004', '20240210', 2, 4, 22000, 1),
('VT005', '20240210', 2, 5, 23000, 1),
('VT006', '20240312', 3, 6, 18000, 2),
('VT007', '20240312', 3, 7, 28000, 1),
('VT008', '20240312', 3, 8, 28000, 1),
('VT009', '20240405', 4, 9, 18000, 1),
('VT010', '20240520', 5, 10, 20000, 2),
('VT011', '20240520', 5, 1, 15000, 1),
('VT012', '20240520', 5, 2, 20000, 1),
('VT013', '20240615', 6, 3, 18000, 2),
('VT014', '20240720', 7, 4, 22000, 1),
('VT015', '20240720', 7, 5, 23000, 1),
('VT016', '20240810', 8, 6, 18000, 1),
('VT017', '20240810', 8, 7, 24000, 1),
('VT018', '20240905', 9, 8, 22000, 1),
('VT019', '20241010', 10, 9, 18000, 2),
('VT020', '20241010', 10, 10, 20000, 2);