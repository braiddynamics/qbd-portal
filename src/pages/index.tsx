import React from 'react';

// Docusaurus client-side navigation and dev mode. Static builds serve the
// same document directly at / so its full-screen styles remain isolated.
export default function Home() {
  return <iframe title="Quantum Braid Dynamics" src="/home/index.html"
    allow="fullscreen; autoplay" style={{position:'fixed',inset:0,width:'100%',height:'100%',border:0}} />;
}
