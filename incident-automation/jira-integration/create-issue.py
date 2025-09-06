import requests
import os

JIRA_URL = os.getenv("JIRA_URL")
JIRA_USER = os.getenv("JIRA_USER")
JIRA_TOKEN = os.getenv("JIRA_TOKEN")

def create_issue(service, severity, summary, description):
    url = f"{JIRA_URL}/rest/api/2/issue"
    payload = {
        "fields": {
            "project": { "key": "IDP" },
            "summary": f"[{severity.upper()}] Incident in {service}: {summary}",
            "description": description,
            "issuetype": { "name": "Bug" },
            "priority": { "name": "High" if severity == "critical" else "Medium" }
        }
    }
    response = requests.post(url, json=payload, auth=(JIRA_USER, JIRA_TOKEN))
    return response.json()
