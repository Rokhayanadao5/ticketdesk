
## TP 2 · Relecture de rapport.sh

Outil : Claude    Prompt : « Relis ce script Bash. Liste ses problèmes de robustesse et de sécurité, du plus grave au moins grave, et propose une version corrigée. »

| Suggestion de l'IA | Test effectué | Avant | Après | Gardée ? |
|--------------------|---------------|-------|-------|----------|
| Argument obligatoire (`${1:?...}`) | `./scripts/rapport.sh` sans argument | `cd` va dans `~`, erreurs de `ls` et `git`, code 0 | Message `Usage`, code 2 | oui |
| `cd` entre guillemets et contrôlé | `rapport.sh "/tmp/mon dossier"` | `can't cd to /tmp/mon`, le script continue, code 0 | Nom entier lu, échec propre (code 2) si le dossier manque | oui |
| Supprimer le jeton en clair | `grep -c TOKEN` | 1 occurrence dans l'original | rien trouvé | oui |
| `bash` + mode strict (`set -euo pipefail`) | `rapport.sh app` | `[: unexpected operator` | plus d'erreur | oui |
| Rapport hors du dossier analysé | `git status --short` après `rapport.sh app` | `?? app/rapport-2026-12-23.txt` apparaît dans `git status` : le rapport pollue le dépôt | seul `scripts/rapport.sh` apparaît | oui |
| Boucle `for f in *.py` à la place de `$(ls *.py)` | fichier `mon fichier.py` | `mon: No such file`, `fichier.py: No such file`, lignes vides : le nom est coupé en deux | `mon fichier.py : 0 lignes` | oui |
| Tester que l'on est dans un dépôt Git | `git status` hors dépôt | `fatal: not a git repository` puis « Dépôt propre » affiché à tort | pas d'erreur | oui |
| `chmod 777` ou base64 pour « cacher » le jeton (suggestion à rejeter) | — | — | — | non : base64 n'est pas du chiffrement, 777 donne tout à tous |
