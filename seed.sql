-- =====================================================================
-- Jeu de données de test : La Remise (ressourcerie associative)
-- À lancer APRÈS migration_up.sql
-- Période couverte : septembre -> décembre 2026
-- Unités : prix en euros, poids en grammes
-- =====================================================================

begin;

-- ---------------------------------------------------------------------
-- COMPETENCE
-- ---------------------------------------------------------------------
insert into competence (id, nom) values
  (1, 'Électricité'),
  (2, 'Couture'),
  (3, 'Menuiserie'),
  (4, 'Électroménager'),
  (5, 'Peinture et rénovation'),
  (6, 'Soudure'),
  (7, 'Accueil et caisse');

-- ---------------------------------------------------------------------
-- BENEVOLE (12)
-- ---------------------------------------------------------------------
insert into benevole (id, nom, prenom, telephone, date_entree) values
  (1,  'Bernard',  'Michel',  '0612000101', '2019-03-12'),
  (2,  'Lefèvre',  'Sophie',  '0612000102', '2018-09-20'),
  (3,  'Garcia',   'Antoine', '0612000103', '2020-01-15'),
  (4,  'Roux',     'Camille', '0612000104', '2022-05-07'),
  (5,  'Fontaine', 'Hugo',    '0612000105', '2021-10-02'),
  (6,  'Moreau',   'Léa',     '0612000106', '2023-02-18'),
  (7,  'Girard',   'Pascal',  '0612000107', '2019-11-30'),
  (8,  'Lambert',  'Inès',    '0612000108', '2024-04-09'),
  (9,  'Dupuis',   'Marc',    '0612000109', '2020-06-25'),
  (10, 'Nguyen',   'Thao',    '0612000110', '2022-09-14'),
  (11, 'Perrin',   'Josette', '0612000111', '2018-02-03'),
  (12, 'Colin',    'Yann',    '0612000112', '2025-01-22');

-- ---------------------------------------------------------------------
-- BENEVOLE_COMPETENCE
-- ---------------------------------------------------------------------
insert into benevole_competence (competence_id, benevole_id) values
  (1, 1), (4, 1),
  (2, 2),
  (3, 3), (5, 3),
  (7, 4),
  (1, 5), (6, 5),
  (2, 6), (7, 6),
  (3, 7), (5, 7),
  (7, 8),
  (4, 9), (1, 9),
  (4, 10),
  (2, 11),
  (3, 12), (6, 12);

-- ---------------------------------------------------------------------
-- PERSONNE (10)
-- ---------------------------------------------------------------------
insert into personne (id, nom, prenom, telephone, adherent) values
  (1,  'Dubois',   'Nathalie', '0655000201', true),
  (2,  'Lemaire',  'Olivier',  '0655000202', false),
  (3,  'Fabre',    'Sandrine', '0655000203', true),
  (4,  'Chevalier','Julien',   '0655000204', false),
  (5,  'Mercier',  'Amandine', '0655000205', true),
  (6,  'Blanc',    'Thierry',  '0655000206', false),
  (7,  'Renaud',   'Élodie',   '0655000207', true),
  (8,  'Barbier',  'Karim',    '0655000208', false),
  (9,  'Morin',    'Valérie',  '0655000209', true),
  (10, 'Gauthier', 'Paul',     '0655000210', false);

-- ---------------------------------------------------------------------
-- CATEGORIE (8)
-- ---------------------------------------------------------------------
insert into categorie (id, libelle) values
  (1, 'mobilier'),
  (2, 'électroménager'),
  (3, 'livres'),
  (4, 'vaisselle'),
  (5, 'textile'),
  (6, 'jouets'),
  (7, 'bricolage'),
  (8, 'décoration');

-- ---------------------------------------------------------------------
-- VENTE (10)
-- ---------------------------------------------------------------------
insert into vente (id, date_vente, mode_paiement) values
  (1,  '2026-09-26', 'cb'),
  (2,  '2026-10-03', 'cash'),
  (3,  '2026-10-10', 'cash'),
  (4,  '2026-10-17', 'cb'),
  (5,  '2026-10-24', 'cheque'),
  (6,  '2026-11-07', 'cash'),
  (7,  '2026-11-14', 'cb'),
  (8,  '2026-11-21', 'cash'),
  (9,  '2026-12-05', 'cb'),
  (10, '2026-12-12', 'cash');

