### R1
* **objet** (`numero_objet`, `situation`, `date_mise_en_rayon`, `prix`, `description`, `etat`, `poids`, `finalite`)
* **categorie** (`libelle`)
* **vente** (`date`, `mode_paiement`, `prix_paye`)
* **reparation** (`benevole`, `nom-objet`, `date_reparation`, `temps_reparation`, `resultat`)
* **depot** (`numero_depot`, `type`, `date_depot`)
* **benevole** (`nom`, `prenom`, `telephone`, `date_entree`)
* **competence** (`nom`)
* **atelier** (`nom`, `date`, `durée`, `nombre_place`, `nombre_participants`)
* **personne** (`nom`, `prenom`, `telephone`, `numero_donateur`)

### R2
* **objet** (`numero_objet`, `situation`, `date_mise_en_rayon`, `prix`, `description`, `etat`, `poids`, `finalite`, `#idcategorie`, `#idvente`, `#iddepot`)
* **reparation** (`nom-objet`, `date_reparation`, `temps_reparation`, `resultat`, `#idobjet`, `#idbenevole`)
* **atelier** (`nom`, `date`, `durée`, `nombre_place`, `nombre_participants`, `idbenevole`)
* **depot** (`numero_depot`, `type`, `date_depot`, `idpersonne`)

### R3
* **inscriptionatelier** (`date_inscription`, `presence`, `idatelier`, `idpersonne`)
* **benevolecompetence** (`#idcompetence`, `#idbenevole`)