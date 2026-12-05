# Lab 03: Removing a Middle Item from a `count` List Destroys Healthy Resources

## Real-World Production Scenario
An IAM user module uses `count = length(var.users)` with `users = ["alice", "bob", "charlie"]`.
When `bob` leaves the company and is removed from the list (`["alice", "charlie"]`), `charlie` shifts from index `[2]` to index `[1]`.
Terraform modifies/replaces `bob`'s resource at `[1]` to become `charlie`, and destroys `charlie`'s original resource at `[2]` — revoking `charlie`'s active access keys and breaking their production access!

## How to Reproduce (See `issue/`)
1. Apply with `iam_users = ["alice", "bob", "charlie"]` in `issue/terraform.tfvars.example` (creates `[0]=alice`, `[1]=bob`, `[2]=charlie`).
2. Remove `"bob"` -> `iam_users = ["alice", "charlie"]` and run `terraform plan -var-file="terraform.tfvars.example"`:
   - `aws_iam_user.this[1]` is updated/replaced from `"bob"` -> `"charlie"`
   - `aws_iam_user.this[2]` (`"charlie"`) is **destroyed**!
3. Now switch `source` in `issue/main.tf` to `../solution/modules/iam_users_foreach` -> `"alice"` and `"charlie"` are **moved** with zero disruption, and ONLY `"bob"` is destroyed!
