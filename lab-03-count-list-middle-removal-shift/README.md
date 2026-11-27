# Lab 03: Removing a Middle Item from a `count` List Destroys Healthy Resources

## Real-World Production Scenario
An IAM user module uses `count = length(var.users)` with `users = ["alice", "bob", "charlie"]`.
When `bob` leaves the company and is removed from the list (`["alice", "charlie"]`), `charlie` shifts from index `[2]` to index `[1]`.
Terraform modifies/destroys `bob`'s resource at `[1]` to become `charlie`, and destroys `charlie`'s original resource at `[2]` — revoking `charlie`'s active access keys and breaking their production access!

## Impact in Production
- Healthy IAM users, subnets, or EC2 instances after the removed index are destroyed or mutated.
- Cascading outages for unrelated teams.
