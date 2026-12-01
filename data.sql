-- ========== PRODUITS ==========
INSERT INTO products (id, name, price_cents, stock) VALUES
-- Repas
(1,  'Salade',                       400, 18),
(2,  'Pizza',                        350, 26),
(3,  'Pastabox',                     300, 22),
(4,  'Wraps',                        300, 20),
(5,  'Sandwichs',                    250, 35),
(6,  'Nouilles',                     170, 45),
-- Boissons chaudes
(7,  'Café vanille ou noisette',      70, 90),
(8,  'Café',                          50, 140),
(9,  'Thé',                           30, 95),
-- Sodas
(10, 'Red-bull',                     150, 40),
(11, 'Coca-cola (Zéro, Cherry)',      80, 64),
(12, 'Fanta (Citron, FD)',            80, 44),
(13, 'Fuze-tea',                      80, 40),
(14, 'Oasis (Tropical, PCF)',         80, 46),
(15, 'Orangina',                      80, 42),
-- Eaux / Jus
(16, 'Eau gazeuse',                   60, 44),
(17, 'Eau (bouteille)',               50, 88),
(18, 'Caprisun',                      50, 55),
(19, 'Jus de fruit',                  40, 52),
-- Confiseries
(20, 'Kinder bueno',                  80, 36),
(21, 'Kinder bueno white',            80, 0),
(22, 'Kitkat',                        80, 38),
(23, 'Lion',                          80, 2),
(24, 'Oreo',                          80, 37),
(25, 'Twix',                          80, 35),
(26, 'Snickers',                      80, 39),
(27, 'Sucette',                       20, 95),
-- Snacks
(28, 'Barre protéiné',               100, 28),
(29, 'Gaufre chocolat',               60, 34),
(30, 'Gaufre nature',                 50, 38),
(31, 'Pom''Pote',                     50, 54),
(32, 'Chips',                         50, 50),
-- Viennoiseries / pâtisseries
(33, 'Croissant',                     90, 30),
(34, 'Pain au chocolat',             100, 30),
(35, 'Cookie',                       120, 25),
(36, 'Muffin myrtille',              150, 3),
-- Plats chauds
(37, 'Quiche lorraine',              320, 15),
(38, 'Soupe du jour',                250, 0),
-- Boissons
(39, 'Chocolat chaud',                80, 80),
(40, 'Smoothie fraise-banane',       220, 12);

-- ========== MENUS ==========
INSERT INTO menus (id, name, price_cents, start_date, end_date) VALUES
    (1, 'Formule Pizza + soda', 400, '2026-11-01', '2026-12-31'),
    (2, 'Formule Sandwich + Orangina + Chips', 350, '2026-11-16', '2026-11-22'),
    (3, 'Formule Midi : Salade + Eau + Pom''Pote', 450, '2026-11-25', '2026-12-23'),
    (4, 'Petit-déj révisions : Café + Croissant', 120, '2026-11-23', '2026-12-16'),
    (5, 'Menu de la semaine : Wrap + Fuze-tea + Kitkat', 400, '2026-11-30', '2026-12-04'),
    (6, 'Spécial partiels : Pastabox + Red-bull + Twix', 450, '2026-12-07', '2026-12-11'),
    (7, 'Menu du jour : Quiche lorraine + Jus + Cookie', 420, '2026-12-02', '2026-12-02'),
    (8, 'Formule Nouilles + Thé', 180, '2026-11-12', '2026-11-22');

INSERT INTO menu_items (menu_id, product_id, quantity) VALUES
    (1, 2, 1),
    (1, 11, 1),
    (2, 5, 1),
    (2, 15, 1),
    (2, 32, 1),
    (3, 1, 1),
    (3, 17, 1),
    (3, 31, 1),
    (4, 8, 1),
    (4, 33, 1),
    (5, 4, 1),
    (5, 13, 1),
    (5, 22, 1),
    (6, 3, 1),
    (6, 10, 1),
    (6, 25, 1),
    (7, 37, 1),
    (7, 19, 1),
    (7, 35, 1),
    (8, 6, 1),
    (8, 9, 1);

-- ========== UTILISATEURS ==========
-- Mots de passe : identifiant + 1234 (ex. alice / alice1234) ; chloe est bloquée.
INSERT INTO users (id, name, admin, locked) VALUES
    (1, 'Admin KFET', 1, 0),
    (2, 'Alice Martin', 0, 0),
    (3, 'Bob Durand', 0, 0),
    (4, 'Chloé Dupont', 0, 1);
INSERT INTO users (id, name, admin, locked, created_at) VALUES
    (5, 'Dylan Moreau', 0, 0, '2026-10-18 10:00:00'),
    (6, 'Emma Leroy', 0, 0, '2026-10-23 10:00:00'),
    (7, 'Hugo Bernard', 0, 0, '2026-10-25 10:00:00'),
    (8, 'Inès Petit', 0, 0, '2026-11-02 10:00:00'),
    (9, 'Lucas Garcia', 0, 0, '2026-11-11 10:00:00');

