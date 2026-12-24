# Self-Healing AI & Network Inference Cluster (Azure AKS + Terraform + Kubernetes)

Infrastructure-as-Code (IaC) and Kubernetes orchestration repository that deploys, auto-scales, and monitors the [ISP Network Latency MLOps Pipeline](https://github.com) in production.

## Architecture Highlights
- **Infrastructure as Code (`terraform/`):** Declarative Azure Kubernetes Service (AKS) and Azure Container Registry (ACR) provisioning using Terraform with Azure CNI networking.
- **Self-Healing Kubernetes Deployment (`k8s/deployment.yaml`):** Multi-replica pod scheduling with automated `/health` liveness and readiness probes.
- **Dynamic Autoscaling (`k8s/hpa-autoscaler.yaml`):** Horizontal Pod Autoscaler (HPA) scaling inference replicas from 2 to 8 pods under CPU/traffic spikes.
- **SLO Observability (`monitoring/prometheus-alerts.yaml`):** Prometheus alerting rules monitoring p95 inference latency (<150ms SLO) and container health.
