# Source this file. It moves the hub session from the environment into a profile, because AWS_* variables
# would override the test-account profile that kubectl and aws-nuke use.
if [ -n "$AWS_ACCESS_KEY_ID" ]; then
  mkdir -p ~/.aws
  (umask 077 && cat > ~/.aws/config) <<EOF
[profile hub]
aws_access_key_id = $AWS_ACCESS_KEY_ID
aws_secret_access_key = $AWS_SECRET_ACCESS_KEY
aws_session_token = $AWS_SESSION_TOKEN
region = us-west-2

[profile test-account]
source_profile = hub
role_arn = arn:aws:iam::761182885829:role/glueops-captain-role
external_id = 53f1bc97-f71e-429d-8f66-35e7bde60c17
region = us-west-2
EOF
  unset AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_SESSION_TOKEN
fi
export AWS_PROFILE=hub
