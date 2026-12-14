# Reprendre Cluada : la routine de travail dans VS Code

**Guide apprenantes · Bloc 1 · S11 · à suivre chaque fois que tu reviens sur Cluada**

Docker est installé, la base Adakor a déjà été chargée une fois. Ce guide te dit quoi faire pour reprendre là où tu t'étais arrêtée, sans tout réinstaller.

> **Ta base n'a pas disparu.** Les données vivent dans un volume Docker. Elles restent là quand tu éteins l'ordinateur ou que tu fermes VS Code. Tu n'as **ni** à recharger `adakor.sql`, **ni** à refaire l'installation.

---

## En bref

| # | Où | Quoi |
|---|---|---|
| 1 | Ton ordinateur | Lance **Docker Desktop**, attends que la baleine se stabilise |
| 2 | VS Code | Ouvre **le dossier** de ton dépôt Cluada |
| 3 | Terminal de VS Code | `docker compose up -d` |
| 4 | Terminal de VS Code | `docker compose exec db psql -U ada -d adakor` |
| 5 | `queries.sql` + terminal de VS Code | Écris ta requête dans le fichier, teste-la dans le terminal, note ce que tu observes |
| 6 | Terminal de VS Code | `\q`, puis commit et push |
| 7 | Terminal de VS Code | `docker compose stop` |

Il n'y a **qu'un seul terminal** dans ce guide : celui en bas de VS Code. Sur Windows, il doit être réglé sur Git Bash (étape 3).

---

## 1. Lancer Docker Desktop

Ouvre Docker Desktop **avant** VS Code. Attends que la baleine arrête de bouger (barre du haut sur Mac, barre des tâches sur Windows).

Sans ça, toutes les commandes `docker` répondent : `Cannot connect to the Docker daemon`.

---

## 2. Ouvrir le bon dossier dans VS Code

**Fichier → Ouvrir le dossier…** et choisis le dossier de ton dépôt Cluada, celui qui contient `docker-compose.yml` et `adakor.sql`.

Ouvre bien **le dossier**, pas seulement le fichier `queries.sql` : sinon le terminal ne démarre pas au bon endroit.

Tu peux aussi le faire depuis Git Bash :

```bash
cd ~/ada-tech/bloc1/projets/cluada/
code .
```

(Adapte le chemin si ton dépôt est dans un sous-dossier.)

---

## 3. Ouvrir le terminal de VS Code et redémarrer la base

Dans VS Code : **Terminal → Nouveau terminal**. Il s'ouvre en bas de la fenêtre. C'est le seul terminal dont tu as besoin : tu n'ouvres pas de fenêtre Git Bash à part.

Sur Windows, règle ce terminal sur **Git Bash** : flèche à côté du `+` du panneau Terminal → *Git Bash*.

Vérifie que tu es au bon endroit :

```bash
ls
```

Tu dois voir `docker-compose.yml`. Sinon, tu n'as pas ouvert le bon dossier (étape 2).

Puis démarre la base :

```bash
docker compose up -d
docker compose ps
```

Le statut doit être `Up` ou `running`. Si la base tournait déjà, `up -d` ne fait rien de plus : tu peux le taper sans risque.

> ⚠️ **Pas de `docker compose down -v`** pour reprendre ton travail. Cette commande efface la base. Elle sert seulement à repartir de zéro (voir section 7).

---

## 4. Se connecter à la base

Toujours dans le terminal de VS Code :

```bash
docker compose exec db psql -U ada -d adakor
```

Le prompt devient `adakor=#`. Le terminal parle maintenant à la base : il attend du SQL, plus des commandes `docker` ou `git`. Pour revenir aux commandes habituelles, tape `\q`.

Vérifie en une ligne que tout est là :

```sql
SELECT COUNT(*) FROM employe;
```

Résultat attendu : **35**.

| Commande `psql` | Ce qu'elle fait |
|---|---|
| `\dt` | liste les tables |
| `\d badgeage` | décrit la table `badgeage` |
| `\q` | quitte `psql` : tu retrouves le terminal habituel |
| `q` | sort d'un résultat trop long (quand tu vois `(END)` ou `:`) |

---

## 5. Travailler une requête : l'aller-retour

