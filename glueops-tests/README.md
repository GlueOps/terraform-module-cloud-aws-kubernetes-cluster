# GlueOps specific Notes

- This TF test uses the `tf-aws-module` aws account within the "rocks" organization.
- There are no AWS keys. The workflow logs in to the GlueOps dev hub with GitHub OIDC, then uses `glueops-captain-role` in the test account with an external ID (`aws-login.sh`).
  - The hub login is managed in `aws-organization-github-oidc` in the rocks GitHub organization. Any branch of this repo can log in; pull requests can't. Don't set `environment:` on the job, or the login fails.
  - The role in the test account was set up with [`setup-role.sh`](https://github.com/GlueOps/aws-customer-access).
- To test a branch before merging: `gh workflow run aws-cloud-regression-suite.yml --ref <branch>`

- Test is managed by this workflow: `aws-cloud-regression-suite.yml`

- `.terraform.lock.hcl` pins the providers this test installs. On every PR push, `provider-lock.yml` runs `lock.sh` and pushes an updated lock file back to the PR when a provider pin in the root `versions.tf` changed. Renovate commits carry `[skip ci]`, so on Renovate PRs it runs once a maintainer pushes a commit to start CI. To regenerate it locally: `./glueops-tests/lock.sh`
