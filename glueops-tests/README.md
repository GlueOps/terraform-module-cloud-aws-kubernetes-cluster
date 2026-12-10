# GlueOps specific Notes

- This TF test uses the `tf-aws-module` aws account within the "rocks" organization.
- Create the role as outlined in the module README.md
- Inject the values below for AWS as github action secrets:
```bash
export AWS_SECRET_ACCESS_KEY
```

- Test is managed by this workflow: `aws-cloud-regression-suite.yml`

- `.terraform.lock.hcl` pins the providers this test installs. When a provider pin in `versions.tf` changes, regenerate it from `glueops-tests/` and commit it in the same PR:
```bash
tofu init -upgrade -backend=false
tofu providers lock -platform=linux_amd64 -platform=linux_arm64 -platform=linux_386 -platform=linux_arm -platform=darwin_amd64 -platform=darwin_arm64 -platform=windows_amd64 -platform=windows_386
```
