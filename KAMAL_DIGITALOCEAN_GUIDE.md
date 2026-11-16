# Kamal Deployment Guide for DigitalOcean

Complete guide to deploying WhoFixesThis.ie to DigitalOcean using Kamal.

## Prerequisites

You need:
- DigitalOcean account with billing enabled
- `kamal` gem installed (already added to Gemfile)
- Docker installed locally (for building images)
- SSH key pair for authentication
- DigitalOcean API token (for automation)

## Step 1: Prepare DigitalOcean Infrastructure

### Option A: Using DigitalOcean App Platform (Easiest)

1. Go to https://cloud.digitalocean.com/apps
2. Click "Create App"
3. Connect your GitHub repository
4. DigitalOcean auto-detects Rails app
5. Configure:
   - Resource: Basic ($12/month minimum)
   - Database: PostgreSQL managed ($15/month)
   - Environment variables (see below)
6. Click "Deploy"

**Pros:** Managed, automatic updates, included SSL
**Cons:** Less control, higher base cost

### Option B: Using Droplets + Docker (More Control)

Create DigitalOcean Droplets:

1. Go to https://cloud.digitalocean.com/droplets
2. Create Droplet:
   - **Image:** Ubuntu 22.04
   - **Size:** Basic ($6/month minimum)
   - **Region:** Closest to Ireland (Frankfurt or London recommended)
   - **Authentication:** SSH key
   - **Hostname:** whofixesthis-web-1

3. Repeat for high availability (optional):
   - Create 2nd droplet (whofixesthis-web-2)
   - Create separate job droplet (whofixesthis-job-1)

4. Create PostgreSQL database:
   - Go to https://cloud.digitalocean.com/databases
   - Create PostgreSQL cluster
   - Choose Ubuntu 22.04, $15/month
   - Save connection string

5. Create Container Registry (optional but recommended):
   - Go to https://cloud.digitalocean.com/registry
   - Create registry (registry.digitalocean.com/your-username)

## Step 2: Configure SSH Access

### Generate SSH Key (if needed)

```bash
ssh-keygen -t ed25519 -f ~/.ssh/do_kamal -C "kamal-deploy"
```

### Add SSH Key to DigitalOcean

1. Go to Account → Settings → Security → SSH Keys
2. Click "Add SSH Key"
3. Paste your public key: `cat ~/.ssh/do_kamal.pub`
4. Name it "kamal-deploy"
5. Click "Add SSH Key"

### Add Private Key to Kamal Config

```bash
mkdir -p config/kamal
cp ~/.ssh/do_kamal config/kamal/ssh_key
chmod 600 config/kamal/ssh_key
```

## Step 3: Update Kamal Configuration

Edit `config/deploy.yml`:

```yaml
servers:
  web:
    - 192.168.1.100  # Replace with your Droplet IP 1
    - 192.168.1.101  # Replace with your Droplet IP 2 (optional)
  
  job:
    - 192.168.1.102  # Replace with your job Droplet IP (optional)
```

## Step 4: Set Environment Variables

Create `.env` file (never commit!):

```bash
# Database
DATABASE_URL=postgresql://user:password@postgres.example.com:5432/whofixesthis_production

# Redis (if using DigitalOcean Managed Redis)
REDIS_URL=redis://default:password@redis.example.com:6379/0

# Rails
SECRET_KEY_BASE=$(bin/rails secret)
ADMIN_PASSWORD=your_very_secure_password

# Registry (if using DigitalOcean Container Registry)
REGISTRY_USERNAME=your_do_username
REGISTRY_PASSWORD=your_do_api_token

# Email (for error notifications)
LETSENCRYPT_EMAIL=admin@whofixesthis.ie
```

Load secrets into Kamal:

```bash
kamal secrets push
```

## Step 5: Prepare Droplets (if using Droplets)

SSH into each Droplet:

```bash
ssh -i ~/.ssh/do_kamal root@192.168.1.100
```

Install Docker:

```bash
# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Add docker group
groupadd docker
usermod -aG docker root

# Verify
docker --version
```

Install Docker Compose:

```bash
mkdir -p ~/.docker/cli-plugins/
curl -SL https://github.com/docker/compose/releases/download/v2.20.0/docker-compose-linux-x86_64 -o ~/.docker/cli-plugins/docker-compose
chmod +x ~/.docker/cli-plugins/docker-compose
docker compose version
```

