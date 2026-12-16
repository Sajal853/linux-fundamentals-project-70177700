#!/bin/bash
# Build the portfolio image, replace the running container, then verify health.
set -u
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
IMAGE="mysite:1.0"
CONTAINER="portfolio"
cd "$PROJECT_DIR" || { echo "ERROR: cannot enter $PROJECT_DIR" >&2; exit 1; }
[ -f Dockerfile ] || { echo "ERROR: Dockerfile not found in $PROJECT_DIR" >&2; exit 1; }
[ -d site ] || { echo "ERROR: site/ folder not found" >&2; exit 1; }
command -v docker >/dev/null 2>&1 || { echo "ERROR: docker is not installed" >&2; exit 1; }
echo "Building $IMAGE ..."
docker build -t "$IMAGE" . || { echo "ERROR: docker build failed" >&2; exit 1; }
if docker ps -a --format '{{.Names}}' | grep -qx "$CONTAINER"; then
  echo "Removing old container $CONTAINER ..."
  docker rm -f "$CONTAINER" >/dev/null || { echo "ERROR: could not remove old container" >&2; exit 1; }
fi
echo "Starting $CONTAINER ..."
docker run -d --name "$CONTAINER" --restart unless-stopped -p 80:80 "$IMAGE" >/dev/null || { echo "ERROR: docker run failed" >&2; exit 1; }
sleep 2
"$PROJECT_DIR/scripts/healthcheck.sh" "http://localhost/health.txt" || { echo "ERROR: deployment started but health check failed" >&2; exit 1; }
echo "Deployment successful."
exit 0
