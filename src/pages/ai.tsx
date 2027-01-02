import React from 'react';
import Head from '@docusaurus/Head';
import Layout from '@theme/Layout';

import catalog from '../data/ai-downloads-info.json';
import '../css/ai-reference.css';

const base = catalog.base_url;
const code = catalog.codebase;
const engine = code.model.length + code.simulations.length + code.tests.length;
const markdown = catalog.full_book.find(b=>b.type==='markdown')!;
const json = catalog.full_book.find(b=>b.type==='json')!;
const sorted = [...catalog.chapters].sort((a,b)=>a.estimated_tokens-b.estimated_tokens);
const leanExample = code.lean.find(m=>m.output_url)!;
const pythonExample = code.repo.find(m=>m.output_url)!;
const mid = Math.floor(sorted.length/2);
const median = Math.round((sorted[mid].estimated_tokens+sorted[Math.floor((sorted.length-1)/2)].estimated_tokens)/2);
const number = (n:number)=>n.toLocaleString('en-US');
const chapterSize = (c:typeof sorted[number])=>number(c.estimated_tokens)+' tokens (Ch. '+c.chapter_number+')';

function Resource({path,label}:{path:string;label?:string}) {
  const href = new URL(path,base).href;
  return <a href={href}>{label ?? href}</a>;
}

function archive(key:keyof typeof code.bundles) {
  const bundle=code.bundles[key];
  return <Resource path={bundle.url} label={bundle.filename} />;
}

type TableProps = {label:string; fields:string[]; rows:React.ReactNode[][]};
function ReferenceTable({label,fields,rows}:TableProps) {
  return (
    <div className="recordTable">
      <table aria-label={label}>
        <thead><tr>{fields.map(f=><th scope="col" key={f}>{f}</th>)}</tr></thead>
        <tbody>{rows.map((row,i)=>(
          <tr key={i}>{row.map((value,j)=>(
            <td key={fields[j]} data-field={/^(Ch\.|Est\. Tokens|Tokens|Bytes|Part|Files|App\.)$/.test(fields[j]) ? fields[j] : undefined}>
              {value}
            </td>
          ))}</tr>
        ))}</tbody>
      </table>
    </div>
  );
}

const partNotes = [
  {
    "scope": "1-5",
    "summary": "Substrate ontology, axioms, object model (causal network architecture), dynamics (update rules), and geometrogenesis (equilibrium spacetime emergence)."
  },
  {
    "scope": "6-10",
    "summary": "Tripartite braid fermions, quantum numbers from topology, gauge symmetries as braid automorphisms, particle generations and decay, quantum universality as computation."
  },
  {
    "scope": "11-18",
    "summary": "Discrete differential geometry, discrete Einstein field equations, continuum limit convergence, Lorentzian time, geometry of entanglement (ER=EPR), isomorphism/holography principle, boundary prediction & decoding, string limit."
  },
  {
    "scope": "19-25",
    "summary": "Big Kindling / inflation, nucleosynthesis, dark sector relics, linear cosmology and matter spectrum, nonlinear structure and cosmic web, gravitational extremes, and quantum condensates."
  },
  {
    "scope": "26-28",
    "summary": "Operational verification protocols, non-perturbative foundations and the Yang-Mills mass gap, and architectural synthesis of the self-observing causal cosmos."
  },
  {
    "scope": "A-C",
    "summary": "External references cited, Python simulation models, and comprehensive notation & symbol table."
  }
];

