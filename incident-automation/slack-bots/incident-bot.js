const { WebClient } = require('@slack/web-api');
const web = new WebClient(process.env.SLACK_BOT_TOKEN);

async function createIncidentChannel(service, severity, description) {
  const channelName = `incident-${service}-${Date.now()}`;
  const result = await web.conversations.create({
    name: channelName
  });

  await web.chat.postMessage({
    channel: result.channel.id,
    text: `🚨 Incident Created for *${service}*\nSeverity: *${severity}*\nDescription: ${description}`
  });

  return result.channel.id;
}

module.exports = { createIncidentChannel };
