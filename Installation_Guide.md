# Installation & Setup Guide

## Prerequisites
- Python 3.8 or higher
- Node.js 16 or higher
- PostgreSQL 13+
- Git
- Virtual Environment support (venv)

## Backend Setup

### Step 1: Clone Repository
```bash
git clone https://github.com/your-username/fraud-detection.git
cd fraud-detection/backend
```

### Step 2: Create Virtual Environment
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

### Step 3: Install Dependencies
```bash
pip install -r requirements.txt
```

### Step 4: Configure Environment
```bash
cp .env.example .env
# Edit .env with your configuration:
# DATABASE_URL=postgresql://user:password@localhost:5432/fraud_db
# FLASK_ENV=development
# API_PORT=5000
```

### Step 5: Database Setup
```bash
python manage.py init_db
python manage.py seed_db  # Optional: load sample data
```

### Step 6: Run Backend Server
```bash
python main.py
# Server running on http://localhost:5000
```

## Frontend Setup

### Step 1: Navigate to Frontend Directory
```bash
cd ../frontend
```

### Step 2: Install Dependencies
```bash
npm install
```

### Step 3: Configure Environment
```bash
cp .env.example .env.local
# Edit .env.local:
# NEXT_PUBLIC_API_URL=http://localhost:5000
# NEXT_PUBLIC_APP_NAME=Fraud Detection System
```

### Step 4: Run Development Server
```bash
npm run dev
# Access at http://localhost:3000
```

### Step 5: Build for Production (Optional)
```bash
npm run build
npm start
```

## Database Setup (PostgreSQL)

### Windows/Mac
```bash
# Install PostgreSQL from https://www.postgresql.org/download/

# Create database
createdb fraud_db

# Connect and create tables
psql fraud_db < database/schema.sql
```

### Linux
```bash
sudo apt-get install postgresql postgresql-contrib
sudo -u postgres createdb fraud_db
sudo -u postgres psql fraud_db < database/schema.sql
```

## Docker Setup (Alternative)

### Using Docker Compose
```bash
docker-compose up -d
```

This will start:
- PostgreSQL database
- Backend API
- Frontend application

All services accessible after ~30 seconds.

## Verification

### Backend Health Check
```bash
curl http://localhost:5000/api/health
# Response: {"status": "healthy", "timestamp": "..."}
```

### Frontend Check
Open browser: http://localhost:3000
Should see login/dashboard page

### Database Check
```bash
python -m pytest tests/test_db.py -v
```

## Testing

### Run Unit Tests
```bash
cd backend
pytest tests/ -v
```

### Generate Coverage Report
```bash
pytest tests/ --cov=app --cov-report=html
# Open htmlcov/index.html in browser
```

### Run Performance Tests
```bash
pytest tests/test_performance.py -v
```

## Troubleshooting

### Port Already in Use
```bash
# Find process on port 5000
lsof -i :5000
# Kill process
kill -9 <PID>
```

### Database Connection Error
- Check PostgreSQL is running
- Verify DATABASE_URL in .env
- Check credentials and permissions

### Module Not Found Error
```bash
# Reinstall dependencies
rm -rf venv
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### Frontend Won't Load
- Clear browser cache
- Check API_URL in .env.local
- Verify backend is running

## First Time Usage

1. Start backend server
2. Start frontend server
3. Navigate to http://localhost:3000
4. Login with test credentials (if seeded)
5. Go to "Predict" tab to try a single prediction
6. Go to "Batch Upload" to test batch processing
7. Explore "Analytics" for visualizations

## Deployment

### Frontend (Vercel)
```bash
npm install -g vercel
vercel
# Follow prompts, connect to GitHub
```

### Backend (AWS Lambda)
```bash
serverless deploy
```

See `DEPLOYMENT.md` for detailed cloud deployment guide.
