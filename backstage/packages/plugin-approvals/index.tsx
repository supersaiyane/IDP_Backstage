import React, { useEffect, useState } from 'react';
import { Content, Page, Header } from '@backstage/core-components';

export const ApprovalsPage = () => {
  const [requests, setRequests] = useState<any[]>([]);

  useEffect(() => {
    fetch('/api/approvals/requests')
      .then(res => res.json())
      .then(data => setRequests(data));
  }, []);

  return (
    <Page themeId="tool">
      <Header title="Pending Approvals" subtitle="Review high-risk infra requests" />
      <Content>
        {requests.length > 0 ? (
          requests.map((req, i) => (
            <div key={i}>
              <h3>{req.resource}</h3>
              <pre>{JSON.stringify(req.details, null, 2)}</pre>
              <button>Approve ✅</button>
              <button>Reject ❌</button>
            </div>
          ))
        ) : (
          <p>No pending approvals 🎉</p>
        )}
      </Content>
    </Page>
  );
};
