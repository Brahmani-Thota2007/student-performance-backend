# Student Performance API - Deployment Guide

## Quick Deployment with Railway (Recommended - Free Tier Available)

Railway is the easiest and most cost-effective option for deploying Spring Boot applications.

### Step 1: Prepare Your Code
```bash
# Initialize git (if not already done)
git init

# Add all files
git add .

# Commit
git commit -m "Initial commit - ready for deployment"
```

### Step 2: Push to GitHub
1. Create a repository on GitHub
2. Push your code to GitHub:
```bash
git remote add origin https://github.com/yourusername/student-performance.git
git branch -M main
git push -u origin main
```

### Step 3: Deploy to Railway
1. Visit https://railway.app
2. Click "Start a New Project"
3. Select "Deploy from GitHub"
4. Authorize and select your `student-performance` repository
5. Railway will automatically detect Maven project and build it
6. Add MySQL plugin:
   - Click "Add Plugin" → Select "MySQL"
   - Railway will automatically inject DATABASE_URL
7. Set additional environment variables:
   - If MySQL isn't auto-configured, set:
     - `DATABASE_URL`: MySQL connection string
     - `DATABASE_USER`: database user
     - `DATABASE_PASSWORD`: database password
8. Click "Deploy"
9. Get your deployment URL from Railway dashboard

**Result**: Your API will be live at: `https://[project-name].railway.app`

---

## Alternative: Deploy to Render (Free Tier Available)

### Step 1: Create Render Account
Visit https://render.com and create a free account

### Step 2: Deploy Web Service
1. Click "New" → "Web Service"
2. Connect your GitHub repository
3. Configure:
   - **Name**: student-performance
   - **Environment**: Docker
   - **Build Command**: Leave default (auto-detected from Dockerfile)
   - **Start Command**: Leave default
4. Add MySQL:
   - Create a new PostgreSQL database OR
   - Use an external MySQL service
5. Set Environment Variables:
   - Add database connection details
6. Click "Create Web Service"

**Result**: Your API will be live at: `https://student-performance-[random].onrender.com`

---

## Alternative: Deploy to Heroku (Paid - $5/month)

Heroku is phasing out free tier, but if you have credits:

```bash
# Install Heroku CLI
# Then:
heroku login
heroku create student-performance-app
heroku addons:create cleardb:ignite
git push heroku main
```

---

## Local Testing with Docker

Before deploying, test locally with Docker Compose:

```bash
# Start services
docker-compose up -d

# Check logs
docker-compose logs -f app

# Stop services
docker-compose down
```

Access API at: http://localhost:8080

---

## Database Setup for Cloud

The application uses environment variables for database connection:

```
DATABASE_URL=jdbc:mysql://[host]:[port]/[database]
DATABASE_USER=username
DATABASE_PASSWORD=password
```

**For Railway**: Add MySQL plugin - it auto-configures everything
**For Render**: Add database or connect to external MySQL service
**For external MySQL**:
- Use Aiven.io (free MySQL tier)
- Use PlanetScale (MySQL-compatible, free tier)
- Use AWS RDS free tier

---

## API Testing

Once deployed, test your API:

```bash
# Get all students
curl https://your-app.railway.app/student/all

# Add a student
curl -X POST https://your-app.railway.app/student/add \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
```

---

## Monitoring & Logs

### Railway
- Click on your project
- Select "Deployments" tab
- View logs in real-time

### Render
- Click on your service
- Select "Logs" tab
- View deployment and application logs

---

## Common Issues & Solutions

### Issue: Database Connection Errors
**Solution**: Verify DATABASE_URL, DATABASE_USER, DATABASE_PASSWORD match your database setup

### Issue: Port Conflicts
**Solution**: Railway and Render automatically assign PORT variable. Our app reads from `$PORT` environment variable.

### Issue: Application Not Starting
**Solution**: Check logs - usually missing database credentials or wrong connection string

### Issue: CORS Errors on Frontend
**Solution**: CORS is already enabled in application.properties for all origins. If issues persist, check frontend URL.

---

## Scaling & Production Readiness

For production:
1. Change `spring.jpa.hibernate.ddl-auto=update` to `validate`
2. Add proper error handling in controllers
3. Add authentication (Spring Security)
4. Use HTTPS (auto-enabled on Railway/Render)
5. Enable query logging only in development
6. Set up backup strategy for database

---

## Next Steps

1. Push code to GitHub
2. Choose deployment platform (Railway recommended)
3. Connect repository and deploy
4. Get live URL from deployment dashboard
5. Test API endpoints
6. (Optional) Add frontend and connect to API

---

## Support

For deployment issues:
- Railway Support: https://docs.railway.app
- Render Docs: https://render.com/docs
- Spring Boot Docs: https://spring.io/projects/spring-boot