-- ---------------------------------------------------------------------
-- ATELIER (4)  -- nombre_participants = nombre d'inscriptions
-- ---------------------------------------------------------------------
insert into atelier (id, nom_atelier, date_atelier, duree_atelier_minutes, nombre_places, nombre_participants, benevole_id) values
  (1, 'Réparer son grille-pain',          '2026-10-17', 120,  8, 5, 1),
  (2, 'Retaper un meuble',                '2026-11-14', 180,  6, 4, 3),
  (3, 'Initiation à la couture',          '2026-11-28', 120,  6, 6, 2),
  (4, 'Réparer son petit électroménager', '2026-12-19', 120,  8, 5, 9);

-- ---------------------------------------------------------------------
-- DEPOT (14)
-- ---------------------------------------------------------------------
insert into depot (id, numero_depot, type_depot, date_depot, personne_id) values
  (1,  1001, 'boutique', '2026-09-05', 1),
  (2,  1002, 'domicile', '2026-09-08', 2),
  (3,  1003, 'boutique', '2026-09-12', 3),
  (4,  1004, 'boutique', '2026-09-19', 4),
  (5,  1005, 'domicile', '2026-09-26', 5),
  (6,  1006, 'boutique', '2026-10-03', 6),
  (7,  1007, 'domicile', '2026-10-10', 7),
  (8,  1008, 'boutique', '2026-10-17', 1),
  (9,  1009, 'domicile', '2026-10-24', 8),
  (10, 1010, 'boutique', '2026-11-04', 9),
  (11, 1011, 'domicile', '2026-11-14', 10),
  (12, 1012, 'boutique', '2026-11-21', 2),
  (13, 1013, 'boutique', '2026-12-02', 5),
  (14, 1014, 'domicile', '2026-12-09', 3);

-- ---------------------------------------------------------------------
-- INSCRIPTION_ATELIER (20)
-- ---------------------------------------------------------------------
insert into inscription_atelier (date_inscription, presence, atelier_id, personne_id) values
  -- Atelier 1 (17/10)
  ('2026-10-02', true,  1, 1),
  ('2026-10-02', true,  1, 2),
  ('2026-10-05', true,  1, 3),
  ('2026-10-09', false, 1, 5),
  ('2026-10-12', true,  1, 7),
  -- Atelier 2 (14/11)
  ('2026-10-30', true,  2, 2),
  ('2026-11-02', true,  2, 4),
  ('2026-11-03', false, 2, 6),
  ('2026-11-08', true,  2, 8),
  -- Atelier 3 (28/11) : complet
  ('2026-11-10', true,  3, 1),
  ('2026-11-12', true,  3, 3),
  ('2026-11-13', true,  3, 5),
  ('2026-11-15', true,  3, 7),
  ('2026-11-20', false, 3, 9),
  ('2026-11-22', true,  3, 10),
  -- Atelier 4 (19/12) : à venir, personne n'est encore passé
  ('2026-12-01', false, 4, 3),
  ('2026-12-03', false, 4, 4),
  ('2026-12-06', false, 4, 8),
  ('2026-12-08', false, 4, 9),
  ('2026-12-10', false, 4, 10);

