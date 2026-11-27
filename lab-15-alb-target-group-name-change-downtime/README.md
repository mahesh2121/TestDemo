# Lab 15: ALB Target Group Port/Protocol Change Fails with `ResourceInUse`

## Real-World Production Scenario
An application migrates from port `8080` to port `8443` in an ALB Target Group module.
Because `port` and `protocol` are **ForceNew** on `aws_lb_target_group`, Terraform attempts to destroy the old target group while the `aws_lb_listener` is still forwarding traffic to it:
```text
Error: deleting ELBv2 Target Group: ResourceInUse: Target group is currently in use by a listener or a rule
```

## Impact in Production
- Failed deployments or 503 downtime during target group cutover.
