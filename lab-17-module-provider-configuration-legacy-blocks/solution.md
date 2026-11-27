# Solution: Declare `configuration_aliases` in Child Module & Pass `providers` from Root

## Production-Safe Solution (Implemented in `solution/`)
1. Remove all `provider "aws" {}` blocks from child modules.
2. Declare `configuration_aliases` in `required_providers` if the module needs multiple providers, or inherit the default provider.
3. Pass aliased providers from the root module via `providers = { aws = aws.dr }`.
