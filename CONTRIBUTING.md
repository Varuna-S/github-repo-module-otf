# Contributing

## Testing

The tests apply the module to a real repository, checks the result, then destroys
what was created. 

1. Create a public repository named `module-test-sandbox` in your account.
   Rulesets on private repositories need a paid plan.
2. Create a fine-grained token limited to that repository, with
   Administration: read and write.
3. Run the tests from the root of this repository:

```sh
export GITHUB_TOKEN="your-token"
tofu init
tofu test -test-directory=tests/integration
```

Leave `GITHUB_OWNER` unset. The provider uses the account the token belongs to.

