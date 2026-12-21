### Que fait l'option --global dans Git ? Où Git range-t-il cette configuration ?
## A1

L’option `--global` permet d’appliquer une configuration Git à tous les dépôts de l’utilisateur sur sa machine, au lieu de la limiter à un seul projet. Git enregistre ces paramètres dans le fichier `~/.gitconfig` (dans le répertoire personnel de l’utilisateur). Ainsi, le nom et l’adresse e-mail configurés sont automatiquement utilisés pour identifier les commits dans tous les dépôts locaux.
## B1
### Que signifient les marqueurs ?? puis A affichés par git status --short ? Dans quelle zone se trouvent vos fichiers à chaque étape ?

Le marqueur `??` signifie que Git a détecté des fichiers non suivis (untracked), c'est-à-dire des fichiers qui ne sont pas encore ajoutés à l'index.

Le marqueur `A` signifie que les fichiers sont nouveaux et ont été ajoutés à l'index grâce à la commande `git add`.

Avant `git add`, les fichiers se trouvent dans le répertoire de travail (Working Directory). Après `git add`, ils passent dans la zone de préparation (Staging Area), en attendant d'être enregistrés définitivement dans l'historique avec `git commit`.

### À quoi sert le fichier .gitignore ? Pourquoi y mettre .env ?



## B2

Le fichier `.gitignore` sert à indiquer à Git les fichiers et dossiers qu'il ne doit pas suivre ni ajouter au dépôt. Il permet notamment d'éviter de versionner des fichiers temporaires, des fichiers générés automatiquement ou des configurations locales.

On y ajoute `.env` parce que ce fichier peut contenir des informations sensibles comme des mots de passe, des clés API ou des identifiants de connexion. Cela permet de réduire le risque d'exposer ces informations sur GitHub.

### Git affiche « Fast-forward » pendant la fusion. Que cela signifie-t-il ? Dans quel cas Git aurait-il créé un commit de fusion ?
## C1

Le Fast-forward signifie que Git peut avancer directement le pointeur de la branche `main` jusqu'au dernier commit de la branche à fusionner, sans créer de nouveau commit de fusion.

Git aurait créé un commit de fusion si les deux branches avaient évolué indépendamment, avec des commits différents sur chacune d'elles. Dans ce cas, il aurait fallu réunir les deux historiques.

### Pourquoi un secret publié dans un commit reste-t-il dangereux, même si vous supprimez le fichier au commit suivant ?

## D1

Un secret publié dans un commit reste dangereux parce que Git conserve l'historique des modifications. Même si le fichier est supprimé dans un commit suivant, le secret reste accessible dans les anciens commits du dépôt. Une personne ayant accès à l'historique peut donc le récupérer et l'utiliser. Il faut alors considérer ce secret comme compromis et le révoquer ou le remplacer immédiatement.

### Quel événement a déclenché le workflow ? Sur quelle machine s'est-il exécuté ? Combien de temps a-t-il duré ?

## E1

Le workflow a été déclenché automatiquement par un événement `push` sur la branche `main`, conformément à la configuration du fichier `ci.yml`.

Il s'est exécuté sur une machine virtuelle Ubuntu hébergée par GitHub Actions, grâce à la directive `runs-on: ubuntu-latest`.

La durée d'exécution dépend du résultat affiché dans l'onglet Actions de GitHub. Elle doit être relevée directement dans les détails de l'exécution.

### Pourquoi déclarer permissions: contents: read ? Que risquerait-on avec des droits plus larges ?

## E2

La permission `contents: read` permet au workflow de consulter le contenu du dépôt GitHub, notamment pour récupérer les fichiers nécessaires à l'exécution des tests.

Elle applique le principe du moindre privilège en accordant uniquement les droits nécessaires au fonctionnement du pipeline. Avec des permissions plus larges, une erreur ou une action malveillante pourrait modifier le dépôt, supprimer des fichiers ou publier des modifications non autorisées.

### Pourquoi git revert est-il préférable à la suppression d'un commit déjà poussé ?

## F1

La ligne du journal qui explique l'échec indique que le test `test_haute` a échoué, car la valeur attendue était `5` alors que la fonction a retourné `3`.

La commande `git revert` est préférable à la suppression d'un commit déjà poussé, car elle crée un nouveau commit qui annule les modifications précédentes sans supprimer l'historique. Cela permet de conserver la traçabilité des changements et d'éviter de réécrire un historique déjà partagé avec d'autres personnes.