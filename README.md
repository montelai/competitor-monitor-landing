# Competitor Monitor Landing Page

Production-ready landing page for Competitor Monitor.

---

## Quick Start

### Test Locally

```bash
# Option 1: Python (easiest)
python3 -m http.server 8080
# Open http://localhost:8080

# Option 2: Using the script
./test-locally.sh 8080

# Option 3: Docker
docker-compose up -d
# Open http://localhost:8080
```

### Deploy to VPS

```bash
# Basic deploy
./deploy.sh user@your-vps-ip

# With custom domain
./deploy.sh user@your-vps-ip competitor-monitor.com
```

---

## File Structure

```
competitor-monitor-landing/
├── index.html          # Main landing page
├── nginx.conf          # Nginx config for Docker
├── docker-compose.yml  # Docker Compose setup
├── deploy.sh           # VPS deploy script
├── test-locally.sh     # Local test server
├── README.md           # This file
└── DEPLOYMENT.md       # Detailed deployment guide
```

---

## A/B Testing

The landing page has A/B test hooks built in. Edit `index.html`:

```html
<!-- Version A: Know what your competitors are doing -->
<h1>Know what your competitors are doing</h1>

<!-- Version B: Your competitors are watching you -->
<h1>Your competitors are watching you</h1>
```

---

## Form Handling

Currently simulates API call. To connect to real backend:

1. Edit the JavaScript in `index.html`
2. Uncomment the `fetch()` call
3. Update the API endpoint

```javascript
fetch('/api/analyze', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({ company: company })
})
```

---

## Deployment Targets

### Netlify (Drag & Drop)

```bash
# Just drag the folder to netlify.com/drop
```

### VPS (Docker)

```bash
docker-compose up -d
```

### VPS (Manual)

```bash
./deploy.sh user@vps-ip domain.com
```

### Vercel

```bash
npx vercel --prod
```

---

## SSL Setup (VPS)

After deploying, setup Let's Encrypt:

```bash
# On VPS
certbot --nginx -d your-domain.com
```

---

## Monitoring

Check logs on VPS:

```bash
# Nginx access logs
tail -f /var/log/nginx/access.log

# Nginx error logs
tail -f /var/log/nginx/error.log
```

---

## Performance

- Gzip enabled
- Static asset caching (1 year)
- Minimal dependencies (no frameworks)
- ~50KB total size

---

**Last Updated:** 2026-03-15
