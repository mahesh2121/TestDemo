# Solution: Use `for_each` with Stable Keys Instead of `count`

## Root Cause
`count` binds resource identity to list position. Removing any element except the last shifts every subsequent element's index.

## Production-Safe Solution (Implemented in `solution/`)
1. Replace `count` with `for_each = toset(var.users)` (or a `map(object(...))`).
2. Use `moved` blocks during the transition from `count` to `for_each`.
3. Once on `for_each`, removing `"bob"` only destroys `aws_iam_user.this["bob"]`, leaving `"alice"` and `"charlie"` completely untouched.