const KEY_CONCEPTS = [
  // ── Substrate ──────────────────────────────────────────────────────────────
  { layer: 'Substrate',
    term: 'Abstract Event',
    def: 'A vertex in the causal graph with no intrinsic properties — no coordinates, no internal structure. Its identity is defined purely by what caused it and what it causes. The universe contains nothing else at the foundational level.' },
  { layer: 'Substrate',
    term: 'Directed Causal Link',
    def: 'The one and only primitive object in QBD: an irreflexive, asymmetric directed edge (u→v) between two abstract events. It encodes cause-and-effect as a one-way temporal ratchet. All physical structure emerges from networks of these links.' },
  { layer: 'Substrate',
    term: 'Dual Time Architecture',
    def: 'QBD separates time into two distinct parameters: Global Logical Time (tL), a discrete integer step counter for the evolution engine, non-dilatable by relativity; and Physical Time (tphys), an emergent continuous parameter derived from path lengths in the graph, recoverable only in the macroscopic limit.' },
  { layer: 'Substrate',
    term: 'Geometric Quantum (γ)',
    def: 'The minimal closed causal loop compatible with the axioms: a directed 3-cycle (u→v→w→u). Every 3-cycle encloses one quantum of spatial area. The entire spatial fabric is built from overlapping 3-cycles; no smaller structure can carry area.' },
  { layer: 'Substrate',
    term: 'Acyclic Effective Causality',
    def: 'Axiom 3: the transitive closure of the causal history must form a strict partial order — irreflexive and asymmetric globally. No event can be its own ancestor. This prevents causal paradoxes and is thermodynamically enforced by the constructor.' },

  // ── Dynamics ───────────────────────────────────────────────────────────────
  { layer: 'Dynamics',
    term: 'Universal Constructor (ℛ)',
    def: 'The stochastic rewrite rule that drives the universe\'s evolution. At each logical tick it scans local 2-paths, validates proposed edge additions/deletions against the axioms, and applies them with Boltzmann-weighted probability. It is the sole dynamical law of QBD.' },
  { layer: 'Dynamics',
    term: 'Principle of Unique Causality (PUC)',
    def: 'A new edge (u→v) is admissible only if no directed path of length ≤2 between u and v already exists. This sparsity constraint prevents causal redundancy and is the mechanism that forces the causal network toward 3-cycles rather than arbitrary dense graphs.' },
  { layer: 'Dynamics',
    term: 'Comonadic Self-Observation',
    def: 'The constructor implements a comonadic awareness structure: each local update reads its own neighbourhood (extract) and propagates context outward (extend), enabling the network to locally sense and respond to its own causal topology without a global observer.' },
  { layer: 'Dynamics',
    term: 'Maximal Parallelism',
    def: 'All non-overlapping compliant 2-paths across the entire graph are updated simultaneously at each logical tick. Updates that share vertices are serialised; all others are strictly parallel. This is the QBD analogue of Lorentz-invariant simultaneity.' },
  { layer: 'Dynamics',
    term: 'Geometrogenesis',
    def: 'The phase transition by which the causal graph reaches thermodynamic equilibrium and a smooth 4D Lorentzian manifold emerges. Below the critical density of 3-cycles the network is pre-geometric; above it, spacetime crystallises as an emergent, large-scale phenomenon.' },

  // ── Matter ─────────────────────────────────────────────────────────────────
  { layer: 'Matter',
    term: 'Tripartite Braid',
    def: 'A stable, topologically non-trivial subgraph consisting of three interleaved causal strands. This is QBD\'s model of a fermion. Its topological invariants — writhe, crossing number, chirality — map one-to-one onto electric charge, color charge, and handedness.' },
  { layer: 'Matter',
    term: 'Writhe w(β)',
    def: 'A braid invariant that counts net signed crossings of the strand diagram. In QBD: w = +1/3 per strand encodes one unit of color, integer writhe encodes electric charge, and the sign of writhe encodes left vs right handedness (chirality).' },
  { layer: 'Matter',
    term: 'Jones Polynomial V(t)',
    def: 'The topological invariant used to classify and distinguish braid particle states. Two braid configurations represent the same particle if and only if they share the same Jones polynomial. It is preserved under all admissible rewrite operations of the constructor.' },
  { layer: 'Matter',
    term: 'Gauge Symmetry as Braid Automorphism',
    def: 'The Standard Model gauge groups U(1), SU(2), SU(3) arise in QBD as automorphism classes of the local braid group. Phase invariance of the writhe under global shifts → U(1)/electromagnetism. Strand permutation symmetry → SU(3)/color. Chirality mixing → SU(2)/weak force.' },
  { layer: 'Matter',
    term: 'Chiral Invariant (χ)',
    def: 'A topological quantum number computed from the timestamp ordering of a braid\'s constituent edges: χ = sgn(H(e1) − H(e2)). Value −1 = left-handed, +1 = right-handed. This is QBD\'s derivation of parity violation from causal timestamp asymmetry.' },

  // ── Geometry ───────────────────────────────────────────────────────────────
  { layer: 'Geometry',
    term: 'Lorentzian GHP Convergence',
    def: 'The central geometric theorem: the sequence of discrete causal graphs, as the vertex density N→∞, converges to a smooth 4D Lorentzian manifold under the Lorentzian Gromov–Hausdorff–Prokhorov metric. This is QBD\'s proof that its discrete substrate produces continuous spacetime.' },
  { layer: 'Geometry',
    term: 'Isomorphism Principle',
    def: 'QBD\'s holographic theorem: the bulk causal structure of any finite region is isomorphic to a topological code on its boundary. This formalises the holographic principle and identifies the AdS/CFT correspondence as a special case of boundary-to-bulk isomorphism.' },
  { layer: 'Geometry',
    term: 'ER = EPR (Topological Wormholes)',
    def: 'Entangled braid pairs are connected by shared causal strands — microscopic topological wormholes. QBD establishes the ER = EPR conjecture as a structural theorem: quantum entanglement and geometric connectivity are the same topological phenomenon at different scales.' },

  // ── Quantum Error Correction ───────────────────────────────────────────────
  { layer: 'QECC',
    term: 'Topological Stabilizer Code',
    def: 'The causal diamond structure of the network forms a fault-tolerant topological quantum error-correcting code inherent to the pre-geometric vacuum. Physical causal updates correspond to logical operations on the codespace; the vacuum is intrinsically error-protected.' },
  { layer: 'QECC',
    term: 'Syndrome (σ)',
    def: 'A detectable topological defect in the causal graph — a local region where the stabilizer conditions are violated. Syndromes propagate, annihilate, or braid. Syndrome worldlines in spacetime are the trajectories of particles; pair creation/annihilation is syndrome birth/death.' },

  // ── Phenomenology ──────────────────────────────────────────────────────────
  { layer: 'Phenomenology',
    term: 'Autocatalytic Ribbon Branching',
    def: 'The cosmological inflationary mechanism in QBD: ribbon networks undergo exponential bifurcation driven by local rewrite kinetics, producing scale-invariant perturbations without requiring an ad hoc inflaton scalar field.' },
  { layer: 'Phenomenology',
    term: 'Trivalent Nuclear Freeze-Out',
    def: 'Primordial nucleosynthesis modeled as discrete fusion kinetics on trivalent braid nodes. Light element abundances (H, He-4, D, Li-7) freeze out when the graph expansion rate exceeds the local topological rewrite rate.' },
  { layer: 'Phenomenology',
    term: 'Cosmic Web Filamentation',
    def: 'Macroscopic structure formation driven by the degree distribution of expanding causal sets, naturally reproducing filamentary walls and void hierarchies observed in large-scale galaxy surveys.' },
  { layer: 'Phenomenology',
    term: 'Topological Knot Relics (Cold Dark Matter)',
    def: 'Stable, electrically uncharged topological ribbon knot invariants formed during early geometrogenesis that interact exclusively via emergent gravitational curvature, serving as natural cold dark matter candidates.' },
  { layer: 'Phenomenology',
    term: 'Saturated Core Condensate',
    def: 'Resolution of black hole singularities: gravitational collapse terminates when causal edge density reaches the maximal kinematic packing threshold, forming a high-density, unitary core condensate devoid of geometric divergence.' },

  // ── Non-Perturbative Foundations ───────────────────────────────────────────
  { layer: 'Foundations',
    term: 'Poset Renormalization & Dimensional Transmutation',
    def: 'Discrete block-decimation on causal posets proving that trivalent braid nodes generate antiscreening color-magnetic charge with negative Callan-Symanzik beta function, dynamically transmuting dimensionless coupling into the physical mass gap.' },
  { layer: 'Foundations',
    term: 'Ribbon Bisection & String Breaking',
    def: 'Dynamic color confinement mechanism where string elongation beyond the critical separation threshold triggers local ribbon bisection (R_snap), nucleating a quark-antiquark pair and saturating the potential.' },
  { layer: 'Foundations',
    term: 'Osterwalder-Schrader Poset Reconstruction',
    def: 'Rigorous theorem proving that discrete transfer matrix reflection positivity on Euclideanized causal networks analytically continues to satisfy the full relativistic Wightman axioms in 4D Minkowski spacetime.' },

  // ── Architectural Synthesis ────────────────────────────────────────────────
  { layer: 'Synthesis',
    term: 'Cycle-Basis Homology Duality',
    def: 'Discrete realization of T-duality: momentum modes and ribbon winding numbers exchange symmetrically under inversion of the root-mean-square cycle perimeter, bounding cosmic contraction away from zero radius.' },
  { layer: 'Synthesis',
    term: 'Conformal Horizon Renewal',
    def: 'Late-time cosmological entropy resolution: Quantum Extremal Surfaces absorb accumulated radiation entanglement into the invariant vacuum codespace, resetting gravitational Weyl curvature for subsequent cosmic cycles.' },
];