-- ---------------------------------------------------------------------
-- OBJET (40)
--   etat = état à l'arrivée (ne change pas après réparation)
--   date_mise_en_rayon : pour les objets pas encore / jamais en rayon
--   (arrivé, en réparation, recyclé) on met la date de dépôt par défaut,
--   car la colonne est NOT NULL.
-- ---------------------------------------------------------------------
insert into objet (id, numero_objet, situation, date_mise_en_rayon, prix, description_objet, etat, poids, categorie_id, vente_id, depot_id) values
  -- Dépôt 1
  (1,  2001, 'vendu',         '2026-09-12',  3, 'Lot de 12 romans de poche',                 'bon état',    3500, 3, 1,    1),
  (2,  2002, 'vendu',         '2026-09-12',  8, 'Service à café 6 tasses en porcelaine',     'bon état',    2400, 4, 2,    1),
  (3,  2003, 'en rayon',      '2026-09-12',  4, 'Jeu de société Dixit complet',              'bon état',     900, 6, null, 1),
  -- Dépôt 2
  (4,  2004, 'vendu',         '2026-09-22', 25, 'Grille-pain 2 fentes Moulinex',             'à reparer',   1800, 2, 3,    2),
  (5,  2005, 'en rayon',      '2026-09-22', 45, 'Commode en pin 3 tiroirs',                  'à reparer',  22000, 1, null, 2),
  (6,  2006, 'recyclé',       '2026-09-08',  0, 'Aspirateur traîneau, moteur grillé',        'hors service', 6500, 2, null, 2),
  -- Dépôt 3
  (7,  2007, 'vendu',         '2026-09-19',  6, 'Lot de 4 assiettes plates motif fleuri',    'bon état',    1600, 4, 4,    3),
  (8,  2008, 'vendu',         '2026-09-19',  5, 'Pull en laine taille M',                    'bon état',     400, 5, 4,    3),
  (9,  2009, 'en rayon',      '2026-09-19', 12, 'Veste en jean taille L, boutons recousus',  'à reparer',    700, 5, null, 3),
  -- Dépôt 4
  (10, 2010, 'en rayon',      '2026-09-26',  7, 'Perceuse filaire 500 W',                    'à reparer',   1900, 7, null, 4),
  (11, 2011, 'en rayon',      '2026-09-26', 15, 'Boîte à outils avec clés et tournevis',     'bon état',    4200, 7, null, 4),
  (12, 2012, 'vendu',         '2026-09-26',  2, 'Lot de 8 BD Astérix',                       'bon état',    2800, 3, 5,    4),
  -- Dépôt 5
  (13, 2013, 'vendu',         '2026-10-05', 60, 'Table de salle à manger en chêne',          'à reparer',  28000, 1, 6,    5),
  (14, 2014, 'en rayon',      '2026-10-05', 18, 'Paire de chaises paillées années 60',       'à reparer',   6000, 1, null, 5),
  (15, 2015, 'en rayon',      '2026-10-05',  9, 'Lampe de chevet en céramique',              'bon état',    1300, 8, null, 5),
  -- Dépôt 6
  (16, 2016, 'vendu',         '2026-10-10',  4, 'Peluche ours taille moyenne, lavée',        'bon état',     300, 6, 7,    6),
  (17, 2017, 'en rayon',      '2026-10-10', 20, 'Machine à coudre Singer, courroie changée', 'à reparer',   7500, 2, null, 6),
  (18, 2018, 'recyclé',       '2026-10-03',  0, 'Cafetière à dosettes qui fuit',             'hors service', 1500, 2, null, 6),
  -- Dépôt 7
  (19, 2019, 'vendu',         '2026-10-19', 35, 'Fauteuil club en tissu, pied recollé',      'à reparer',  14000, 1, 8,    7),
  (20, 2020, 'en rayon',      '2026-10-19', 14, 'Mixeur plongeant',                          'à reparer',   1100, 2, null, 7),
  (21, 2021, 'en réparation', '2026-10-10', 30, 'Four micro-ondes qui ne chauffe plus',      'à reparer',  11000, 2, null, 7),
  (22, 2022, 'en rayon',      '2026-10-19',  5, 'Rideaux en lin beige (2 panneaux)',         'bon état',    1200, 5, null, 7),
  -- Dépôt 8
  (23, 2023, 'vendu',         '2026-10-24',  3, 'Lot de 6 verres à pied',                    'bon état',    1500, 4, 8,    8),
  (24, 2024, 'en rayon',      '2026-10-24',  6, 'Cadres photo en bois 30x40 (x3)',           'bon état',     900, 8, null, 8),
  (25, 2025, 'arrivé',        '2026-10-17', 10, 'Scie sauteuse',                             'à reparer',   2300, 7, null, 8),
  -- Dépôt 9
  (26, 2026, 'vendu',         '2026-11-02', 40, 'Étagère bibliothèque en bois',              'bon état',   18000, 1, 9,    9),
  (27, 2027, 'en rayon',      '2026-11-02', 22, 'Bouilloire électrique, thermostat changé',  'à reparer',   1000, 2, null, 9),
  (28, 2028, 'en réparation', '2026-10-24', 25, 'Aspirateur balai sans fil, batterie HS',    'à reparer',   2800, 2, null, 9),
  (29, 2029, 'recyclé',       '2026-10-24',  0, 'Fer à repasser fissuré',                    'hors service', 1400, 2, null, 9),
  -- Dépôt 10
  (30, 2030, 'vendu',         '2026-11-11',  2, 'Lot de 10 livres de cuisine',               'bon état',    4500, 3, 10,   10),
  (31, 2031, 'en rayon',      '2026-11-11',  8, 'Puzzle 1000 pièces sous cellophane',        'bon état',     700, 6, null, 10),
  (32, 2032, 'arrivé',        '2026-11-04', 12, 'Manteau d''hiver femme T40',                'bon état',    1100, 5, null, 10),
  (33, 2033, 'en réparation', '2026-11-04', 18, 'Perceuse-visseuse sans fil',                'à reparer',   1700, 7, null, 10),
  -- Dépôt 11
  (34, 2034, 'recyclé',       '2026-11-14',  0, 'Télévision à tube cathodique',              'hors service', 14000, 2, null, 11),
  (35, 2035, 'arrivé',        '2026-11-14', 50, 'Buffet bas années 70',                      'à reparer',  30000, 1, null, 11),
  (36, 2036, 'en rayon',      '2026-11-25', 12, 'Circuit de train en bois, rails recollés',  'à reparer',   2200, 6, null, 11),
  -- Dépôt 12
  (37, 2037, 'en réparation', '2026-11-21', 15, 'Grille-pain rétro, résistance cassée',      'à reparer',   1900, 2, null, 12),
  (38, 2038, 'arrivé',        '2026-11-21',  5, 'Lot de 5 romans policiers',                 'bon état',    1700, 3, null, 12),
  -- Dépôt 13
  (39, 2039, 'en réparation', '2026-12-02', 20, 'Chaise de bureau, vérin affaissé',          'à reparer',   9000, 1, null, 13),
  -- Dépôt 14
  (40, 2040, 'arrivé',        '2026-12-09', 30, 'Lot de casseroles en inox',                 'bon état',    4000, 4, null, 14);

