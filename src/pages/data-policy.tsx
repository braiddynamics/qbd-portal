import React, {useEffect, useState} from 'react';
import Layout from '@theme/Layout';
import sections from '../../static/home/policy.json';

export default function DataPolicy() {
  const [off, setOff] = useState<boolean | null>(null);
  useEffect(() => {
    try { setOff(localStorage.getItem('qbd.analytics') === 'off'); }
    catch { setOff(null); }
  }, []);
  function toggle() {
    try {
      if (off) localStorage.removeItem('qbd.analytics');
      else localStorage.setItem('qbd.analytics', 'off');
      setOff(!off);
    } catch { setOff(null); }
  }
  return (
    <Layout title="Data Policy" description="How Ask QBD handles website and Discord conversations.">
      <main className="container margin-vert--lg" style={{maxWidth: 760}}>
        <h1>Data Policy</h1>
        {sections.map(section => <section key={section.title}>
          <h2>{section.title}</h2><p>{section.body}</p>
        </section>)}
        <p><a href="https://ai.google.dev/gemini-api/terms">Google Gemini API terms</a></p>
        <p><a href="https://x.com/BraidDynamics">Contact Braid Dynamics</a></p>
        {off === null ? <p>Browser preference unavailable.</p> :
          <button className="button button--outline button--primary" onClick={toggle}>
            {off ? 'Allow website recording' : 'Turn off website recording'}
          </button>}
      </main>
    </Layout>
  );
}
