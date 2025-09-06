const { WebClient } = require('@slack/web-api');
const axios = require('axios');

const token = process.env.SLACK_BOT_TOKEN;
const web = new WebClient(token);

async function requestApproval(resource, details) {
  const message = `
⚠️ Approval Required
Resource: ${resource}
Details: ${JSON.stringify(details, null, 2)}
`;

  const result = await web.chat.postMessage({
    channel: '#idp-approvals',
    text: message,
    attachments: [
      {
        text: "Approve or Reject?",
        fallback: "You are unable to choose",
        callback_id: "approval_action",
        actions: [
          { name: "approve", text: "Approve ✅", type: "button", value: "approve" },
          { name: "reject", text: "Reject ❌", type: "button", value: "reject" }
        ]
      }
    ]
  });

  return result;
}

module.exports = { requestApproval };
