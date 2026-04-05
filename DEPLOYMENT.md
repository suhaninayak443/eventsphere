# EventSphere Deployment Guide

## Prerequisites
- Docker & Docker Compose
- PostgreSQL 15+
- Redis 7+
- Node.js 18+
- Python 3.11+

## Local Development

### Using Docker Compose (Recommended)
```bash
# Start all services
docker-compose up --build

# Backend: http://localhost:8000
# Frontend: http://localhost:3000
# PostgreSQL: localhost:5432
# Redis: localhost:6379
```

### Manual Setup

#### Backend
```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
# Edit .env with your configuration
python init_db.py
uvicorn app.main:app --reload
```

#### Frontend
```bash
cd frontend
npm install
npm run dev
```

## Production Deployment

### Environment Variables
Create `.env` file in backend:
```env
DATABASE_URL=postgresql://user:pass@host:5432/db
REDIS_URL=redis://host:6379
JWT_SECRET=your-super-secret-key
STRIPE_SECRET_KEY=sk_live_your_key
AWS_ACCESS_KEY_ID=your_key
AWS_SECRET_ACCESS_KEY=your_secret
AWS_BUCKET_NAME=your-bucket
```

### AWS Deployment

#### 1. Database (RDS)
- Create PostgreSQL RDS instance
- Update DATABASE_URL in .env

#### 2. Cache (ElastiCache)
- Create Redis ElastiCache cluster
- Update REDIS_URL in .env

#### 3. Storage (S3)
- Create S3 bucket for media uploads
- Configure CORS and public access
- Update AWS credentials in .env

#### 4. Backend (ECS/EC2)
```bash
# Build Docker image
docker build -t eventsphere-backend ./backend

# Push to ECR
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin <account>.dkr.ecr.us-east-1.amazonaws.com
docker tag eventsphere-backend:latest <account>.dkr.ecr.us-east-1.amazonaws.com/eventsphere-backend:latest
docker push <account>.dkr.ecr.us-east-1.amazonaws.com/eventsphere-backend:latest

# Deploy to ECS
aws ecs update-service --cluster eventsphere --service backend --force-new-deployment
```

#### 5. Frontend (S3 + CloudFront)
```bash
cd frontend
npm run build

# Upload to S3
aws s3 sync dist/ s3://your-bucket-name/

# Invalidate CloudFront cache
aws cloudfront create-invalidation --distribution-id YOUR_DIST_ID --paths "/*"
```

### DigitalOcean Deployment

#### 1. Create Droplet
- Ubuntu 22.04
- 2GB RAM minimum
- Install Docker

#### 2. Setup
```bash
# SSH into droplet
ssh root@your-droplet-ip

# Clone repository
git clone https://github.com/yourusername/eventsphere.git
cd eventsphere

# Configure environment
cp backend/.env.example backend/.env
nano backend/.env

# Start services
docker-compose up -d
```

#### 3. Configure Nginx
```nginx
server {
    listen 80;
    server_name yourdomain.com;

    location /api {
        proxy_pass http://localhost:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

#### 4. SSL Certificate
```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot --nginx -d yourdomain.com
```

### Heroku Deployment

#### Backend
```bash
cd backend
heroku create eventsphere-api
heroku addons:create heroku-postgresql:hobby-dev
heroku addons:create heroku-redis:hobby-dev
heroku config:set JWT_SECRET=your-secret
git push heroku main
```

#### Frontend
```bash
cd frontend
# Update API URL in .env
heroku create eventsphere-web
heroku buildpacks:set heroku/nodejs
git push heroku main
```

## Monitoring & Logging

### Application Logs
```bash
# Docker logs
docker-compose logs -f backend
docker-compose logs -f frontend

# Production logs
tail -f /var/log/eventsphere/app.log
```

### Health Checks
```bash
# Backend health
curl http://localhost:8000/health

# Database connection
docker-compose exec postgres psql -U eventsphere -d eventsphere_db -c "SELECT 1;"
```

## Scaling

### Horizontal Scaling
- Use load balancer (AWS ALB, Nginx)
- Run multiple backend instances
- Use Redis for session management

### Database Scaling
- Enable read replicas
- Implement connection pooling
- Use database indexes

### Caching Strategy
- Cache service listings in Redis
- Implement CDN for static assets
- Use browser caching headers

## Backup & Recovery

### Database Backup
```bash
# Backup
docker-compose exec postgres pg_dump -U eventsphere eventsphere_db > backup.sql

# Restore
docker-compose exec -T postgres psql -U eventsphere eventsphere_db < backup.sql
```

### Automated Backups
```bash
# Add to crontab
0 2 * * * /path/to/backup-script.sh
```

## Security Checklist
- [ ] Change default JWT_SECRET
- [ ] Enable HTTPS/SSL
- [ ] Configure CORS properly
- [ ] Set up firewall rules
- [ ] Enable rate limiting
- [ ] Regular security updates
- [ ] Database encryption at rest
- [ ] Secure API keys in environment variables
- [ ] Enable audit logging
- [ ] Implement input validation
