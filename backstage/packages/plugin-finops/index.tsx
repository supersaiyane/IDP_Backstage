import React, { useEffect, useState } from 'react';
import { Content, Page, Header } from '@backstage/core-components';

export const FinOpsPage = () => {
  const [costData, setCostData] = useState<any>(null);

  useEffect(() => {
    fetch('/api/finops/costs')
      .then(res => res.json())
      .then(data => setCostData(data));
  }, []);

  return (
    <Page themeId="tool">
      <Header title="Infracost Estimates" subtitle="Real-time cost breakdown for infra requests" />
      <Content>
        {costData ? (
          <pre>{JSON.stringify(costData, null, 2)}</pre>
        ) : (
          <p>Loading cost data...</p>
        )}
      </Content>
    </Page>
  );
};
