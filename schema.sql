-- Claims Table
CREATE TABLE IF NOT EXISTS claims (
    claim_id SERIAL PRIMARY KEY,
    provider_id VARCHAR(50) NOT NULL,
    patient_id VARCHAR(50) NOT NULL,
    claim_amount DECIMAL(10, 2) NOT NULL,
    claim_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    diagnosis_code VARCHAR(20),
    procedure_code VARCHAR(20),
    is_fraud BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Predictions Table
CREATE TABLE IF NOT EXISTS predictions (
    prediction_id SERIAL PRIMARY KEY,
    claim_id INTEGER REFERENCES claims(claim_id),
    prediction VARCHAR(20) NOT NULL,
    confidence DECIMAL(3, 2),
    risk_level VARCHAR(20),
    predicted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actual_label BOOLEAN,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Model Metadata Table
CREATE TABLE IF NOT EXISTS model_metadata (
    model_id SERIAL PRIMARY KEY,
    model_name VARCHAR(50) NOT NULL,
    version VARCHAR(20),
    accuracy DECIMAL(3, 2),
    precision DECIMAL(3, 2),
    recall DECIMAL(3, 2),
    f1_score DECIMAL(3, 2),
    roc_auc DECIMAL(3, 2),
    deployed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create Indexes
CREATE INDEX idx_provider_id ON claims(provider_id);
CREATE INDEX idx_patient_id ON claims(patient_id);
CREATE INDEX idx_claim_date ON claims(claim_date);
CREATE INDEX idx_is_fraud ON claims(is_fraud);
