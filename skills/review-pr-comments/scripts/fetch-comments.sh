#!/usr/bin/env bash
set -euo pipefail

pr_json=$(gh pr view --json number,url,title,headRefName 2>/dev/null) || {
  echo '{"error": "No PR found for the current branch."}' >&2
  exit 1
}

pr_number=$(echo "$pr_json" | jq -r '.number')
pr_url=$(echo "$pr_json" | jq -r '.url')
pr_title=$(echo "$pr_json" | jq -r '.title')

owner_repo=$(echo "$pr_url" | sed -E 's|https://github.com/([^/]+/[^/]+)/.*|\1|')
owner=$(echo "$owner_repo" | cut -d'/' -f1)
repo=$(echo "$owner_repo" | cut -d'/' -f2)

query='
query($owner: String!, $repo: String!, $number: Int!) {
  repository(owner: $owner, name: $repo) {
    pullRequest(number: $number) {
      reviewThreads(first: 100) {
        nodes {
          isResolved
          isOutdated
          comments(first: 20) {
            nodes {
              author { login }
              body
              path
              line
              createdAt
            }
          }
        }
      }
    }
  }
}'

threads_json=$(gh api graphql \
  -f query="$query" \
  -F owner="$owner" \
  -F repo="$repo" \
  -F number="$pr_number")

unresolved=$(echo "$threads_json" | jq '[
  .data.repository.pullRequest.reviewThreads.nodes[]
  | select(.isResolved == false)
  | {
      isOutdated,
      comments: [.comments.nodes[] | {
        author: .author.login,
        body,
        path,
        line,
        createdAt
      }]
    }
]')

jq -n \
  --argjson pr "$pr_json" \
  --argjson unresolved "$unresolved" \
  '{pr: $pr, unresolved_threads: $unresolved}'
