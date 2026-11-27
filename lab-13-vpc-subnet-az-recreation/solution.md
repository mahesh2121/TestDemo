# Solution: Explicit Static Subnet Map Pinning CIDR and AZ

## Production-Safe Solution (Implemented in `solution/`)
Pass an explicit `map(object({ cidr = string, az = string }))` to the VPC module and iterate with `for_each`.
Subnets are permanently bound to their key, CIDR, and AZ regardless of what `data.aws_availability_zones` returns.
