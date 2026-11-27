# Lab 19: Provider `default_tags` Conflicts & External Kubernetes/AWS Tag Drift

## Real-World Production Scenario
1. The root AWS provider sets `default_tags { tags = { Environment = "prod", ManagedBy = "Terraform" } }`.
2. A child module also sets `tags = { Environment = "production" }` (conflicting key) or an external controller (like AWS Load Balancer Controller / EKS) adds `kubernetes.io/cluster/prod` tags to subnets/SGs.
On every `terraform apply`, Terraform either fails with `Provider produced inconsistent result after apply` or strips Kubernetes tags off subnets, **breaking EKS ALB/NLB provisioning**!

## Impact in Production
- Broken EKS ingress/load balancer discovery.
- Endless noisy diffs on every plan.
