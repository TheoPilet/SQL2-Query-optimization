# Benchmark MariaDB / InnoDB : scénarios 1 et 2

Jointure `customers JOIN orders` sans index puis avec index sur `orders.customer_id`.

## Utilisation

Démarrer MariaDB et charger les données (au premier démarrage) :

```bash
docker compose up -d
```

Suivre le chargement des 2 millions de commandes :

```bash
docker compose logs -f mariadb
```

Se connecter et lancer les scénarios :

```bash
docker compose exec mariadb mariadb -uroot -pbench bench
```

```sql
MariaDB [bench]> source /scenarios/scenario1.sql
MariaDB [bench]> source /scenarios/scenario2.sql
```

Tout supprimer (données comprises) :

```bash
docker compose down -v
```

## Régénérer les données

Les scripts de `./init` ne sont exécutés que si le volume est vide.
Pour régénérer les données :

```bash
docker compose down -v
docker compose up -d
```
