#!/bin/bash
# scripts/report.sh - Send embed summary to Discord

if [ -f .env ]; then
  export $(grep -v '^#' .env | xargs)
fi

if [ -z "$DISCORD_WEBHOOK_URL" ]; then
  echo "Error: DISCORD_WEBHOOK_URL not set in .env"
  exit 1
fi

TITLE=$1
DESCRIPTION=$2
COLOR=$3 # Hex color without # (e.g., 3498db)

if [ -z "$COLOR" ]; then
  COLOR="3498db" # Default blue
fi

TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# Convert color to decimal
DECIMAL_COLOR=$((16#$COLOR))

PAYLOAD=$(cat <<EOF
{
  "embeds": [{
    "title": "$TITLE",
    "description": "$DESCRIPTION",
    "color": $DECIMAL_COLOR,
    "timestamp": "$TIMESTAMP",
    "footer": {
      "text": "Vex Sensory • Antigravity"
    }
  }]
}
EOF
)

curl -X POST -H "Content-Type: application/json" -d "$PAYLOAD" "$DISCORD_WEBHOOK_URL"
