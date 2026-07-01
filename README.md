# Linux-Shell
Ce projet met en place un pipeline Shell complet simulant un cycle de vie de fichiers : création, horodatage, classification, transformation et sécurisation.

Le premier script crée automatiquement des fichiers horodatés avec un préfixe thématique
(devops, data, fonctionnel), en respectant un délai configurable entre chaque création.

Le second script réorganise ces fichiers dans une arborescence logique basée sur leur timestamp,
les renomme selon une convention métier, les enrichit de métadonnées, puis applique des
permissions strictes.
