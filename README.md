# CanisDataPlatform

Plateforme de gestion de base de données relationnelle pour un élevage canin.
Projet pédagogique basé sur PostgreSQL, Docker et pgAdmin.

## Stack technique
- PostgreSQL 16
- pgAdmin 4
- Docker & Docker Compose

## Prérequis
- Docker Desktop installé et lancé
- VSCode
- PowerShell

## Lancer le projet
```bash
docker compose up -d
```

## Structure du projet
```
CanisDataPlatform/
├── app/
├── db/
│   ├── dumps/      # Fichiers SQL de sauvegarde
│   └── init/       # Scripts d'initialisation
├── monitoring/
├── pipeline/
├── docker-compose.yml
└── README.md
```

## Contexte
Ce projet suit le cas pratique de Nathalie, propriétaire de l'élevage **ChiensPourTous**.
L'objectif est d'informatiser son registre papier en une base de données relationnelle propre et structurée.