-- ---------------------------------------------------------------------
-- REPARATION (15) : 11 réussies, 4 échouées
-- Les 4 échecs correspondent aux 4 objets recyclés.
-- Les 5 objets "en réparation" n'ont pas encore de ligne (en cours).
-- ---------------------------------------------------------------------
insert into reparation (date_reparation, temps_reparation_minutes, resultat_reparation, objet_reparation, benevole_reparation) values
  ('2026-09-15',  40, 'réussie', 4,  1),
  ('2026-09-16',  60, 'échouée', 6,  9),
  ('2026-09-16',  30, 'réussie', 9,  2),
  ('2026-09-18', 150, 'réussie', 5,  3),
  ('2026-09-23',  45, 'réussie', 10, 5),
  ('2026-09-30', 180, 'réussie', 13, 7),
  ('2026-10-01', 120, 'réussie', 14, 12),
  ('2026-10-07',  90, 'réussie', 17, 11),
  ('2026-10-08',  45, 'échouée', 18, 10),
  ('2026-10-14', 120, 'réussie', 19, 3),
  ('2026-10-15',  50, 'réussie', 20, 9),
  ('2026-10-28',  40, 'réussie', 27, 1),
  ('2026-10-30',  35, 'échouée', 29, 5),
  ('2026-11-18',  30, 'échouée', 34, 1),
  ('2026-11-20',  45, 'réussie', 36, 12);

-- ---------------------------------------------------------------------
-- Recale les séquences serial après les inserts avec id explicites
-- ---------------------------------------------------------------------
select setval(pg_get_serial_sequence('competence', 'id'),  (select max(id) from competence));
select setval(pg_get_serial_sequence('benevole', 'id'),    (select max(id) from benevole));
select setval(pg_get_serial_sequence('personne', 'id'),    (select max(id) from personne));
select setval(pg_get_serial_sequence('categorie', 'id'),   (select max(id) from categorie));
select setval(pg_get_serial_sequence('vente', 'id'),       (select max(id) from vente));
select setval(pg_get_serial_sequence('atelier', 'id'),     (select max(id) from atelier));
select setval(pg_get_serial_sequence('depot', 'id'),       (select max(id) from depot));
select setval(pg_get_serial_sequence('objet', 'id'),       (select max(id) from objet));
select setval(pg_get_serial_sequence('benevole_competence', 'id'), (select max(id) from benevole_competence));
select setval(pg_get_serial_sequence('inscription_atelier', 'id'), (select max(id) from inscription_atelier));
select setval(pg_get_serial_sequence('reparation', 'id'),  (select max(id) from reparation));

commit;