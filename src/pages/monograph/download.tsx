import React, {useEffect, useRef} from 'react';
import Layout from '@theme/Layout';
import {createDownloads} from '../../components/downloads/catalog';
import '../../css/downloads.css';

// Keep the complete monograph and chapter links available before hydration.
const initialContent = {__html: createDownloads(null).render()};

export default function DownloadPage() {
  const host = useRef<HTMLDivElement>(null);
  useEffect(() => {
    if (host.current) return createDownloads(host.current).mount();
  }, []);

  return (
    <Layout
      title="Monograph Downloads"
      description="Download Quantum Braid Dynamics as PDF, Markdown or JSON, browse chapters, and explore Lean 4 proofs and Python simulations."
    >
      <main id="qbd-downloads">
        <div ref={host} className="downloadContent" dangerouslySetInnerHTML={initialContent} />
      </main>
    </Layout>
  );
}
