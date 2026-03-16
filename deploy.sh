#!/bin/bash
# Deploy Competitor Monitor Landing to VPS
# Usage: ./deploy.sh [vps-user@vps-host] [domain]

set -e

VPS_HOST=${1:-"root@localhost"}
DOMAIN=${2:-"competitor-monitor.com"}
PROJECT_NAME="competitor-monitor-landing"
REMOTE_PATH="/var/www/$PROJECT_NAME"

echo "🚀 Deploying Competitor Monitor Landing"
echo "   Host: $VPS_HOST"
echo "   Domain: $DOMAIN"
echo ""

# Check if we can connect
echo "📡 Testing SSH connection..."
ssh "$VPS_HOST" "echo '✅ SSH OK'" || { echo "❌ SSH failed"; exit 1; }

# Create remote directory
echo "📁 Creating remote directory..."
ssh "$VPS_HOST" "mkdir -p $REMOTE_PATH"

# Sync files
echo "📤 Uploading files..."
rsync -avz --delete \
  --exclude '.git' \
  --exclude 'node_modules' \
  --exclude '.DS_Store' \
  --exclude 'deploy.sh' \
  ./ "$VPS_HOST:$REMOTE_PATH"

# Setup Nginx on VPS
echo "🔧 Setting up Nginx..."
ssh "$VPS_HOST" << 'ENDSSH'
# Install Nginx if not present
if ! command -v nginx &> /dev/null; then
    apt-get update
    apt-get install -y nginx
fi

# Create Nginx config
cat > /etc/nginx/sites-available/competitor-monitor << 'EOF'
server {
    listen 80;
    server_name DOMAIN_PLACEHOLDER;

    root /var/www/competitor-monitor-landing;
    index index.html;

    gzip on;
    gzip_types text/plain text/css application/json application/javascript text/xml application/xml;

    location ~* \.(jpg|jpeg|png|gif|ico|css|js|svg|woff|woff2)$ {
        expires 1y;
        add_header Cache-Control "public, immutable";
    }

    location / {
        try_files $uri $uri/ /index.html;
    }

    add_header X-Frame-Options "SAMEORIGIN" always;
    add_header X-Content-Type-Options "nosniff" always;
}
EOF

# Replace domain placeholder
sed -i "s/DOMAIN_PLACEHOLDER/$DOMAIN/g" /etc/nginx/sites-available/competitor-monitor

# Enable site
ln -sf /etc/nginx/sites-available/competitor-monitor /etc/nginx/sites-enabled/

# Test and reload Nginx
nginx -t && systemctl reload nginx

echo "✅ Nginx configured"
ENDSSH

# Replace domain in heredoc
ssh "$VPS_HOST" "sed -i 's/DOMAIN_PLACEHOLDER/$DOMAIN/g' /etc/nginx/sites-available/competitor-monitor 2>/dev/null || true"

# Setup SSL with Let's Encrypt (optional)
echo ""
echo "🔐 To setup SSL, run on VPS:"
echo "   certbot --nginx -d $DOMAIN"
echo ""

echo "✅ Deploy complete!"
echo "   URL: http://$DOMAIN"
