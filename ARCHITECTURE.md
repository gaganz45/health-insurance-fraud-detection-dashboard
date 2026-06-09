# System Architecture Documentation

## High-Level Overview

Presentation Layer (Next.js/React) 
    ↓ HTTPS/REST
API Gateway Layer (FastAPI)
    ↓
Business Logic Layer (Validation, Feature Engineering)
    ↓
ML Engine (XGBoost + Backup Models)
    ↓
Data & Artifact Layer (PostgreSQL + Model Files)

## Component Details

### Frontend Layer (Next.js/React)
- Dashboard with KPI cards
- Single prediction form
- Batch upload interface
- Analytics visualizations
- Performance metrics display

### API Gateway (FastAPI)
- POST /api/predict (single prediction)
- POST /api/batch-predict (batch processing)
- GET /api/metrics (model performance)
- GET /api/analytics (analytics data)
- GET /api/health (health check)

### ML Engine
- Primary: XGBoost (94% accuracy, 12ms inference)
- Backup: Random Forest (92% accuracy)
- Baseline: Logistic Regression (86% accuracy)
- Features: 61 after engineering

### Data Layer
- PostgreSQL database
- Model artifacts (joblib files)
- Cache layer (optional Redis)
- Audit logging

## Deployment

Frontend: Vercel (serverless)
Backend: AWS Lambda (serverless)
Database: AWS RDS PostgreSQL
Models: AWS S3 storage

## Performance Targets

Single Prediction: <50ms (Actual: 12ms)
Batch 1000: <10s (Actual: 8.2s)
Throughput: 100+ pred/sec (Actual: 120+)
Uptime: 99.9%
