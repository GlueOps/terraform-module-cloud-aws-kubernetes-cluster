# GlueOps specific Notes

- This TF test uses the `tf-aws-module` aws account within the "rocks" organization.
- Create the role as outlined in the module README.md
- Inject the values below for AWS as github action secrets:
```bash
export AWS_SECRET_ACCESS_KEY
```

- Test is managed by this workflow: `aws-cloud-regression-suite.yml`

- `.terraform.lock.hcl` pins the providers this test installs. On every PR push, `provider-lock.yml` runs `lock.sh` and pushes an updated lock file back to the PR when a provider pin in the root `versions.tf` changed. Renovate commits carry `[skip ci]`, so on Renovate PRs it runs once a maintainer pushes a commit to start CI. To regenerate it locally: `./glueops-tests/lock.sh`
