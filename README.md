# Swynex DevOps Internship – Task 04

## Validate Deployment and Rollback

### Project Overview

This project demonstrates a simulated deployment pipeline with automated validation and rollback using PowerShell and Python.

The deployment process attempts to deploy Version 2. If validation fails, the script automatically restores the stable Version 1 release.

All data used in this project is synthetic practice data. No production systems or real customer data were accessed.

### Technologies Used

- PowerShell
- Python 3
- CSV
- Git and GitHub
- Visual Studio Code

### Project Structure

```text
swynex-devops-task-04/
├── data/
│   ├── original/
│   └── working/
├── deployment/
│   └── active-output.csv
├── releases/
│   ├── version-1/
│   └── version-2/
├── scripts/
│   ├── validate_csv.py
│   └── deploy-and-rollback.ps1
├── tests/
│   ├── inputs/
│   │   ├── normal.csv
│   │   ├── empty.csv
│   │   └── invalid.csv
│   └── validation-template.csv
├── logs/
│   └── deployment-rollback.log
└── evidence/
```

### Deployment Workflow

1. Start with the stable Version 1 dataset.
2. Prepare Version 2 with an intentionally invalid negative duration value.
3. Copy Version 2 into the active deployment location.
4. Execute Python CSV validation.
5. Detect validation failure.
6. Automatically roll back to Version 1.
7. Validate the restored Version 1 deployment.
8. Record deployment and rollback events in the log file.

### Validation Test Results

| Test ID | Test Case | Expected | Actual | Result |
|---|---|---|---|---|
| T01 | Normal CSV (24 records) | PASS | PASS | PASS |
| T02 | Empty CSV | FAIL | FAIL | PASS |
| T03 | Negative duration | FAIL | FAIL | PASS |

### Rollback Verification

Version 2 failed validation because `duration_seconds` contained a negative value.

The deployment script automatically restored Version 1.

The restored active file and Version 1 release were compared using SHA-256 hashes. Both hashes matched:

```text
355074ED67DBAC320EE1608834D1D57F21EA0744FCCE98F3858BBAA3AF6535B5
```

This confirmed that the active deployment file exactly matched Version 1 at the time of verification.

### How to Run

Run the deployment and rollback simulation:

```powershell
.\scripts\deploy-and-rollback.ps1
```

Run normal CSV validation:

```powershell
$env:INPUT_FILE = ".\tests\inputs\normal.csv"
python .\scripts\validate_csv.py
```

Run empty CSV validation:

```powershell
$env:INPUT_FILE = ".\tests\inputs\empty.csv"
python .\scripts\validate_csv.py
```

Run invalid CSV validation:

```powershell
$env:INPUT_FILE = ".\tests\inputs\invalid.csv"
python .\scripts\validate_csv.py
```

### Logs and Evidence

- `logs/deployment-rollback.log` contains deployment and rollback history.
- `tests/validation-template.csv` contains the three validation test results.
- `evidence/` contains screenshots of validation, deployment rollback, integrity verification, and the test report.

### Assumptions and Limitations

- This is a local deployment simulation, not a production deployment.
- Version 2 was intentionally modified to demonstrate validation failure.
- Version 1 represents the stable release.
- The workflow uses local files rather than cloud infrastructure.
- Rollback verification uses file hashes to confirm content integrity.
- The project does not implement a real load balancer, application server, or production release-management system.

### Learning Outcomes

- Implemented a simulated deployment workflow.
- Used Python validation in a PowerShell automation script.
- Tested valid and invalid CSV inputs.
- Implemented automatic rollback after deployment failure.
- Verified deployment integrity using SHA-256 hashes.
- Maintained deployment logs and test evidence.

**Project:** Swynex DevOps Internship – Task 04  
**Task:** Validate Deployment and Rollback