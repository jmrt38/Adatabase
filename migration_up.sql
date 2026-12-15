create type type_depot as enum ('boutique','domicile');
create type libelle_categorie as enum ('mobilier','electroménager','livres','vaisselle','textile','jouets','bricolage');
create type etat as enum ('bon état','à reparer','hors service');
create type statut as enum ('arrivé','en réparation','en rayon','vendu','recyclé');
create type resultat_reparation as enum ('reussie','echouée');
create type mode_paiement as enum ('cb','cash','cheque');

create table competence (
  id serial primary key,
  nom varchar (30) not null,
);

create table benevole(
  id serial primary key,
  nom varchar(50) not null,
  prenom varchar (50) not null,
  telephone varchar(20) not null,
  date_entree date not null,
);

create table personne(
  id serial primary key,
  nom varchar(50) not null,
  prenom varchar (50) not null,
  telephone varchar(20) not null,
  adherent boolean default false  
);

create table vente(
  id serial primary key,
  date_vente date not null,
  mode_paiement mode_paiement not null,
);

create table categorie(
id serial primary key,
libelle varchar (50) not null,
);

create table benevole_competence(
  id serial primary key,
  comptence_id integer not null references competence(id),
  benevole_id integer not null references benevole(id),
);

create table atelier(
  id serial primary key,
  nom_atelier varchar (50) not null,
  date_atelier date not null,
  duree_atelier_minutes integer not null default 120,
  nombre_places integer not null,
  nombre_participants integer not null,
  benevole_id integer not null references benevole(id),
);

create table depot(
  id serial primary key,
  numero_depot integer not null,
  type_depot type_depot not null,
  date_depot date not null,
  personne_id integer not null references personne(id),
);

create table inscription_atelier(
  id serial primary key,
  date_inscription date not null,
  presence boolean default false,
  atelier_id integer not null references atelier(id),
  personne_id integer not null references personne(id),
);

create table objet(
  id serial primary key,
  numero_objet integer not null,
  situation situation not null,
  date_mise_en_rayon date not null,
  prix integer not null,
  description_objet varchar (100) not null,
  etat etat not null,
  poids integer not null,
  categorie_id integer not null references categorie(id), 
  vente_id integer not null references vente(id),
  depot_id integer not null references depot(id),
);

create table reparation(
  id serial primary key,
  date_reparation date not null,
  temps_reparation_minutes integer not null,
  resultat_reparation not null,
  objet_reparation integer not null references objet(id),
  benevole_reparation integer not null references benevole(id),
);

