(
set -e
if [ "$(basename -- "$0")" = "run.sh" ] && [ -f "$0" ]; then
  cd "$(dirname -- "$0")"
elif [ "$(basename "$PWD")" != "devops-pg2" ]; then
  [ -d devops-pg2 ] || git clone https://github.com/Pranav-Hathwar/devops-pg2.git
  cd devops-pg2
fi
docker build --target builder -t program-2:builder .
docker build --target production -t program-2:production .
docker images program-2
docker rm -f devops-pg2 >/dev/null 2>&1 || true
port=3000
while ss -ltn | grep -q ":$port "; do port=$((port+1)); done
docker run -d --name devops-pg2 -p "$port:3000" program-2:production
docker ps --filter name=devops-pg2
echo
curl -sS --retry 20 --retry-delay 1 --retry-all-errors "http://localhost:$port" 2>/dev/null
echo
echo "Program 2 is running at http://localhost:$port"
echo "Stop it with: docker rm -f devops-pg2"
)
