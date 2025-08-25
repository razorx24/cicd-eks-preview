# Automated CI/CD pipeline on EKS

A comprehensive DevOps solution for automated preview deployments using GitHub Actions, AWS EKS, and Helm. This project demonstrates a complete CI/CD pipeline that creates isolated preview environments for pull requests.

## Project Overview

![Should be a nice diagram :(](./diagram.jpg "Infrastructure overview")

This project showcases a complete DevOps workflow featuring:

- **Flask Web Application** - A Python-based REST API with health checks and configuration endpoints
- **Docker Containerization** - Optimized container images with security best practices
- **Kubernetes Deployment** - Helm charts for scalable application deployment
- **AWS Infrastructure** - Terraform-managed cloud resources (EKS, ECR, VPC, etc.)
- **CI/CD Pipeline** - GitHub Actions for automated build, test, and deployment
- **Dynamic Preview URLs** - Subdomain-based routing
- **Secrets Management** - Integration with AWS Secrets Manager and External Secrets Operator
- **Monitoring** - Prometheus and Grafana setup for observability
- **Cleanup** - Automated cleanup of previw environments

## 📁 Project Structure

```
/
├── app-chart/              # Helm charts for Kubernetes deployment
│   └── flask-app/          # Flask application Helm chart
├── build/                  # Application source and build artifacts
│   ├── src/                # Flask application source code
│   ├── Dockerfile          # Container image definition
│   ├── requirements.txt    # Python dependencies
│   └── docker-compose.yml  # Local development setup
├── infra/                  # Terraform IaC
│   ├── eks.tf              # EKS cluster configuration
│   ├── ecr.tf              # ECR repository setup
│   ├── vpc.tf              # VPC and networking
│   ├── external-secret.tf  # External Secrets
├── k8s/                    # Kubernetes manifests
│   ├── cleanup/            # Cleanup CronJob
│   ├── monitoring/         # Prometheus and Grafana setup
│   ├── external-secrets/   # External Secrets configuration
│   └── ingress-*/          # Ingress controllers
└── .github/workflows/      # GitHub Actions CI/CD pipelines
```

## 🛠️ Technology Stack

### Application Layer
- **Python 3.13** - Backend runtime
- **Flask 3.0.1** - Web framework
- **Docker** - Containerization

### Infrastructure Layer
- **AWS EKS** - Managed Kubernetes cluster
- **AWS ECR** - Container registry
- **AWS VPC** - Network infrastructure
- **Terraform** - Infrastructure as Code

### Orchestration & Deployment
- **Kubernetes** - Container orchestration
- **Helm** - Package manager for Kubernetes
- **NGINX Ingress Controller** - Load balancing and routing

### CI/CD & Monitoring
- **GitHub Actions** - Continuous integration and deployment
- **Prometheus** - Metrics collection
- **Grafana** - Monitoring dashboards

## 🔐 Security Features

- **Non-root container execution** - Security-hardened Docker images
- **External Secrets Operator** - Kubernetes-native secret management
- **IAM roles and policies** - Least privilege access
- **Network security** - VPC isolation and security groups

## 🔄 CI/CD Pipeline

The project includes automated CI/CD pipelines triggered by:

- **Push to dev\* branches** - Triggers preview deployment
- **Pull requests** - Triggers preview deployment
- **Repository closure** - Automatic cleanup of resources

## 🌐 API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/` | GET | Welcome message |
| `/health` | GET | Health check status |
| `/config` | GET | Configuration and secrets info |

### Example Responses

**Health Check:**
```json
{
  "status": "healthy",
  "message": "Application is running successfully"
}
```

**Configuration:**
```json
{
  "message": "Config and secrets accessed",
  "SECRET_KEY": "***",
  "DB_PASSWORD": "***",
  "API_BASE_URL": "https://api.example.com",
  "LOG_LEVEL": "INFO",
  "MAX_CONNECTIONS": "100",
  "ENVIRONMENT": "preview",
  "API_KEY": "***"
}
```

## 🔧 Configuration

### Environment Variables

| Variable | Description | Required |
|----------|-------------|----------|
| `SECRET_KEY` | Application secret key | Yes |
| `DB_PASSWORD` | Database password | Yes |
| `API_BASE_URL` | External API base URL | No |
| `LOG_LEVEL` | Logging level (DEBUG, INFO, WARNING, ERROR) | No |
| `MAX_CONNECTIONS` | Maximum database connections | No |
| `ENV_IDENTIFIER` | Environment identifier | No |
| `API_KEY` | External API key | Yes |

### Helm Values

Key configurable values in the Helm chart:

```yaml
# Namespace TTL labes, hours; used for cleanup job
ttl: 2
# Deployment
replicaCount: 1
# Application environment variables
app:
  secret_key: "SECRET_KEY_CHART_DEFAULT"
  db_password: "DB_PASSWORD_CHART_DEFAULT"
  api_base_url: "API_BASE_URL_CHART_DEFAULT"
  log_level: "info"
  max_connections: 5
image:
  repository: your-ecr-repo
  tag: latest
service:
  appPort: 5000
  exposePort: 80
terminationGracePeriodSeconds: 0
```

## Design decisions
- Platform: EKS vs ECS 
- Deployment templating
- Request routing: ALB vs NLB+Nginx
- Domain vs path- based routing
- Cleanup mechanism: Workflow vs Cluster-side
- Shared frontend

## Potential additions:
- Log Aggregation
  - loki
  - fluentbit
  - fluentd
- Cost-awareness 
  - opencost.io
  - Prometheus + Grafana
  - kube-opex-analytics
- Traffic encryption
  - cert-manager