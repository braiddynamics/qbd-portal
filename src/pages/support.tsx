import React from 'react';
import Layout from '@theme/Layout';
import Link from '@docusaurus/Link';

export default function Support() {
  return <Layout title="Support the project"><main className="container margin-vert--xl">
          <div className="qbd-support-box">
            <h1 style={{ fontSize: 'clamp(1.5rem, 3vw, 2rem)', marginBottom: '1rem' }}>Support the Project</h1>
            <p style={{ fontSize: '1.08rem', maxWidth: '600px', margin: '0 auto 2rem', color: 'var(--ifm-color-emphasis-700)' }}>
              Quantum Braid Dynamics is an independent research initiative. Your help directly enables computational validation and open-access publishing.
            </p>
            <div style={{ display: 'flex', justifyContent: 'center', gap: '1rem', flexWrap: 'wrap' }}>
              <Link to="/legal" className="button button--primary button--lg">Collaborate</Link>
              <a href="https://github.com/braiddynamics/qbd-portal" target="_blank" rel="noopener noreferrer" className="button button--secondary button--lg">GitHub Repository</a>
              <a href="https://x.com/BraidDynamics" target="_blank" rel="noopener noreferrer" className="button button--secondary button--lg">Follow on X</a>
            </div>
          </div>

  </main></Layout>;
}
