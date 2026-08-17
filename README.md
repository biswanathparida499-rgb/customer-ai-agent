# ResolveAI — Customer-Facing AI Agent

A polished customer-facing AI support website designed for the Hack2Skill / Google Gen AI Academy Track 1 submission.

## What is included

- Customer-facing chat interface
- Gemini-powered backend
- Quick support journeys: orders, returns, billing, troubleshooting
- Human-handoff boundary for account-specific actions
- Server-side API key handling
- `/health` endpoint
- Dockerfile for Cloud Run
- Responsive desktop/mobile UI

The Hack2Skill academy describes the program as building production-ready AI solutions with Google Cloud, including a customer-facing AI agent and deployment using Cloud Run / Google Cloud AI technologies.

## Run locally

1. Install Python 3.12+.
2. Open a terminal in this folder.
3. Install packages:

```bash
pip install -r requirements.txt
```

4. Set your Gemini API key.

Windows PowerShell:

```powershell
$env:GEMINI_API_KEY="YOUR_KEY"
```

macOS/Linux:

```bash
export GEMINI_API_KEY="YOUR_KEY"
```

5. Start:

```bash
uvicorn app:app --reload
```

6. Open:

```text
http://127.0.0.1:8000
```

## Deploy to Google Cloud Run

Enable Cloud Run and Artifact Registry in your Google Cloud project, then run:

```bash
gcloud auth login
gcloud config set project YOUR_PROJECT_ID

gcloud run deploy resolveai-agent \
  --source . \
  --region asia-south1 \
  --allow-unauthenticated \
  --set-env-vars GEMINI_API_KEY=YOUR_KEY
```

After deployment, Google Cloud will provide a public HTTPS URL. Put that URL into the Hack2Skill field:

**Upload the deployed project link**

Then open the live URL and take a screenshot showing the working customer-facing AI agent. Upload that screenshot in the required screenshot field.

## Important

For a real submission, use a proper secret-management approach rather than committing an API key to GitHub. Cloud Run deployment can be upgraded to Secret Manager.

## Suggested submission name

**ResolveAI — Customer-Facing AI Support Agent**

## Suggested demo prompts

- "How do I return a product?"
- "My product is not working. What should I try?"
- "I have a billing question."
- "Where is my order?"

The app intentionally does not invent real account/order data. It can explain workflows and escalate account-specific actions to human support.
