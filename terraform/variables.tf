variable "resource_group_name" {
  description = "Azure Resource Group for the AI Network Inference Cluster"
  type        = string
  default     = "rg-ai-net-mlops-prod"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "westeurope"
}

variable "cluster_name" {
  description = "AKS cluster name"
  type        = string
  default     = "aks-net-inference-cluster"
}

variable "node_count" {
  description = "Initial worker node count"
  type        = number
  default     = 2
}
