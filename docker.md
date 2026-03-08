# How to run docker containers

1. Download Docker
2. Go to root of repository
3. Dataset should be available on host and configured through `.env` (`DATASET_HOST_PATH` and `DATASET_CONTAINER_PATH`)
4. Add `.env` file in root of repository
5. Type in `docker compose up --build`
6. Wait while it deploys, and wait for all containers to be ready
7. Seed MongoDB from the required raw XML file:

```bash
python data/seed_mongo.py \
    --xml-file <path to raw xml file> \
    --mongo-host localhost \
    --mongo-port 27017 \
    --db adlib
```

8. In client/config/flavor_config.dart, change the ip address:3000 to your ip address in production
    + E.g. baseUrl: 'http://192.168.1.89:3000', // Local IP address - CHANGE
9. Run the app



