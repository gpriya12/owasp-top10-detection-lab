set -e
TARGET_URL=${1:-http://host.docker.internal:3000}
REPORTS_DIR=${2:-./reports}
mkdir -p "$REPORTS_DIR"
TIMESTAMP=$(date +%Y%m%d%H%M%S)
echo "[+] Starting ZAP baseline scan on $TARGET_URL..."
echo "[+] Reports will be saved to $REPORTS_DIR"

docker run --rm --network owasp-net -v "$(pwd)/$REPORTS_DIR":/zap/wrk \
  ghcr.io/zaproxy/zaproxy:stable \
  zap-baseline.py \
  -t "$TARGET_URL" \
  -r zap-baseline-$TIMESTAMP.html \
  -J zap-baseline-$TIMESTAMP.json \
  -I \
 

echo "[✓] ZAP scan complete. Reports saved to $REPORTS_DIR"
