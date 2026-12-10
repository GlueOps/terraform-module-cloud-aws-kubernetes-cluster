#!/bin/sh
# Regenerates .terraform.lock.hcl. Run with OpenTofu (CI: .github/workflows/provider-lock.yml).
set -eu
cd "$(dirname "$0")"

# Upgrade only when a pin no longer matches the lock, so unpinned providers (null) don't drift.
if ! out=$(tofu init -backend=false -input=false -no-color 2>&1); then
  # tofu wraps long error lines.
  case "$(printf '%s' "$out" | tr '\n' ' ')" in
    *"does not match configured version constraint"*)
      echo "A provider pin changed; upgrading the lock file"
      tofu init -upgrade -backend=false -input=false -no-color ;;
    *) printf '%s\n' "$out"; exit 1 ;;
  esac
fi

tofu providers lock -no-color \
  -platform=linux_amd64 -platform=linux_arm64 -platform=linux_386 -platform=linux_arm \
  -platform=darwin_amd64 -platform=darwin_arm64 \
  -platform=windows_amd64 -platform=windows_386