INSERT INTO user_auth (id, username, password_hash) VALUES
    (1, 'admin', '$argon2id$v=19$m=65536,t=3,p=4$OXUyYkJQOHRIbHRRMUZCbA$+DvSFODoaR/yxJeKz47oaQ'),
    (2, 'alice', '$argon2id$v=19$m=65536,t=3,p=4$d1RJdHpZYXhWY1BJd1drYg$sUOhn3LQ0TFwUDW5k/rzIQ'),
    (3, 'bob', '$argon2id$v=19$m=65536,t=3,p=4$OXUyYkJQOHRIbHRRMUZCbA$/hAkOhHncV9XBhMHuM+UFw'),
    (4, 'chloe', '$argon2id$v=19$m=65536,t=3,p=4$OHZDS1d6alpKTEsza243VA$c++i3rZuZ0RQr0zwm4D4Jg'),
    (5, 'dylan', '$argon2id$v=19$m=65536,t=3,p=4$0dagpdcNd6SKm9MRFyChMQ$QJ6H/uMU7o3xcnVCCr+DQX96MbbALivd5eos5WxCEg8'),
    (6, 'emma', '$argon2id$v=19$m=65536,t=3,p=4$9+6gO0PTCKQGXjh6sE1bkA$YBOXie/cwB82ww+CrlOvZ6+/jBpGI7w9haYVstuVu7g'),
    (7, 'hugo', '$argon2id$v=19$m=65536,t=3,p=4$cntzC02ZIoiQ5j0xf+zAww$GPllM318BT76UjHZbNcY3OePvgLmOd0w0AlkTyGSrQ0'),
    (8, 'ines', '$argon2id$v=19$m=65536,t=3,p=4$H9BSsudTx5l0plUHXzkiag$4+JWbmz4HgDOKtDq85Fd0znN/uNbLvK+IILXFhvDv5o'),
    (9, 'lucas', '$argon2id$v=19$m=65536,t=3,p=4$UOqev8i4bpOWM0hDK/gkeA$P+P7j3/1u//tJEovGT7kLVhQvEkt8tyReGUcYhFmiwk');

