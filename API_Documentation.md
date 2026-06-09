# API Documentation

## Base URL
```
http://localhost:5000/api
```

## Authentication
All endpoints require API key (except health check):
```
Authorization: Bearer YOUR_API_KEY
```

## Endpoints

### 1. Health Check
```
GET /health
```
**Response:**
```json
{
  "status": "healthy",
  "timestamp": "2026-05-10T15:28:39Z",
  "version": "1.0.0"
}
```

### 2. Single Claim Prediction
```
POST /predict
Content-Type: application/json
```

**Request:**
```json
{
  "claim_amount": 5000.0,
  "provider_id": "P001",
  "diagnosis_code": "E11.9",
  "patient_age": 45,
  "previous_claims": 3,
  "procedure_code": "99213",
  "days_since_policy": 15
}
```

**Response:**
```json
{
  "prediction": "fraud",
  "confidence": 0.92,
  "risk_level": "high",
  "probability": 0.92,
  "features_importance": {
    "days_since_policy": 0.153,
    "claim_amount_zscore": 0.128,
    "provider_fraud_rate": 0.114
  },
  "timestamp": "2026-05-10T15:28:39Z"
}
```

**Response Codes:**
- `200` - Success
- `400` - Invalid input
- `401` - Unauthorized
- `500` - Server error

### 3. Batch Prediction
```
POST /batch-predict
Content-Type: multipart/form-data
```

**Request:**
- File: CSV with columns [claim_amount, provider_id, diagnosis_code, patient_age, previous_claims, procedure_code, days_since_policy]

**Response:**
```json
{
  "total_claims": 100,
  "processed": 100,
  "fraud_detected": 18,
  "legitimate": 82,
  "confidence_stats": {
    "mean": 0.89,
    "min": 0.62,
    "max": 0.98
  },
  "results": [
    {
      "claim_id": 1,
      "prediction": "legitimate",
      "confidence": 0.95
    }
  ],
  "execution_time": "2.34s"
}
```

### 4. Model Metrics
```
GET /metrics
```

**Response:**
```json
{
  "model_name": "XGBoost",
  "version": "1.0.0",
  "accuracy": 0.94,
  "precision": 0.92,
  "recall": 0.91,
  "f1_score": 0.91,
  "roc_auc": 0.94,
  "confusion_matrix": {
    "true_positives": 910,
    "false_positives": 80,
    "true_negatives": 1420,
    "false_negatives": 90
  },
  "deployment_date": "2026-05-10T10:00:00Z",
  "last_retrain": "2026-05-10T10:00:00Z"
}
```

### 5. Feature Importance
```
GET /features/importance
```

**Response:**
```json
{
  "total_features": 61,
  "importance": [
    {
      "feature": "days_since_policy_start",
      "importance": 0.153,
      "rank": 1
    },
    {
      "feature": "claim_amount_zscore",
      "importance": 0.128,
      "rank": 2
    }
  ]
}
```

### 6. Model Performance History
```
GET /metrics/history?days=30
```

**Response:**
```json
{
  "period": "30 days",
  "models_evaluated": 3,
  "current_model": "XGBoost",
  "history": [
    {
      "date": "2026-05-10",
      "accuracy": 0.94,
      "precision": 0.92,
      "recall": 0.91
    }
  ]
}
```

## Error Responses

### 400 Bad Request
```json
{
  "error": "Invalid input",
  "message": "claim_amount must be a positive number",
  "code": "INVALID_INPUT"
}
```

### 401 Unauthorized
```json
{
  "error": "Unauthorized",
  "message": "Invalid or missing API key",
  "code": "UNAUTHORIZED"
}
```

### 500 Server Error
```json
{
  "error": "Internal server error",
  "message": "Model inference failed",
  "code": "SERVER_ERROR",
  "timestamp": "2026-05-10T15:28:39Z"
}
```

## Rate Limiting

- **Single Predictions**: 100 requests/minute per API key
- **Batch Predictions**: 10 requests/minute per API key
- **Metrics Endpoints**: 60 requests/minute per API key

## Examples

### Using cURL
```bash
# Single prediction
curl -X POST http://localhost:5000/api/predict \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "claim_amount": 5000,
    "provider_id": "P001",
    "diagnosis_code": "E11.9",
    "patient_age": 45,
    "previous_claims": 3
  }'
```

### Using Python
```python
import requests

url = "http://localhost:5000/api/predict"
headers = {"Authorization": "Bearer YOUR_API_KEY"}
data = {
    "claim_amount": 5000,
    "provider_id": "P001",
    "diagnosis_code": "E11.9",
    "patient_age": 45,
    "previous_claims": 3
}

response = requests.post(url, json=data, headers=headers)
print(response.json())
```

### Using JavaScript/Node.js
```javascript
const apiKey = 'YOUR_API_KEY';
const data = {
  claim_amount: 5000,
  provider_id: 'P001',
  diagnosis_code: 'E11.9',
  patient_age: 45,
  previous_claims: 3
};

const response = await fetch('http://localhost:5000/api/predict', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Authorization': `Bearer ${apiKey}`
  },
  body: JSON.stringify(data)
});

const result = await response.json();
console.log(result);
```

## Pagination

For list endpoints:
```
GET /endpoint?page=1&limit=20&sort=created_at&order=desc
```

## Versioning

Current API Version: **v1**

Future versions will be available at:
```
/api/v2/...
```

Older versions remain supported for 6 months.
