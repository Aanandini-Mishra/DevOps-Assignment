# DevOps Assignment – Full Stack Deployment using Terraform & Docker

## 📌 Project Overview

This project demonstrates a complete DevOps workflow for deploying a full-stack application consisting of:

- FastAPI backend
- Next.js frontend
- Terraform infrastructure provisioning
- Docker containerization
- Docker Compose orchestration
- AWS EC2 cloud deployment

The objective of this project was to provision infrastructure using Infrastructure as Code (IaC), deploy the application to AWS, containerize it, and ensure reproducible deployment.

---

# 🛠️ Tech Stack & Why It Was Used

| Tool | Purpose | Why Used |
|------|----------|----------|
| Terraform | Infrastructure as Code | Automates AWS resource provisioning |
| AWS EC2 | Cloud Compute | Hosts the application in the cloud |
| FastAPI | Backend Framework | Lightweight and high-performance API |
| Next.js | Frontend Framework | React-based production-ready frontend |
| Docker | Containerization | Ensures environment consistency |
| Docker Compose | Multi-container orchestration | Manages frontend & backend together |
| Git & GitHub | Version Control | Tracks changes and collaboration |

---

# 📂 Project Structure

```
.
├── backend/
│   ├── app/
│   │   └── main.py
│   ├── requirements.txt
│   └── Dockerfile
│
├── frontend/
│   ├── pages/
│   ├── package.json
│   └── Dockerfile
│
├── DevOps-Assignment-Terraform/
│   ├── modules/
│   ├── environments/
│
├── docker-compose.yml
├── README.md
└── .gitignore
```

---

# 🚀 Infrastructure Provisioning using Terraform

Terraform was used to provision AWS infrastructure using a modular structure.

## Terraform Structure

```
DevOps-Assignment-Terraform/
├── modules/
├── environments/
│   └── dev/
```

## Commands Used

Initialize Terraform:

```bash
terraform init
```

Preview changes:

```bash
terraform plan
```

Apply infrastructure:

```bash
terraform apply
```

Destroy infrastructure:

```bash
terraform destroy
```

## Resources Provisioned

- VPC
- Security Groups
- EC2 Instance (t3.micro)
- Public IP

### Why Terraform?

- Infrastructure as Code
- Reproducibility
- Version-controlled infrastructure
- Automated provisioning

---

# ☁️ AWS EC2 Configuration

After provisioning EC2:

1. Connected via SSH
2. Updated packages:

```bash
sudo apt update
```

3. Installed Docker:

```bash
sudo apt install docker.io -y
```

4. Started Docker service:

```bash
sudo systemctl start docker
sudo systemctl enable docker
```

Security group rules were configured to allow:

- Port 22 (SSH)
- Port 8000 (Backend)
- Port 3000 (Frontend)

---

# 🧩 Backend Setup (FastAPI)

## Local Development

```bash
cd backend
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

API runs at:

```
http://localhost:8000
```

## API Endpoints

- `GET /api/health`
- `GET /api/message`

---

# 🎨 Frontend Setup (Next.js)

## Local Development

```bash
cd frontend
npm install
npm run dev
```

Frontend runs at:

```
http://localhost:3000
```

Environment variable example:

```
NEXT_PUBLIC_API_URL=http://<backend-ip>:8000
```

---

# 🐳 Dockerization

Docker was used to containerize both services to eliminate environment inconsistencies and ensure portability.

---

## Backend Dockerfile

```dockerfile
FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]
```

### Why This Configuration?

- Slim base image reduces size
- WORKDIR organizes container
- Port 8000 exposed for API
- Uvicorn runs production-ready server

---

## Frontend Dockerfile

```dockerfile
FROM node:18
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
EXPOSE 3000
CMD ["npm", "run", "dev", "--", "-H", "0.0.0.0", "-p", "3000"]
```

### Why?

- Node 18 for compatibility
- Exposed port 3000 for frontend
- Runs development server inside container

---

# 🧠 Docker Compose Orchestration

`docker-compose.yml`:

```yaml
version: '3.8'

services:
  backend:
    build: ./backend
    ports:
      - "8000:8000"

  frontend:
    build: ./frontend
    ports:
      - "3000:3000"
    depends_on:
      - backend
```

## Run Entire Application

```bash
docker-compose up --build
```

### Why Docker Compose?

- Manages multiple containers
- Handles service dependencies
- Simplifies deployment to one command

---

# 🌐 Deployment Architecture

```
User
  ↓
Public EC2 IP
  ↓
Docker Compose
  ├── Frontend (Port 3000)
  └── Backend (Port 8000)
```

Frontend communicates with backend using the public EC2 IP.

---

# 🧪 Testing Integration

1. Start containers
2. Open:

```
http://<EC2-PUBLIC-IP>:3000
```

3. Verify:
   - Backend connection status
   - API response displayed
   - Integration working successfully

---

# 🎯 DevOps Concepts Demonstrated

- Infrastructure as Code (Terraform)
- Modular Terraform architecture
- Cloud deployment on AWS
- Secure networking with Security Groups
- Backend & frontend separation
- Containerization using Docker
- Multi-container orchestration
- Version-controlled infrastructure
- Reproducible deployments

---

# 📌 Conclusion

This project demonstrates a complete DevOps workflow:

- Provision infrastructure
- Deploy application
- Containerize services
- Orchestrate containers
- Host on cloud
- Maintain reproducibility

The system is scalable, reproducible, and aligned with production deployment practices.