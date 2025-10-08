#!/bin/bash

API_URL="https://api.github.com"
USERNAME=$username
TOKEN=$token
REPO_OWNER=$1
REPO_NAME=$2

echo "Fetching repository details for $REPO_OWNER/$REPO_NAME..."
curl -s -u "${USERNAME}:${TOKEN}" "${API_URL}/repos/${REPO_OWNER}/${REPO_NAME}" | jq '{
  name: .name,
  private: .private,
  description: .description,
  stars: .stargazers_count,
  forks: .forks_count,
  watchers: .watchers_count,
  issues: .open_issues_count,
  created_at: .created_at,
  updated_at: .updated_at
}'

