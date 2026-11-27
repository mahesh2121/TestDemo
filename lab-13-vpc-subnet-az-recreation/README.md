# Lab 13: Dynamic `data.aws_availability_zones` + `count` Forces Production Subnet Replacement

## Real-World Production Scenario
A VPC module creates subnets using `count = 3` and `availability_zone = data.aws_availability_zones.available.names[count.index]`.
If AWS adds a new Availability Zone or an AZ is temporarily impaired/filtered, the list returned by `data.aws_availability_zones` shifts order.
Terraform tries to **destroy and recreate production subnets** (which are ForceNew on `availability_zone` and `cidr_block`), failing with `DependencyViolation` or tearing down workloads!

## Impact in Production
- Blocked VPC updates or catastrophic subnet recreation.
