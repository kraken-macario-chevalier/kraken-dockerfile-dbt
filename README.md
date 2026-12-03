# kraken-dockerfile-dbt

Job **dbt** dont le `Dockerfile` tient en une ligne :

```dockerfile
FROM ghcr.io/kraken-macario-chevalier/kraken-dbt
```

Tout le reste vient des instructions `ONBUILD` de l'image de base `kraken-dbt` (dépôt `kraken`, `images/dbt/Dockerfile.base`) : copie du job, installation des dépendances, utilisateur non-root, commande de lancement.

Le code du job est celui de `kraken-sample-dbt`. Pas de `kraken.yml` : la CI teste et construit l'image, mais ne déploie pas de DAG.

## Construire et lancer en local

```bash
docker build -t kraken-dockerfile-dbt .
docker run --rm kraken-dockerfile-dbt
```
