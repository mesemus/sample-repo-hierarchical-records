#!/usr/bin/env bash

set -ueo pipefail

# Add local repository
if ! uvx nrp-cmd list repositories | grep myrepo ; then
    echo "Adding local repository..."
    uvx nrp-cmd add repository https://127.0.0.1:5000 myrepo --no-verify-tls
fi

uvx nrp-cmd create record --model projects --repository myrepo --set project --metadata-only "$(cat <<EOF
{
  "title": "Sample Project @ $(date +%s)",
  "resource_type": {"id": "dataset"},
  "creators": [
    {
      "person_or_org": {
        "type": "personal",
        "name": "Simek, Miroslav",
        "family_name": "Simek",
        "given_name": "Miroslav"
      }
    }
  ],
  "publication_date": "2026-01-01"
}
EOF
)"

# could take the 'id' from the output above
project_id=$(uvx nrp-cmd get record --repository myrepo @project --output-format json | jq -r '.id')
echo "Created project with ID: $project_id"

uvx nrp-cmd create record --model experiments --repository myrepo --set experiment "$(cat <<EOF
{
  "title": "Sample Experiment @ $(date +%s)",
  "project": {
    "id": "$project_id"
  },
  "resource_type": {"id": "dataset"},
  "creators": [
    {
    "person_or_org": {
        "type": "personal",
        "name": "Simek, Miroslav",
        "family_name": "Simek",
        "given_name": "Miroslav"
    }
    }
  ],
  "publication_date": "2026-01-01"
}
EOF
)"
uvx nrp-cmd upload file --repository myrepo @experiment $0

uvx nrp-cmd publish record --repository myrepo @experiment
uvx nrp-cmd publish record --repository myrepo @project