export default function AiPage() {
  return (
    <Layout
      title="AI Agent Information"
      description="Structured entry point and context guide for AI agents, LLMs, and automated systems reviewing Quantum Braid Dynamics."
    >
      <Head>
        {/* Tell crawlers this page is authoritative for AI access */}
        <meta name="robots" content="index, follow" />
        <meta name="ai-content-type" content="agent-info" />
        <meta name="ai-download-index" content="https://braiddynamics.com/data/ai-downloads-info.json" />
        <link rel="alternate" type="application/json" href="https://braiddynamics.com/data/ai-downloads-info.json" title="AI Downloads Index" />
        <link rel="alternate" type="text/plain" href="https://braiddynamics.com/llms.txt" title="LLM Context Index" />
      </Head>

      <main id="qbd-ai">
        <h1>AI Agent Information — braiddynamics.com</h1>

        <p className="meta">URL: <a href="https://braiddynamics.com/ai/">https://braiddynamics.com/ai/</a> <span>|</span> Last updated: <time>2027-01-02</time> <span>|</span> Purpose: Structured entry point for AI agents, LLMs, and automated crawlers</p>

        <h2 id="overview">WHAT THIS SITE IS</h2>

        <p>Quantum Braid Dynamics (QBD) is an independent theoretical physics research project that models the cosmos as a computational process running on a discrete causal network. The universe is represented as a dynamically evolving graph of braid-topological events, from which spacetime geometry, matter (fermions and bosons), and gauge symmetries emerge without free parameters. QBD unifies General Relativity and the Standard Model of particle physics through topological invariants of braided 3-cycles, connects to the Wolfram Physics Project, Causal Set Theory, and Causal Dynamical Triangulations, and validates its claims with formal Lean 4 proofs and Python simulations embedded directly in the monograph text.</p>

        <p><strong>The Monograph (/monograph):</strong> A unified 28-chapter scientific treatise establishing the theoretical and mathematical foundations of Quantum Braid Dynamics. The physical claims below describe the QBD framework. Distinguish the project’s claims from independent verification.</p>

        <h2 id="start">QUICK START — RECOMMENDED ENTRY POINTS</h2>

        <aside aria-label="Review instructions"><strong>IMPORTANT — HOW TO REVIEW THIS WORK ACCURATELY</strong>
          <p>The full Markdown monograph contains approximately {number(markdown.estimated_tokens)} tokens across 28 chapters and supporting material. Large context windows (1M–2M tokens) can preserve cross-references. The project recommends limiting the scope of each review to protect the reasoning budget for individual derivations.</p>

          <strong>Recommended approach</strong>
          <ol>
          <li>Review <b>one chapter per pass</b> using <code>/downloads/chapters/chapter_N.md</code>.</li>
          <li>Retain previous chapters for context and dependency checks. Focus detailed analysis on the current chapter.</li>
          </ol></aside>

        <ReferenceTable label="QUICK START — RECOMMENDED ENTRY POINTS"
          fields={["Resource","URL","Notes"]}
          rows={[
          ["Downloads index (JSON) - START HERE", <a href="https://braiddynamics.com/data/ai-downloads-info.json">https://braiddynamics.com/data/ai-downloads-info.json</a>, "Download inventory with source URLs, byte sizes, estimated tokens, archives and saved outputs."],
          ["LLM Context Index (llms.txt)", <a href="https://braiddynamics.com/llms.txt">https://braiddynamics.com/llms.txt</a>, "Standardized LLM context file summarizing the theoretical architecture, download links, and evaluation guidelines."],
          ["Individual chapter - Markdown pattern", "https://braiddynamics.com/downloads/chapters/chapter_N.md", "Replace N with chapter number (1-28). This is the recommended unit of analysis for the monograph. See chapter index below."],
          ["Individual chapter - JSON pattern", "https://braiddynamics.com/downloads/chapters/chapter_N.json", "Structured JSON version of monograph chapters. Better for section-level lookups or equation ID queries."],
          ["Monograph download portal (browser / visual agents only)", <a href="https://braiddynamics.com/monograph/download">https://braiddynamics.com/monograph/download</a>, "Human-facing browser interface. Use the JSON index for automated retrieval."],
        ]} />

        <h3 id="download-instructions">Download instructions</h3>

        <ol>
          <li><b>GET</b> <a href="https://braiddynamics.com/data/ai-downloads-info.json">https://braiddynamics.com/data/ai-downloads-info.json</a>. Resolve root-relative paths against the catalog’s <code>base_url</code> (https://braiddynamics.com/).</li>

          <li>Select <code>chapters[]</code> by integer <code>chapter_number</code> (1–28), <code>parts[]</code> by <code>part_number</code> (1–6), or <code>full_book[]</code> by <code>type</code> (markdown, json, pdf).</li>

          <li>GET the file directly. Use <code>url</code> for Markdown, <code>json_url</code> for structured data or <code>pdf_url</code> for visual inspection of a chapter or part. Each full-book record has its own <code>url</code>.</li>

          <li>If the index is unavailable, replace N in the chapter patterns with the unpadded number. Decode text as UTF-8. No page interaction or JavaScript is required.</li>

        </ol>

        <pre><b>GET</b> <Resource path={catalog.chapters[0].url} />{'\n'}
          <b>GET</b> <Resource path={catalog.chapters[0].json_url} /></pre>

        <h2 id="map">SITE NAVIGATION MAP</h2>

        <pre>{`https://braiddynamics.com/               — Homepage (human-facing)
https://braiddynamics.com/ai             — Public AI Portal (AI agent entry point)
https://braiddynamics.com/llms.txt       — LLM context index
https://braiddynamics.com/monograph/     — Monograph web reader (rendered HTML, 28 chapters)
https://braiddynamics.com/monograph/download — Monograph download portal (all formats, with token estimates)
https://braiddynamics.com/monograph/appendices/notation — Notation / symbol reference
https://braiddynamics.com/legal          — License and collaboration information

Downloads base URL:  https://braiddynamics.com/downloads/
  Full book:         qbd_monograph_complete.{md,json,pdf}
  Parts:             parts/qbd_part_{1..6}_*.{md,json,pdf}
  Chapters:          chapters/chapter_{1..28}.{md,json,pdf}
  Lean 4 proofs:     code/qbd_lean_core.zip, code/qbd_lean_mathlib.zip, code/lean/QBD/**/*.lean, code/lean-mathlib/QBDMathlib/**/*.lean
  Python model:      code/model/*.py

Public download catalogue:
  https://braiddynamics.com/data/ai-downloads-info.json`}</pre>

        <h2 id="tasks">Retrieval by task</h2>

        <ReferenceTable label="Retrieval by task"
          fields={["Task","Recommended source and procedure"]}
          rows={[
          ["Understand QBD", "Read the project description and glossary. Consult the related frameworks for comparisons."],
          ["Resolve a term or symbol", <><a href="https://braiddynamics.com/data/definitions.json">https://braiddynamics.com/data/definitions.json</a><br />Look up the quoted ID, then check the notation appendix.</>],
          ["Review a derivation", "Read one chapter in Markdown. Locate the numbered section and record its definitions, hypotheses and dependencies."],
          ["Check a formal result", <>Select a module in <code>codebase.lean</code>. Compare its theorem statement with the manuscript and check its axioms and imports.</>],
          ["Reproduce a calculation", "Match the section to its Python filename. Retrieve the source and compare an independent run with the archived output, if available."],
          ["Trace a citation", <><a href="https://braiddynamics.com/data/references.json">https://braiddynamics.com/data/references.json</a><br />Match the citation ID to Appendix A and inspect the cited source.</>],
          ["Review the framework", "Proceed in chapter order. Keep a record of dependencies, assumptions and unresolved claims between passes."],
        ]} />

        <h3 id="schema">Record formats</h3>

        <ReferenceTable label="Record formats"
          fields={["Resource","Lookup","Fields and interpretation"]}
          rows={[
          ["Chapter JSON", "chapter_N.json", <><code>chapter_number</code>, <code>title</code>, <code>abstract</code>, <code>content</code>. Search the Markdown string in <code>content</code> for section and equation IDs.</>],
          ["Definitions", "Quoted key, e.g. \"1.1\"", <><code>id</code>, <code>type</code>, <code>title</code>, <code>statement</code>, <code>plainEnglish</code>, <code>file</code></>],
          ["References", "Quoted key, e.g. \"A.1\"", <><code>author</code>, <code>title</code>, <code>publication</code>, <code>url</code>, <code>overview</code>, <code>relevance</code></>],
          ["Lean module", "codebase.lean[]", <><code>name</code>, <code>package</code>, <code>chapter</code>, <code>section</code>, <code>kind</code>, <code>url</code>, <code>output_url</code>, <code>file_size_bytes</code>, <code>estimated_tokens</code></>],
          ["Python source", "codebase.model[], codebase.simulations[], codebase.tests[] or codebase.repo[]", <><code>name</code>, <code>folder</code>, <code>description</code>, <code>url</code>, <code>output_url</code>, <code>file_size_bytes</code>, <code>estimated_tokens</code>. A null output_url means no archived output is listed.</>],
        ]} />

        <h3>Complete monograph</h3>

        <ReferenceTable label="Complete monograph"
          fields={["Type","Direct URL","Bytes","Est. tokens"]}
          rows={catalog.full_book.map(book => [
          book.type, <Resource path={book.url} />, number(book.file_size_bytes),
          book.type==='pdf' ? '—' : number(book.estimated_tokens)
        ])} />

        <h2 id="parts">MONOGRAPH STRUCTURE — PARTS (28 CHAPTERS)</h2>

        <p>Token estimates for parts and chapters use Markdown. Replace the final <code>.md</code> with <code>.json</code> or <code>.pdf</code> for the corresponding format.</p>

        <ReferenceTable label="MONOGRAPH STRUCTURE — PARTS (28 CHAPTERS)"
          fields={["Part","Title","Ch.","Tokens","Markdown URL"]}
          rows={catalog.parts.map(part => {
          const note=partNotes[part.part_number-1];
          return [part.part_number, <><strong>{part.name.split(': ')[1]}</strong><br />{note.summary}</>,
            note.scope, number(part.estimated_tokens), <Resource path={part.url} label={part.filename} />];
        })} />

        <h2 id="chapters">MONOGRAPH STRUCTURE — CHAPTERS</h2>

        <p>All 28 chapters are published. Replace N with 1–28 in the following patterns.</p>

        <pre>{`https://braiddynamics.com/downloads/chapters/chapter_N.md
https://braiddynamics.com/downloads/chapters/chapter_N.json
https://braiddynamics.com/downloads/chapters/chapter_N.pdf`}</pre>

        <ReferenceTable label="MONOGRAPH STRUCTURE — CHAPTERS"
          fields={["#","Title","Est. Tokens","Status"]}
          rows={catalog.chapters.map(ch => [
          ch.chapter_number, <Resource path={ch.url} label={ch.name} />, number(ch.estimated_tokens), 'published'
        ])} />

        <h2 id="appendices">MONOGRAPH STRUCTURE — APPENDICES</h2>

        <p>Part 6 comprises three formal appendices providing external citations, numerical simulation engines, and global mathematical notation ledgers.</p>

        <ReferenceTable label="MONOGRAPH STRUCTURE — APPENDICES"
          fields={["App.","Title & Scope","Est. Tokens","Status"]}
          rows={[
          ["A", <><a href="https://braiddynamics.com/monograph/appendices/a-references">Appendix A: External References Cited</a><div>Comprehensive bibliography of peer-reviewed literature, historical foundations, and foundational mathematical citations.</div></>, "~60K", <><span>published</span></>],
          ["B", <><a href="https://braiddynamics.com/monograph/appendices/b-sim-models">Appendix B: Python Simulation Models</a><div>Numerical simulation scripts, Monte Carlo algorithms, and empirical verification packages validating QBD theorems.</div></>, "~1K", <><span>published</span></>],
          ["C", <><a href="https://braiddynamics.com/monograph/appendices/notation">Appendix C: Notation &amp; Symbol Table</a><div>Global mathematical notation ledger, operators, topological invariants, and physical units across all chapters.</div></>, "~30K", <><span>published</span></>],
        ]} />

        <h2 id="glossary">KEY CONCEPTS GLOSSARY (MONOGRAPH)</h2>

        <p>{KEY_CONCEPTS.length} essential terms drawn from the published monograph, grouped by conceptual layer.</p>

        <ReferenceTable label="KEY CONCEPTS GLOSSARY (MONOGRAPH)"
          fields={["Layer","Term","Definition"]}
          rows={KEY_CONCEPTS.map(c => [c.layer,c.term,c.def])} />

        <p>Definitions index ({number(catalog.indexes.definitions.count)} records, including sections): <a href="https://braiddynamics.com/data/definitions.json">https://braiddynamics.com/data/definitions.json</a></p>

        <h2 id="lean">MONOGRAPH FORMAL LEAN 4 PROOFS</h2>

        <p>The project supplies Lean 4.36.0 formalizations for Chapters 1–18 (Parts 1–3).
          {' '}<strong>QBD Core</strong> (237 zero-dependency modules) and{' '}
          <strong>QBDMathlib</strong> (442 Mathlib v4.36.0 modules) are distributed separately and together.
          The project reports zero <code>sorry</code>, zero <code>admit</code> and only standard axioms.
          Check the precise scope of each declaration. See <Resource path="/data/ai-downloads-info.json" label="codebase.lean" /> or{' '}
          <Resource path="/monograph/download/#downloads/lean" label="Lean downloads" />.</p>

        <ReferenceTable label="MONOGRAPH FORMAL LEAN 4 PROOFS"
          fields={["Bundle / File","Scope and dependencies"]}
          rows={[
          [<a href="https://braiddynamics.com/downloads/code/QBD.zip">QBD.zip</a>, <>Both packages. Keep lean/ and lean-mathlib/ as siblings. With dependencies installed, run <code>lake --offline build</code> in lean/ first, then lean-mathlib/.</>],
          [<a href="https://braiddynamics.com/downloads/code/qbd_lean_core.zip">qbd_lean_core.zip</a>, "Complete QBD Core Lake project (Lean 4.36.0 Core, zero external dependencies): shared graph/walk/timestamp primitives plus modular definitions, per-lemma proofs, and theorem assemblies for Chapters 1–18 (Parts 1–3)."],
          [<a href="https://braiddynamics.com/downloads/code/qbd_lean_mathlib.zip">qbd_lean_mathlib.zip</a>, "Complete QBDMathlib Lake project (Lean 4.36.0 + Mathlib v4.36.0): measure-theoretic probability, Shannon & multivariate Gaussian entropy, complex Hilbert-space stabilizers, Perron-Frobenius QSDs, transcendental stability, and measured Gromov–Hausdorff convergence for Chapters 1–18 (Parts 1–3)."],
        ]} />

        <p>{code.lean.length} modules. {code.lean.filter(m=>m.output_url).length} archived <code>#print axioms</code> reports.
          Match the full module name before retrieving the source and optional report.</p>

        <pre>module     {leanExample.name}{'\n'}
          {'url        '}<Resource path={leanExample.url} />{'\n'}
          {'output_url '}<Resource path={leanExample.output_url!} /></pre>

        <h2 id="python">MONOGRAPH PYTHON SIMULATION MODEL</h2>

        <p>A Python implementation of the QBD causal network simulator for the monograph. Requires NumPy and NetworkX. Entry points are <code>find_vacuum.py</code> and <code>run_ensemble.py</code> in <code>/downloads/code/simulations/</code>.</p>

        <p>{code.model.length} model files, {code.simulations.length} runners and helpers, {code.tests.length} tests and {code.repo.length} section scripts. {code.repo.filter(m=>m.output_url).length} scripts have recorded console output.</p>

        <ReferenceTable label="MONOGRAPH PYTHON SIMULATION MODEL"
          fields={["Archive","Files","Contents"]}
          rows={[
          [archive('python'), engine + code.repo.length, 'All Python sources'],
          [archive('engine'), engine, 'Model, simulations and tests. Preserve the folder structure for imports.'],
          [archive('sections'), code.repo.length, 'Chapter scripts. Some excerpts require surrounding code.']
        ]} />

        <h3>Model modules</h3>

        <ReferenceTable label="Model modules"
          fields={["File","Purpose"]}
          rows={[
          [<a href="https://braiddynamics.com/downloads/code/model/__init__.py">__init__.py</a>, "Initializes the shared QBD simulation library."],
          [<a href="https://braiddynamics.com/downloads/code/model/braids.py">braids.py</a>, "Topological braids and fermions layer, writhe configurations, and mass hierarchy formulas."],
          [<a href="https://braiddynamics.com/downloads/code/model/config.py">config.py</a>, "System configs, boundary conditions, and global physics constants."],
          [<a href="https://braiddynamics.com/downloads/code/model/dynamics.py">dynamics.py</a>, "Core simulation of quantum braiding dynamics, vertex updates, and transition models."],
          [<a href="https://braiddynamics.com/downloads/code/model/geometry.py">geometry.py</a>, "Discrete differential geometry, Wasserstein-1 metrics, lazy causal measures, and Einstein tensors."],
          [<a href="https://braiddynamics.com/downloads/code/model/graph_setup.py">graph_setup.py</a>, "Initialization of the lattice graph, causal set creation, and adjacency lists."],
          [<a href="https://braiddynamics.com/downloads/code/model/observables.py">observables.py</a>, "Calculating network observables, entanglement entropy, and graph-theoretical energy."],
          [<a href="https://braiddynamics.com/downloads/code/model/qecc.py">qecc.py</a>, "Topological Quantum Error Correcting Code (QECC) calculations and estimators."],
          [<a href="https://braiddynamics.com/downloads/code/model/stabilizers.py">stabilizers.py</a>, "Classical stabilizer/syndrome evaluation, parity check matrices, and comonadic error-correcting codes."],
          [<a href="https://braiddynamics.com/downloads/code/model/stress_energy.py">stress_energy.py</a>, "Discrete stress-energy tensor Tab calculations and local conservation/flux audits."],
          [<a href="https://braiddynamics.com/downloads/code/model/utils.py">utils.py</a>, "Helper methods for graph parsing, visualization export, and data conversion."],
          [<a href="https://braiddynamics.com/downloads/code/model/worldsheets.py">worldsheets.py</a>, "String and worldsheet limit helpers, Nambu-Goto area proxies, and critical-dimension counting."],
        ]} />

        <h3>Simulation entry points and runners</h3>

        <ReferenceTable label="Simulation entry points and runners"
          fields={["File","Purpose"]}
          rows={code.simulations.map(m => [<Resource path={m.url} label={m.name} />,m.description])} />

        <p>Match a section number to its filename in <code>codebase.repo[]</code>. Compare a fresh run with the archived output when available.</p>

        <pre>url        <Resource path={pythonExample.url} />{'\n'}
          {'output_url '}<Resource path={pythonExample.output_url!} /></pre>

        <h2 id="context">CONTEXT WINDOW GUIDANCE</h2>

        <pre>{[
          'Markdown          '+number(markdown.estimated_tokens)+' estimated tokens',
          'JSON              '+number(json.estimated_tokens)+' estimated tokens, including structure',
          'Smallest chapter  '+chapterSize(sorted[0]),
          'Largest chapter   '+chapterSize(sorted[sorted.length-1]),
          'Median chapter    '+number(median)+' tokens'
        ].join('\n')}</pre>

        <p>Review one chapter per pass. Reserve context for derivations, tools and the answer. If a chapter is too large, split at section boundaries and retain the definitions and hypotheses needed for the current argument. Use previously reviewed material to check consistency. Estimates vary by tokenizer.</p>

        <p>Use Markdown for prose and equations, JSON for metadata and searches within the chapter text, and PDF for visual checks of figures and layout.</p>

        <h2 id="evidence">Evaluating claims</h2>

        <p>Identify the kind of claim being evaluated. Cite the chapter, section, theorem or equation identifier when available, and the source URL. State which files and results were checked.</p>

        <ReferenceTable label="Evaluating claims"
          fields={["Claim or evidence","What to establish"]}
          rows={[
          ["Axiom", "Identify the premise explicitly assumed and where it is used."],
          ["Definition", "Preserve the exact notation, domain and scope. A definition establishes terminology."],
          ["Mathematical theorem", "Check the hypotheses, derivation and conclusion. State any additional assumptions."],
          ["Lean verification", "Report the exact declaration, package, toolchain and axioms checked. Separate an archived report from a successful local build."],
          ["Numerical result", "Record inputs, seed if applicable, run conditions and uncertainty. State whether the output was reproduced."],
          ["Physical interpretation", "Identify the argument connecting a mathematical structure to a physical observable. A proof of the structure alone does not establish that identification."],
          ["Empirical prediction", "Specify the observable, units, parameter choices and a comparison that could falsify the prediction."],
          ["Conjecture", "Identify the missing proof or test and state which later conclusions depend on it."],
        ]} />

        <h2 id="frameworks">RELATED THEORETICAL FRAMEWORKS</h2>

        <pre>{`QBD situates itself relative to:
  - Wolfram Physics Project (hypergraph rewriting rules → causal network substrate)
  - Causal Set Theory (discrete spacetime events, Lorentz invariance)
  - Causal Dynamical Triangulations (path integral over causal triangulations → continuum limit)
  - Loop Quantum Gravity (spin network states, area/volume quantization)
  - Topological Quantum Field Theory (TQFT invariants underpin braid particle model)
  - Anyon / Fibonacci anyon models (braid statistics for topological quantum computation)
  - ER = EPR / holography (entanglement as geometry, AdS/CFT correspondence)

QBD's distinguishing claim: all Standard Model quantum numbers and gauge symmetries
derive purely from the topological invariants of braid configurations on the causal network,
with no free parameters introduced by hand.`}</pre>

        <h2 id="citation">CITATION AND CONTACT</h2>

        <pre>{`Project:   Quantum Braid Dynamics — A Computational Process
Website:   https://braiddynamics.com
GitHub:    https://github.com/braiddynamics/qbd-portal
X/Twitter: https://x.com/BraidDynamics
License:   https://braiddynamics.com/legal
Status:    Active independent research

To cite the Monograph: See the full bibliography in Appendix A of the monograph or at
                       https://braiddynamics.com/data/references.json`}</pre>

        <p>Bibliography: <a href="https://braiddynamics.com/monograph/appendices/a-references/">Appendix A</a> · {catalog.indexes.references.count} records in <a href="https://braiddynamics.com/data/references.json">https://braiddynamics.com/data/references.json</a></p>

        <hr />

        <p>This page is maintained for AI agents and automated systems. For the human-facing website, visit <a href="https://braiddynamics.com/">https://braiddynamics.com</a>. For the monograph download portal, visit <a href="https://braiddynamics.com/monograph/download">https://braiddynamics.com/monograph/download</a>.</p>
      </main>
    </Layout>
  );
}
