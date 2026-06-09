# User Manual - Fraud Detection Dashboard

## Getting Started

### Login
1. Navigate to dashboard homepage
2. Enter credentials
3. Click "Login"
4. You'll be redirected to the main dashboard

### Dashboard Overview

The main dashboard displays:
- **Model Accuracy**: Current model performance (94%)
- **Fraud Detection Rate**: Percentage of fraud caught (91%)
- **False Alarm Rate**: False positive percentage (8%)
- **Recent Predictions**: Last 10 predictions made
- **Trend Charts**: Fraud trends over time

## Single Claim Prediction

### Step 1: Navigate to Prediction Tab
Click "Predict" in the sidebar menu

### Step 2: Enter Claim Details
Fill in the following fields:
- **Claim Amount**: Dollar amount of the claim (e.g., 5000)
- **Provider ID**: Healthcare provider identifier (e.g., P001)
- **Diagnosis Code**: ICD-10 code (e.g., E11.9 for Type 2 Diabetes)
- **Patient Age**: Age of patient in years (e.g., 45)
- **Previous Claims**: Number of prior claims (e.g., 3)
- **Procedure Code**: CPT code if applicable (optional)
- **Days Since Policy**: Days since policy issued (e.g., 15)

### Step 3: Submit Prediction
Click "Predict" button

### Step 4: Review Results

The system returns:
- **Prediction**: "Fraud" or "Legitimate"
- **Confidence Score**: 0-100% confidence in prediction
- **Risk Level**: Low / Medium / High
- **Key Factors**: Top features influencing the decision
- **Recommendation**: Suggested action

**Red flags** (Risk indicators):
- Confidence > 85% = HIGH risk
- Confidence 60-85% = MEDIUM risk
- Confidence < 60% = LOW risk

### Step 5: Take Action
- **HIGH Risk**: Flag for manual review
- **MEDIUM Risk**: Escalate for investigation
- **LOW Risk**: Approve claim

## Batch Upload

### Step 1: Navigate to Batch Tab
Click "Batch Upload" in the sidebar

### Step 2: Prepare CSV File

Create CSV with headers:
```
claim_amount,provider_id,diagnosis_code,patient_age,previous_claims,procedure_code,days_since_policy
5000,P001,E11.9,45,3,99213,15
4500,P002,I10,62,8,99214,25
```

### Step 3: Upload File
- Click "Choose File" button
- Select your CSV file
- Maximum file size: 10MB
- Expected format: CSV with proper headers

### Step 4: Monitor Progress
- Progress bar shows upload status
- Estimated time displayed
- Real-time processing updates

### Step 5: Download Results

Once complete:
- Click "Download Results"
- File includes original data + predictions
- Columns added: prediction, confidence, risk_level

### Step 6: Analyze Summary
- Total claims processed
- Fraud detected count
- Legitimate claims count
- Average confidence score

## Analytics Dashboard

### Fraud by Provider
Shows fraud rates for each provider:
- **X-axis**: Provider ID
- **Y-axis**: Fraud rate percentage
- **Interpretation**: Higher bars = riskier providers
- **Action**: Review high-risk providers' claims more carefully

### Fraud by Diagnosis
Displays fraud distribution by diagnosis code:
- **Chart Type**: Pie chart
- **Interpretation**: Larger slices = more fraud
- **Use Case**: Identify high-risk diagnosis codes

### Temporal Trends
Line chart showing fraud over time:
- **X-axis**: Date/Month
- **Y-axis**: Fraud count
- **Interpretation**: Trends and seasonal patterns
- **Action**: Investigate sudden spikes

### Amount Distribution
Histogram of claim amounts:
- **X-axis**: Claim amount ranges
- **Y-axis**: Frequency
- **Fraud overlay**: Color-coded fraud vs legitimate

## Model Performance Dashboard

### Confusion Matrix
Visual table showing:
- **True Positives**: Correctly identified frauds (910)
- **False Positives**: Legitimate flagged as fraud (80)
- **True Negatives**: Correctly identified legitimate (1,420)
- **False Negatives**: Missed frauds (90)

### ROC Curve
Shows model's ability to distinguish fraud:
- **Closer to top-left**: Better performance
- **AUC Score**: 0.94 = Excellent
- **Interpretation**: Model reliably separates fraud from legitimate

### Feature Importance
Bar chart of most impactful features:
1. Days Since Policy Start (15.3%)
2. Claim Amount Z-Score (12.8%)
3. Provider Fraud Rate (11.4%)
4. And more...

**Use**: Understand which factors drive fraud decisions

### Performance Metrics
- **Accuracy**: 94% - Overall correctness
- **Precision**: 92% - Reliability of fraud alerts
- **Recall**: 91% - Ability to catch fraud
- **F1 Score**: 0.91 - Balance of precision & recall

## Key Features

### Real-time Prediction
- Predictions in under 50ms
- Instant confidence scores
- Immediate risk assessment

### Batch Processing
- Upload multiple claims at once
- Process 1000 claims in ~8 seconds
- Download complete results

### Explainability
- See which features influenced decision
- Understand the "why" behind predictions
- Build trust in the system

### Performance Monitoring
- Track model accuracy over time
- Monitor system health
- Alert on performance degradation

## Best Practices

### For Claims Reviewers
1. **Trust but Verify**: Use HIGH confidence as strong indicator but do manual review
2. **Context Matters**: Consider claim history and provider reputation
3. **False Positives**: Some legitimate high-value claims will be flagged
4. **Feedback**: Mark misclassifications to help improve system

### For Administrators
1. **Regular Reviews**: Check analytics weekly
2. **Monitor Trends**: Watch for fraud patterns
3. **Thresholds**: Adjust risk thresholds as needed
4. **Updates**: System automatically retrains monthly

### For Investigators
1. **Focus on HIGH Risk**: Prioritize high-confidence fraud predictions
2. **Batch Download**: Use batch upload for large-scale analysis
3. **Trends**: Look at temporal and provider analytics
4. **Export Data**: Download results for further analysis

## Troubleshooting

### Prediction Returns Error
- Verify all fields are filled
- Check format of diagnosis codes
- Ensure numbers are positive

### Batch Upload Fails
- Verify CSV format matches template
- Check file size <10MB
- Ensure no special characters in headers

### Dashboard Slow
- Clear browser cache
- Try different browser
- Check internet connection

### Can't Download Results
- Try different browser
- Check popup blocker settings
- Verify file download location

## FAQ

**Q: How accurate is the model?**
A: 94% overall accuracy with 92% precision and 91% recall.

**Q: Can I export data?**
A: Yes, batch results can be downloaded as CSV. Individual predictions can be copied.

**Q: How often is the model updated?**
A: Monthly automatic retraining. Manual retraining available on request.

**Q: What if I disagree with a prediction?**
A: Mark it as feedback. Your input helps improve the model.

**Q: Can I adjust sensitivity?**
A: Yes, risk thresholds can be customized by administrators.

**Q: Is data encrypted?**
A: Yes, all data transmitted via HTTPS and encrypted at rest.

**Q: How long are records kept?**
A: 2 years by default, configurable per policy.
