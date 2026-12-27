import React, {useEffect, useRef} from 'react';
import Layout from '@theme/Layout';
import {createSpectrum} from '../components/spectrum/explorer';
import '../css/spectrum.css';

// Pre-render the chart and mass scale for readers without JavaScript.
// Each mount has independent controls, canvas and observer lifetimes.
const initialContent = {__html: createSpectrum(null).render()};

export default function ParticleSpectrumPage() {
  const host = useRef<HTMLElement>(null);
  useEffect(() => {
    if (host.current) return createSpectrum(host.current).animate();
  }, []);

  return (
    <Layout
      title="QBD Particle Spectrum"
      description="Explore Quantum Braid Dynamics through interactive particle models, engineering diagrams, a mass comparison and a reference chart."
    >
      <main ref={host} id="qbd-spectrum" dangerouslySetInnerHTML={initialContent} />
    </Layout>
  );
}
