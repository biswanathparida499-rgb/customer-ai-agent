#!/usr/bin/env bash
set -e
gcloud run deploy resolveai-agent \
  --source . \
  --region asia-south1 \
  --allow-unauthenticated \
  --set-env-vars GEMINI_API_KEY="$GEMINI_API_KEY"