-- ========== COMMANDES ==========
-- reservation_date = minuit (heure de Paris) du jour de retrait, en UTC, au format du back.
INSERT INTO orders (id, user_id, total_price_cents, status, reservation_date, created_at) VALUES
    (1, 2, 430, 'completed', '2026-11-16 23:00:00.000000', '2026-11-15 09:01:00.000000'), -- 2026-11-17
    (2, 3, 400, 'cancelled', '2026-11-17 23:00:00.000000', '2026-11-16 09:02:00.000000'), -- 2026-11-18
    (3, 2, 180, 'completed', '2026-11-18 23:00:00.000000', '2026-11-17 09:03:00.000000'), -- 2026-11-19
    (4, 5, 180, 'completed', '2026-11-18 23:00:00.000000', '2026-11-17 09:04:00.000000'), -- 2026-11-19
    (5, 3, 400, 'cancelled', '2026-11-23 23:00:00.000000', '2026-11-22 09:05:00.000000'), -- 2026-11-24
    (6, 2, 180, 'completed', '2026-11-24 23:00:00.000000', '2026-11-23 09:06:00.000000'), -- 2026-11-25
    (7, 6, 400, 'completed', '2026-11-24 23:00:00.000000', '2026-11-23 09:07:00.000000'), -- 2026-11-25
    (8, 9, 400, 'pending', '2026-11-25 23:00:00.000000', '2026-11-24 09:08:00.000000'), -- 2026-11-26
    (9, 3, 300, 'completed', '2026-11-26 23:00:00.000000', '2026-11-25 09:09:00.000000'), -- 2026-11-27
    (10, 7, 450, 'cancelled', '2026-11-26 23:00:00.000000', '2026-11-25 09:10:00.000000'), -- 2026-11-27
    (11, 5, 400, 'completed', '2026-11-29 23:00:00.000000', '2026-11-28 09:11:00.000000'), -- 2026-11-30
    (12, 7, 400, 'cancelled', '2026-11-29 23:00:00.000000', '2026-11-28 09:12:00.000000'), -- 2026-11-30
    (13, 8, 340, 'completed', '2026-11-29 23:00:00.000000', '2026-11-28 09:13:00.000000'), -- 2026-11-30
    (14, 2, 400, 'completed', '2026-11-30 23:00:00.000000', '2026-11-29 09:14:00.000000'), -- 2026-12-01
    (15, 3, 450, 'cancelled', '2026-11-30 23:00:00.000000', '2026-11-29 09:15:00.000000'), -- 2026-12-01
    (16, 6, 380, 'completed', '2026-11-30 23:00:00.000000', '2026-11-29 09:16:00.000000'), -- 2026-12-01
    (17, 9, 120, 'completed', '2026-11-30 23:00:00.000000', '2026-11-29 09:17:00.000000'), -- 2026-12-01
    (18, 2, 400, 'pending', '2026-12-01 23:00:00.000000', '2026-11-30 09:18:00.000000'), -- 2026-12-02
    (19, 3, 800, 'pending', '2026-12-01 23:00:00.000000', '2026-11-30 09:19:00.000000'), -- 2026-12-02
    (20, 5, 500, 'pending', '2026-12-01 23:00:00.000000', '2026-11-30 09:20:00.000000'), -- 2026-12-02
    (21, 6, 450, 'completed', '2026-12-01 23:00:00.000000', '2026-11-30 09:21:00.000000'), -- 2026-12-02
    (22, 7, 370, 'completed', '2026-12-01 23:00:00.000000', '2026-11-30 09:22:00.000000'), -- 2026-12-02
    (23, 8, 230, 'pending', '2026-12-01 23:00:00.000000', '2026-11-30 09:23:00.000000'), -- 2026-12-02
    (24, 9, 120, 'pending', '2026-12-01 23:00:00.000000', '2026-11-30 09:24:00.000000'), -- 2026-12-02
    (25, 2, 570, 'pending', '2026-12-02 23:00:00.000000', '2026-12-01 09:25:00.000000'), -- 2026-12-03
    (26, 6, 400, 'pending', '2026-12-02 23:00:00.000000', '2026-12-01 09:26:00.000000'), -- 2026-12-03
    (27, 7, 430, 'pending', '2026-12-02 23:00:00.000000', '2026-12-01 09:27:00.000000'), -- 2026-12-03
    (28, 8, 180, 'pending', '2026-12-02 23:00:00.000000', '2026-12-01 09:28:00.000000'), -- 2026-12-03
    (29, 5, 450, 'pending', '2026-12-06 23:00:00.000000', '2026-12-01 09:29:00.000000'), -- 2026-12-07
    (30, 8, 240, 'pending', '2026-12-06 23:00:00.000000', '2026-12-01 09:30:00.000000'), -- 2026-12-07
    (31, 9, 450, 'pending', '2026-12-06 23:00:00.000000', '2026-12-01 09:31:00.000000'), -- 2026-12-07
    (32, 3, 450, 'pending', '2026-12-07 23:00:00.000000', '2026-12-01 09:32:00.000000'), -- 2026-12-08
    (33, 6, 670, 'pending', '2026-12-07 23:00:00.000000', '2026-12-01 09:33:00.000000'), -- 2026-12-08
    (34, 2, 450, 'pending', '2026-12-09 23:00:00.000000', '2026-12-01 09:34:00.000000'); -- 2026-12-10

INSERT INTO order_items (order_id, product_id, quantity, unit_price_cents) VALUES
    (1, 2, 1, 350),
    (1, 11, 1, 80),
    (2, 1, 1, 400),
    (6, 29, 1, 60),
    (9, 5, 1, 250),
    (9, 32, 1, 50),
    (13, 3, 1, 300),
    (13, 19, 1, 40),
    (16, 4, 1, 300),
    (16, 13, 1, 80),
    (20, 39, 1, 80),
    (22, 37, 1, 320),
    (22, 17, 1, 50),
    (23, 33, 2, 90),
    (23, 8, 1, 50),
    (25, 35, 1, 120),
    (27, 2, 1, 350),
    (27, 11, 1, 80),
    (28, 34, 1, 100),
    (28, 39, 1, 80),
    (33, 40, 1, 220);

INSERT INTO order_menu (order_id, menu_id, quantity, unit_price_cents) VALUES
    (3, 8, 1, 180),
    (4, 8, 1, 180),
    (5, 1, 1, 400),
    (6, 4, 1, 120),
    (7, 1, 1, 400),
    (8, 1, 1, 400),
    (10, 3, 1, 450),
    (11, 5, 1, 400),
    (12, 1, 1, 400),
    (14, 1, 1, 400),
    (15, 3, 1, 450),
    (17, 4, 1, 120),
    (18, 5, 1, 400),
    (19, 1, 2, 400),
    (20, 7, 1, 420),
    (21, 3, 1, 450),
    (24, 4, 1, 120),
    (25, 3, 1, 450),
    (26, 5, 1, 400),
    (29, 6, 1, 450),
    (30, 4, 2, 120),
    (31, 3, 1, 450),
    (32, 3, 1, 450),
    (33, 6, 1, 450),
    (34, 6, 1, 450);

-- ========== FERMETURES ==========
INSERT INTO closings (closing_date, reason) VALUES
    ('2026-11-20', 'Formation du personnel'),
    ('2026-12-04', 'Journée portes ouvertes de Polytech'),
    ('2026-12-25', 'Noël'),
    ('2027-01-01', 'Jour de l''an');
