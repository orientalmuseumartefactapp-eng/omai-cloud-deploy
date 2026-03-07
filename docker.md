# How to run docker containers

1. Download Docker
2. Go to root of repository
3. Configure the right setup with the mongodb file which should be one level outside the repo in a folder called adlib-descriptions/
4. Dataset should be one level outside the repo 
5. Add .env file in root of repository
6. Type in `docker compose up --build`
7. Wait while it deploys, and wait for all containers to be ready
8. In client/config/flavor_config.dart, change the ip address:3000 to your ip address in production
    + E.g. baseUrl: 'http://192.168.1.89:3000', // Local IP address - CHANGE
8. Run the app



