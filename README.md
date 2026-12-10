# Cycle'Fast

TP RENFDEV M1 - appli gestion de produits (PHP + MySQL) dockerisée, déployée sur kubernetes avec une CI github actions.

Login de l'appli : admin / password

## Docker

2 images : `php/` (apache + php 8.4) et `mysql/` (mysql 8.4, le dump est importé au premier lancement).

```
cp .env.example .env
docker compose build
docker compose up -d
```

L'appli tourne sur http://localhost:8080. Les ports, la version et les identifiants BDD se changent dans le `.env` (HTTP_PORT, MYSQL_PORT, APP_VERSION, DB_*).

Données persistantes : volume `mysql-data` pour la base, `app-data` pour les photos uploadées et les sessions.

Publier les images :

```
docker login
docker compose push
```

Images : https://hub.docker.com/r/smiil33/cyclefast-php et https://hub.docker.com/r/smiil33/cyclefast-mysql

Modifs faites sur le code de base :
- connect.php lit la conf BDD dans les variables d'env
- suppression de la ligne "Enter password:" au début du dump (l'import plantait)
- ajout de server-info.php qui affiche le nom du pod, pour tester le load balancing

## Kubernetes

Cluster local avec kind :

```
kind create cluster --config kind-config.yaml
kubectl apply -f k8s/
kubectl get pods,svc,pvc
```

L'appli est dispo sur http://localhost:8081 (NodePort 30080). Le php tourne en 3 réplicas, mysql en 1 seul. Les photos et les sessions sont sur un volume partagé entre les pods, sinon on se fait déconnecter en changeant de pod.

Scaling et test du load balancing :

```
kubectl scale deploy/php --replicas=5
./scripts/test-load-balancing.sh
```

Le script envoie 30 requêtes et compte combien chaque pod en a reçu.

## CI/CD

`.github/workflows/ci-cd.yml`, lancé à chaque push sur main :
- build des 2 images et push sur docker hub
- création d'un cluster kind, déploiement, puis test du load balancing

Secrets à mettre dans le repo : DOCKERHUB_USERNAME et DOCKERHUB_TOKEN.
