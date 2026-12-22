# Nos dîners d'hiver

Appli familiale de menus : chaque semaine, 12 dîners proposés, vous en retenez 7 directement dans l’appli.

- `index.html` : l'appli (page unique).
- `semaines/AAAA-MM-JJ.json` : les 12 menus proposés pour la semaine qui commence ce lundi-là.
- `semaines/index.json` : `{"courante": "AAAA-MM-JJ"}`, la semaine affichée dans l'écran de vote.
- `config.js` : adresse et clé publique (anon) de la base Supabase (tables `votes` et `choix`).

Règles pour une nouvelle semaine : 12 menus (8 « Semaine » de 25 à 40 min, 4 « Week-end »), produits de saison en France,
quantités pour 4 adultes + 2 enfants (1 an et 4 ans), étapes détaillées, adaptations bébé et grande, un dessert simple,
une note « Pour les midis ». `id` unique et jamais réutilisé pour une recette différente. Pas de doublon avec les semaines précédentes
sauf coup de cœur demandé. `type` : `carbo` (veille de run), `recup` (après un run) ou `both`.
