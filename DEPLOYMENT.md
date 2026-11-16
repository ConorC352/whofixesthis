# DEPLOYMENT.md

## Deployment Guide for WhoFixesThis.ie

This application is production-ready for Ubuntu/Debian Linux systems.

### Ubuntu Server Setup

#### 1. System Dependencies

```bash
# Update system
sudo apt-get update
sudo apt-get upgrade -y

# Install required packages
sudo apt-get install -y \
  build-essential \
  git \
  curl \
  libssl-dev \
  libreadline-dev \
  zlib1g-dev \
  libpq-dev \
  postgresql \
  postgresql-contrib \
  nodejs \
  npm \
  nginx \
  supervisord
```

#### 2. Ruby Installation (using rbenv)

```bash
# Install rbenv
curl -fsSL https://github.com/rbenv/rbenv-installer/raw/main/bin/rbenv-installer | bash

# Add to PATH
echo 'export PATH="$HOME/.rbenv/bin:$PATH"' >> ~/.bashrc
echo 'eval "$(rbenv init -)"' >> ~/.bashrc
source ~/.bashrc

# Install Ruby 3.3.4
rbenv install 3.3.4
rbenv global 3.3.4
ruby --version
```

#### 3. PostgreSQL Setup

```bash
# Start PostgreSQL
sudo systemctl start postgresql
sudo systemctl enable postgresql

# Create application database user
sudo sudo -u postgres createuser -d -P whofixesthis_user
sudo -u postgres createdb -O whofixesthis_user whofixesthis_production

# Or use psql directly:
# sudo -u postgres psql
# CREATE USER whofixesthis_user WITH PASSWORD 'secure_password' CREATEDB;
# CREATE DATABASE whofixesthis_production OWNER whofixesthis_user;
# \q
```

#### 4. Application Deployment

```bash
# Clone repository
cd /var/www
sudo git clone https://github.com/yourusername/whofixesthis.git
sudo chown -R $USER:$USER whofixesthis
cd whofixesthis

# Install dependencies
bundle install --deployment --without development test
npm ci

# Setup environment
cp .env.example .env.production
nano .env.production  # Edit with your settings

# Database setup
RAILS_ENV=production ./bin/rails db:create
RAILS_ENV=production ./bin/rails db:migrate
RAILS_ENV=production ./bin/rails db:seed

# Precompile assets
RAILS_ENV=production ./bin/rails assets:precompile
RAILS_ENV=production npm run build
RAILS_ENV=production npm run build:css
```

#### 5. Nginx Configuration

Create `/etc/nginx/sites-available/whofixesthis`:

```nginx
upstream whofixesthis {
  server 127.0.0.1:3000;
}

server {
  listen 80;
  server_name whofixesthis.ie www.whofixesthis.ie;

  client_max_body_size 50m;

  location ~ ^/assets/ {
    expires 1y;
    add_header Cache-Control "public, immutable";
  }

  location / {
    proxy_pass http://whofixesthis;
    proxy_http_version 1.1;
    proxy_set_header Upgrade $http_upgrade;
    proxy_set_header Connection 'upgrade';
    proxy_set_header Host $host;
    proxy_set_header X-Real-IP $remote_addr;
    proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
    proxy_set_header X-Forwarded-Proto $scheme;
    proxy_cache_bypass $http_upgrade;
  }
}
```

Enable the site:

```bash
sudo ln -s /etc/nginx/sites-available/whofixesthis /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

#### 6. Supervisord Configuration

Create `/etc/supervisor/conf.d/whofixesthis.conf`:

```ini
[program:whofixesthis]
process_name=%(program_name)s
directory=/var/www/whofixesthis
command=./bin/rails server -p 3000 -b 0.0.0.0
autostart=true
autorestart=true
user=www-data
environment=RAILS_ENV=production,PATH=/home/user/.rbenv/shims:/home/user/.rbenv/bin
stdout_logfile=/var/log/supervisor/whofixesthis.log
stderr_logfile=/var/log/supervisor/whofixesthis_error.log
```

Start the service:

```bash
sudo supervisorctl reread
sudo supervisorctl update
sudo supervisorctl start whofixesthis
```

#### 7. SSL/TLS (Let's Encrypt)

```bash
# Install certbot
sudo apt-get install certbot python3-certbot-nginx