Garde deux choses ouvertes : **`queries.sql` en haut** de VS Code, **le terminal en bas**, connecté à la base (prompt `adakor=#`).

Pour chaque requête :

1. **Écris** la requête dans `queries.sql`, sous son commentaire.
2. **Copie-la** et colle-la dans le terminal. Elle s'exécute quand tu tapes Entrée **après le `;`**.
3. **Observe** le résultat. Corrige dans `queries.sql`, recolle, recommence.
4. **Note** ce que tu observes dans le commentaire, puis enregistre (`Ctrl+S` / `Cmd+S`).

`queries.sql` est ta source de vérité : c'est lui que tu rends. Le terminal sert seulement à tester.

Exemple de bloc dans `queries.sql` :

```sql
-- Requête 3 : combien de badgeages par porte ?
-- Observation : la porte B est très peu utilisée, sauf le week-end.
SELECT porte, COUNT(*)
FROM badgeage
GROUP BY porte;
```

> **Le prompt affiche `adakor-#` au lieu de `adakor=#` ?** Il attend la fin de ta requête : tu as oublié le `;`. Tape `;` puis Entrée.

### Vérifier tout le fichier d'un coup

Avant de rendre, quitte la base (`\q`), puis, dans le même terminal, exécute `queries.sql` en entier :

```bash
docker compose exec -T db psql -U ada -d adakor < queries.sql
```

Chaque requête doit s'exécuter sans `ERROR`. Si une erreur apparaît, son message indique la ligne.

---

## 6. Phase 3 : appliquer tes fichiers à la base

Pour la phase 3, tu écris des fichiers `.sql` qui **modifient** la base. Tu les appliques depuis le terminal de VS Code, après avoir quitté la base (`\q`), dans cet ordre :

```bash
docker compose exec -T db psql -U ada -d adakor < migration_up.sql
docker compose exec -T db psql -U ada -d adakor < seed.sql
```

Pour défaire la migration :

```bash
docker compose exec -T db psql -U ada -d adakor < migration_down.sql
```

Test de rejouabilité demandé dans le brief : `migration_up` → `migration_down` → `migration_up`, sans erreur.

---

## 7. Finir la séance

1. **Quitte la base** : `\q` (le prompt `adakor=#` disparaît)
2. **Enregistre** tous les fichiers.
3. **Commite et pousse**, dans le terminal de VS Code, avec ta ligne IA :

   ```bash
   git add queries.sql rapport.md
   git commit -m "Requêtes 6 à 8" -m "IA: 0"
   git push
   ```

4. **Arrête la base**, pour libérer ta machine :

   ```bash
   docker compose stop
   ```

`stop` arrête le conteneur **sans rien perdre**. La prochaine fois, tu reprends à l'étape 1.

---

## Quand ça ne marche pas

**`Cannot connect to the Docker daemon`**
Docker Desktop n'est pas lancé. Étape 1.

**`no configuration file provided: not found`**
Le terminal n'est pas dans le dossier du projet. Tape `ls` : si tu ne vois pas `docker-compose.yml`, refais l'étape 2.

**`port is already allocated`**
Un autre projet utilise le port 5432 (une autre base Docker, par exemple). Va dans le dossier de cet autre projet et tape `docker compose stop`, puis reviens et relance `docker compose up -d`.

**`relation "visite" does not exist`**
La table n'existe pas dans la base. Soit tu as fait une faute de frappe, soit ta migration n'est pas appliquée (section 6). Tape `\dt` pour voir les tables présentes.

**`database "adakor" does not exist`**
Tu as tapé un autre nom après `-d`. C'est bien `adakor`.

**Ma base est cassée, je ne sais plus ce que j'ai modifié**
Repars de zéro : la base Adakor se recharge toute seule.

```bash
docker compose down -v
docker compose up -d
```

Attends une dizaine de secondes avant de te connecter. Puis **réapplique `migration_up.sql` et `seed.sql`** (section 6) : ils ont été effacés avec le reste. Tes fichiers, eux, n'ont pas bougé.

---

## En cas de blocage

Poste sur le canal Discord de la promo : ton système (Mac ou Windows), la commande exacte tapée et le message d'erreur complet, copié-collé.