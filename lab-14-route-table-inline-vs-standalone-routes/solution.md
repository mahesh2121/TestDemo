# Solution: Remove Inline `route` Blocks and Use Standalone `aws_route` Only

## Root Cause
Just like Security Group inline rules, inline `route` blocks inside `aws_route_table` overwrite all routes not listed inline.

## Production-Safe Solution (Implemented in `solution/`)
Keep `aws_route_table` free of inline `route` blocks and declare every route as a standalone `aws_route` resource.
