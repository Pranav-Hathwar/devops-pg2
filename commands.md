# Program 2: Docker multi-stage build (Node.js)

```bash
git clone https://github.com/Pranav-Hathwar/devops-pg2.git
cd devops-pg2
docker build --target builder -t program-2:builder .
docker build --target production -t program-2:production .
docker images program-2
docker run -d --name devops-pg2 -p 3000:3000 program-2:production
docker ps
curl http://localhost:3000
docker stop devops-pg2
docker rm devops-pg2
```
Expected output: `Hello from Docker multi-stage build!`

If port 3000 is busy, use `-p 3001:3000` and `curl http://localhost:3001`.

To run everything automatically:
```bash
chmod +x run.sh
./run.sh
```

(`npm install` is only needed if you want to run the app locally; package-lock.json is already included.)
