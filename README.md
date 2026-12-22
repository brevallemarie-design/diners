# Nos dîners d'hiver

Appli familiale de menus : chaque semaine, 6 dîners imposés (4 en semaine, 2 le week-end, restes le vendredi) et 6 jokers pour remplacer un menu qui ne plaît pas.

- `index.html` : l'appli (page unique).
- `semaines/AAAA-MM-JJ.json` : 12 menus pour la semaine qui commence ce lundi-là, et `imposes` = {lundi, mardi, mercredi, jeudi, samedi, dimanche : id}. Les 6 autres sont les jokers (même `when` que le menu remplacé).
- `semaines/index.json` : `{"courante": "AAAA-MM-JJ", "semaines": [toutes les semaines, de la plus ancienne à la plus récente]}`.
- `config.js` : adresse et clé publique (anon) de la base Supabase (table `choix` = menus de la semaine après jokers ; `votes` n'est plus utilisée).

Règles pour une nouvelle semaine : 12 menus (8 « Semaine » de 25 à 40 min, 4 « Week-end »), produits de saison en France,
quantités pour 4 adultes + 2 enfants (1 an et 4 ans), étapes détaillées, adaptations bébé et grande, un dessert simple,
une note « Pour les midis ». `id` unique et jamais réutilisé pour une recette différente. Pas de doublon avec les semaines précédentes
sauf coup de cœur demandé. `type` : `carbo` (veille de run), `recup` (après un run) ou `both`.

Choix des menus imposés : lundi `carbo` (veille du run de mardi), mardi et mercredi `both` ou `carbo`, jeudi `recup`, samedi `carbo` (veille de la sortie longue), dimanche `recup`.