# Get certificate
sudo certbot certonly --nginx -d whofixesthis.ie -d www.whofixesthis.ie

# Update nginx configuration with SSL
# (Certbot can do this automatically)
sudo certbot --nginx -d whofixesthis.ie -d www.whofixesthis.ie
```

#### 8. Environment Variables

Create `/var/www/whofixesthis/.env.production`:

```bash
RAILS_ENV=production
RAILS_MASTER_KEY=<your-master-key>
SECRET_KEY_BASE=<generated-key>
DATABASE_URL=postgresql://whofixesthis_user:password@localhost/whofixesthis_production
ADMIN_PASSWORD=<your-secure-admin-password>
```

Generate SECRET_KEY_BASE:

```bash
cd /var/www/whofixesthis
rails secret
```

### Production Monitoring

#### Log Files

```bash
# Application logs
tail -f /var/log/supervisor/whofixesthis.log

# Nginx logs
sudo tail -f /var/log/nginx/error.log
sudo tail -f /var/log/nginx/access.log

# PostgreSQL logs
sudo tail -f /var/log/postgresql/postgresql.log
```

#### Health Check Script

Create `/usr/local/bin/whofixesthis-health.sh`:

```bash
#!/bin/bash
curl -f http://localhost:3000/ > /dev/null 2>&1
if [ $? -ne 0 ]; then
  sudo supervisorctl restart whofixesthis
  echo "Restarted whofixesthis service" | mail -s "Alert: whofixesthis restarted" admin@example.com
fi
```

Add to crontab:

```bash
sudo crontab -e
# Add line: */5 * * * * /usr/local/bin/whofixesthis-health.sh
```

### Maintenance

#### Database Backups

```bash
# Daily backup script
sudo tee /usr/local/bin/backup-whofixesthis.sh > /dev/null <<'EOF'
#!/bin/bash
BACKUP_DIR="/backups/whofixesthis"
mkdir -p $BACKUP_DIR
pg_dump -U whofixesthis_user whofixesthis_production | gzip > $BACKUP_DIR/db_$(date +%Y%m%d_%H%M%S).sql.gz
find $BACKUP_DIR -mtime +7 -delete
EOF

sudo chmod +x /usr/local/bin/backup-whofixesthis.sh
```

#### Updates

```bash
cd /var/www/whofixesthis
git pull origin main

# Update gems
bundle install --deployment

# Update npm packages
npm ci

# Run migrations
RAILS_ENV=production ./bin/rails db:migrate

# Restart application
sudo supervisorctl restart whofixesthis
```

### Troubleshooting

#### Application won't start

```bash
# Check logs
sudo supervisorctl tail whofixesthis stderr
sudo tail -f /var/log/supervisor/whofixesthis_error.log

# Check database connectivity
RAILS_ENV=production ./bin/rails db:version

# Check permissions
ls -la /var/www/whofixesthis
```

#### High memory usage

```bash
# Monitor Ruby process
ps aux | grep rails

# Check database connections
sudo -u postgres psql -c "SELECT * FROM pg_stat_activity;"
```

#### Nginx connection errors

```bash
# Check nginx status
sudo nginx -t
sudo systemctl status nginx

# Check upstream
curl -I http://127.0.0.1:3000
```

### Performance Optimization

1. Enable caching:
```bash
# In config/environments/production.rb
config.action_controller.perform_caching = true
```

2. Configure CDN (CloudFlare, AWS CloudFront, etc.)

3. Database indexing:
```bash
RAILS_ENV=production ./bin/rails db:migrate
```

4. Minify assets (automatically done in production)

5. Enable gzip in nginx

### Security Checklist

- [ ] Change default admin password
- [ ] Enable HTTPS/SSL
- [ ] Set strong SECRET_KEY_BASE
- [ ] Enable firewall rules
- [ ] Configure rate limiting
- [ ] Set up monitoring/alerting
- [ ] Regular backups enabled
- [ ] Keep Ruby and gems updated
- [ ] Use environment variables for secrets
- [ ] Enable CSRF protection (default)

### Support

For issues:
1. Check logs in `/var/log/supervisor/`
2. Verify database connectivity
3. Check nginx status
4. Review Rails error pages in development
