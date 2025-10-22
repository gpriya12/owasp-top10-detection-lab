# 🧠 OWASP Top 10 Detection Lab

A hands-on security testing lab designed to **detect OWASP Top 10 vulnerabilities** using **OWASP Juice Shop**, **OWASP ZAP**, and **Docker**.  
This project demonstrates how to automate vulnerability scanning and generate compliance-ready security reports for web applications.

---

## 🧱 Architecture Overview

┌────────────────────────────┐
│ OWASP Juice Shop │ ← Intentionally vulnerable web app
│ (Docker container) │
└────────────┬───────────────┘
│
▼
┌────────────────────────────┐
│ OWASP ZAP (Zed Attack │ ← Scans the web app for OWASP Top 10 risks
│ Proxy) │
│ (Docker container) │
└────────────┬───────────────┘
│
▼
HTML & JSON Reports
(Stored in /reports)

---

## 🚀 Features

✅ Automated detection of OWASP Top 10 vulnerabilities  
✅ Full Docker-based setup (no manual installs)  
✅ HTML and JSON vulnerability reports generated via OWASP ZAP  
✅ Compatible with CI/CD pipelines (e.g., GitHub Actions, Jenkins)  
✅ Perfect for **cybersecurity portfolio projects** or **DevSecOps demos**

---

## 🧩 Prerequisites

- [Docker](https://www.docker.com/get-started)  
- [Git](https://git-scm.com/)  
- macOS / Windows / Linux

---

## ⚙️ Setup Instructions

### 1️⃣ Clone the Repository
```bash
git clone https://github.com/<your-username>/owasp-top10-detection-lab.git
cd owasp-top10-detection-lab
2️⃣ Start the Vulnerable Web App
docker compose up -d
This launches OWASP Juice Shop on http://localhost:3000
You can verify it’s running:

docker ps
3️⃣ Run OWASP ZAP Scan
./zap/run_zap_scan.sh http://juice-shop:3000 reports
ZAP will:
Crawl and analyze the target
Detect OWASP Top 10 issues
Generate detailed HTML & JSON reports in /reports
📊 Sample Output
After the scan completes:
ls reports
Example output:
zap-baseline-20251022.html
zap-baseline-20251022.json
Open the HTML file in your browser:
open reports/zap-baseline-20251022.html
🔎 Example Vulnerabilities Detected
OWASP Category	Example Finding	Description
A01: Broken Access Control	Directory listing exposed	Access to restricted paths possible
A03: Injection	Reflected XSS	User input not sanitized
A05: Security Misconfiguration	X-Frame-Options header missing	Clickjacking risk
A07: Identification & Auth Failures	Insecure session cookie	Weak authentication control
A08: Software & Data Integrity Failures	Information leakage via headers	Version disclosure
🧰 Project Structure
owasp-top10-detection-lab/
│
├── docker-compose.yml           # Launches Juice Shop
├── zap/
│   └── run_zap_scan.sh          # Script to run OWASP ZAP scans
├── reports/                     # Generated ZAP scan reports
└── README.md                    # Project documentation
🤖 (Optional) Automate ZAP Scan with GitHub Actions
Create a file at .github/workflows/zap-scan.yml:
name: OWASP ZAP Scan

on:
  push:
    branches: [ main ]
  pull_request:

jobs:
  zap-scan:
    runs-on: ubuntu-latest
    steps:
      - name: Checkout code
        uses: actions/checkout@v3

      - name: Set up Docker
        uses: docker/setup-buildx-action@v3

      - name: Start Juice Shop
        run: docker compose up -d

      - name: Run OWASP ZAP baseline scan
        run: |
          mkdir -p reports
          docker run --rm \
            --network host \
            -v $(pwd)/reports:/zap/wrk \
            ghcr.io/zaproxy/zaproxy:stable \
            zap-baseline.py -t http://localhost:3000 \
            -r zap-report.html -J zap-report.json -I

      - name: Upload scan results
        uses: actions/upload-artifact@v3
        with:
          name: zap-scan-reports
          path: reports/
💡 Every time you push or open a Pull Request, this workflow will run a ZAP scan automatically.
📘 Learning Outcomes
By building this project, you’ll learn to:
Deploy and test vulnerable web apps safely in Docker
Use OWASP ZAP for automated DAST scanning
Interpret OWASP Top 10 vulnerability reports
Integrate security scans into CI/CD pipelines
Communicate security findings with visual reports
🏆 Ideal for
Cybersecurity analysts / engineers
Application security (AppSec) professionals
DevSecOps learners
Anyone preparing for interviews or portfolios
📜 References
OWASP Juice Shop
OWASP ZAP
OWASP Top 10 2021
Docker Documentation
Author: Shanmugapriya Palaniappan
GitHub: gpriya12