## Step 6: Push Code and Deploy

### First Time Setup

```bash
# Install kamal gem locally
bundle install

# Initialize kamal (if not already done)
kamal init --skip-mysql --skip-redis

# Build and push Docker image
kamal build push

# Deploy
kamal deploy
```

### Subsequent Deployments

```bash
# After pushing to Git
git push origin main

# Deploy new version
kamal deploy
```

### View Logs

```bash
# Real-time logs
kamal logs -f

# Past logs
kamal logs --lines=100
```

## Step 7: Configure DNS

1. Buy domain (e.g., whofixesthis.ie)
2. Go to Domain Registrar → DNS Settings
3. Add A records pointing to Droplet IP:
   ```
   @ A 192.168.1.100
   www CNAME whofixesthis.ie
   ```
4. Wait for DNS propagation (up to 48 hours)

## Step 8: Verify Deployment

```bash
# Check if app is running
kamal app details

# View running containers
kamal app exec 'docker ps'

# Check database
kamal app exec 'bin/rails db:version'

# View production logs
kamal logs -f

# Check health
curl https://whofixesthis.ie/up
```

## Maintenance Commands

### Database Migrations

```bash
kamal app exec 'bin/rails db:migrate'
```

### Database Seeds

```bash
kamal app exec 'bin/rails db:seed'
```

### Restart App

```bash
kamal app restart
```

### Rollback Deployment

```bash
kamal rollback
```

### View Health Status

```bash
kamal app health
```

### SSH into Running Container

```bash
kamal app exec 'bash'
```

## Monitoring & Logging

### DigitalOcean Monitoring

1. Go to your Droplet
2. Click "Monitoring" tab
3. View CPU, memory, bandwidth usage

### Application Logs

```bash
# Real-time logs
kamal logs -f

# Error logs
kamal logs --grep=ERROR

# 500 errors
kamal logs --grep="500"
```

### Database Backups (Managed Database)

Automatic backups are included with DigitalOcean managed database.
To restore:

1. Go to Databases → Your Database
2. Click "Backups" tab
3. Click "Restore"

## Cost Breakdown (DigitalOcean)

| Service | Cost | Notes |
|---------|------|-------|
| Droplet (1) | $6/mo | Ubuntu 22.04, 1GB RAM, 25GB SSD |
| PostgreSQL | $15/mo | Managed, includes backups |
| **Total** | **$21/mo** | Bare minimum setup |

**High Availability Setup:**
- 2x Droplets: $12/mo
- PostgreSQL: $15/mo
- Load Balancer: $12/mo
- **Total: $39/mo**

## Troubleshooting

### "Connection refused" on deploy

```bash
# Check if Droplet is accessible
ssh -i ~/.ssh/do_kamal root@192.168.1.100

# Check Docker is running
docker ps

# Check firewall
ufw status
```

### "Database connection failed"

```bash
# Verify DATABASE_URL
kamal secrets show

# Test connection
kamal app exec 'bin/rails db:version'

# Check PostgreSQL connection string
# Should look like: postgresql://user:password@host:5432/dbname
```

### "Out of memory"

Upgrade Droplet size (from Basic $6 to Standard $12):

```bash
# In DigitalOcean dashboard:
1. Right-click Droplet
2. Select "Resize"
3. Choose new size
4. Click "Resize Droplet"
```

### Deployment stuck or timeout

```bash
# Cancel current deployment
kamal deploy --no-rollback

# Clean up and retry
kamal app exec 'docker system prune -a'
kamal deploy
```

## Security Checklist

- [ ] SSH key stored securely (not in git)
- [ ] Secrets stored in Kamal (not in config/deploy.yml)
- [ ] SSL/TLS enabled (via Traefik in deploy.yml)
- [ ] Database password strong and unique
- [ ] Admin password configured via ADMIN_PASSWORD
- [ ] Firewall configured (DigitalOcean security groups)
- [ ] Regular backups enabled
- [ ] Monitoring alerts configured
- [ ] Rate limiting enabled on web server

## Next Steps

1. Deploy first version
2. Test app at your domain
3. Monitor logs and performance
4. Configure monitoring alerts
5. Set up backup strategy
6. Document runbook for team

## Support

**DigitalOcean Docs:**
- https://docs.digitalocean.com/

**Kamal Docs:**
- https://kamal-deploy.org/

**Rails Deployment:**
- https://guides.rubyonrails.org/configuring.html#deployment
