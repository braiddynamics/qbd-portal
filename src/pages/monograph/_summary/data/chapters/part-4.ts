import { ChapterData } from '../../types';

export const part4Chapters: ChapterData[] = [
  {
    num: 19,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Big Kindling",
    taxonomy: "Inflation",
    status: "Complete",
    leanProofs: 0,
    pythonSims: 12,
    executiveEvaluation: "A tunneling closure seeds a burst of triangles on a fixed tree. The chapter compares expansion of volume and pair distances and identifies the additional requirements for accelerated growth and a four-dimensional limit.",
    breakdowns: [
      {
        title: "19.1 Primordial Ignition",
        content: "Counts first-rewrite triangles and derives the probability of a causal circuit after a single tunneling closure."
      },
      {
        title: "19.2 Scaling Relation",
        content: "Relates volume to cycle count, bounds shortcut effects on separation and compares speeds over calibrated proper intervals."
      },
      {
        title: "19.3 Dimensional Emergence",
        content: "Derives conditional metric and spectral dimensions and tests the spatial growth hypothesis on the first slice."
      },
      {
        title: "19.4 Evolution after Nucleation",
        content: "Derives the second-rewrite density, bounds causal survival through the third batch and tests for constant fractional growth."
      },
      {
        title: "19.5 Causal History and Regional Uniformity",
        content: "Compares regional triangle counts after two rewrites and tests transport across the root."
      },
      {
        title: "19.6 Overdense Bottleneck Inflation and Spectral Red Tilt",
        content: "Couples Master Equation rewrites to excess-stress fresh-vertex nucleation on the overdense branch, deriving a parameter-free bottleneck, graceful exit, and Starobinsky-class tilt."
      },
      {
        title: "19.7 Flatness, Post-Exit Relaxation, and Radiation-Era Handoff",
        content: "Quantifies nonlinear curvature dilution across the bottleneck, local attractor stability, and the exact radiation-era continuation into Chapter 20."
      },
      {
        title: "19.8 Formal Synthesis",
        content: "Collects the relations between ignition, expansion, fluctuations and relaxation."
      }
    ],
    specialists: [
      {
        area: "For Quantum Cosmologists",
        text: "The volume law quantifies how fast the vertex population must grow to support the calibrated Hubble rate."
      },
      {
        area: "For Cosmic Inflation Experts",
        text: "At bottleneck gap η₀ = 10⁻⁷, the overdense plateau yields 514.92 e-folds, nₛ ≈ 0.965292, r ≈ 5.387 × 10⁻⁴ at N = 55, and 47.52 decades of curvature dilution over the final 55 e-folds (51.86 over 60)."
      },
      {
        area: "For Numerical Physicists",
        text: "The calculations compare regional count fluctuations, integrate the calibrated exit spectrum and check the density relaxation rate."
      }
    ],
    analogy: "A small patch of a sphere looks flatter as its radius grows. Here the measuring patch also grows, so the ratio of the two lengths determines the apparent curvature.",
    link: "/monograph/output/inflation/19.1",
    style: "C",
    image: {
      src: "/img/vacuum_stabilizer_code.png",
      alt: "Figure 4.1: Topological Vacuum Code Stability",
      description: "This professional schematic shows how the stabilizer code operator protects relational vacuum networks from defect decay and mathematical inconsistencies.",
      math: "\\mathcal{H}_{codespace} \\cong \\text{Stabilizer QECC}"
    },
    definitions: [
      {
        term: "Branching Inflation",
        definition: "The rapid, geometric branching process of poset nodes that inflates the network's dimension without needing inflaton fields."
      },
      {
        term: "De Sitter Phase",
        definition: "The emergent cosmological geometry resembling de Sitter expansion, driven by parallel update feedbacks."
      }
    ],
    historicalCallout: {
      title: "Guth's Cosmic Horizon",
      text: "Alan Guth proposed cosmic inflation to explain why distant regions of the universe have identical temperatures. QBD resolves this topologically: the rapid branching of causal sets allows the entire pre-geometric universe to remain casually connected."
    }
  },
  {
    num: 20,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Hot Universe",
    taxonomy: "Nucleosynthesis",
    status: "Complete",
    leanProofs: 0,
    pythonSims: 7,
    executiveEvaluation: "Reheating, strong-washout leptogenesis, baryon octet mass splittings, and six-species kinetic BBN are solved dynamically from Chapter 19's locked exit state without fitted efficiencies or threshold knobs.",
    breakdowns: [
      {
        title: "20.1 Reheating",
        content: "Integrates coupled Friedmann-Master Equation relaxation from Chapter 19's exit clock, yielding T_RH ≈ 1.61 × 10¹⁵ GeV within 3% of the exact ε₁ = 2 radiation join."
      },
      {
        title: "20.2 Baryogenesis",
        content: "Solves strong-washout two-flavor Boltzmann ODEs with Z₃ phase δ = 2π/3, rank-5 sphaleron equilibrium (28/79), and three-generation ordering under Chapter 9's friction ceiling."
      },
      {
        title: "20.3 Hadron Mass Splitting",
        content: "Proves the isospin no-go and pair-credit counterexample on Ξ⁻ − Ξ⁰, then derives all three octet isodoublets via RG-matched constituent splitting and color-hyperfine interactions."
      },
      {
        title: "20.4 Primordial Nucleosynthesis",
        content: "Integrates a knob-free six-species kinetic BBN network with conserved baryon dilution η(T) and analytic Jacobian, yielding Born-level Y_p = 0.24184 and D/H = 3.364 × 10⁻⁵."
      },
      {
        title: "20.5 Formal Synthesis",
        content: "Synthesizes primordial matter abundance and nucleosynthesis into a unified closing ledger and table of symbols."
      }
    ],
    specialists: [
      {
        area: "For Nuclear Astrophysicists",
        text: "Baryon-to-photon ratio is computed relationally, providing an elegant topological resolution to baryogenesis and primordial abundance anomalies."
      },
      {
        area: "For Early Universe Theorists",
        text: "Reheating is derived as the thermal release of pre-geometric kinetic energy during update speed deceleration."
      },
      {
        area: "For Particle Astrophysicists",
        text: "Heavy braid defect decay paths predict the exact primordial matter-to-antimatter abundance ratio."
      }
    ],
    analogy: "Cooking soup: as the hot liquid cools, fat droplets naturally group together and form solid, distinct globules. The early universe cooling lets energy settle into stable particle braids.",
    link: "/monograph/output/nucleosynthesis/20.1",
    style: "D",
    definitions: [
      {
        term: "Primordial Reheating",
        definition: "The thermal release of pre-geometric kinetic energy as local heat during early update speed deceleration."
      },
      {
        term: "Matter-Antimatter Asymmetry",
        definition: "The slight primordial matter excess arising naturally from the chirality bias of local braid swap transitions."
      }
    ],
    historicalCallout: {
      title: "Gamow's Hot Universe",
      text: "George Gamow calculated how elements synthesized during the hot Big Bang. QBD derives element abundance topologically: as update speeds slow down, pre-geometric energy nucleates into stable, knotted tripartite braids."
    }
  },
  {
    num: 21,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Dark Sector",
    taxonomy: "Relics",
    status: "Complete",
    leanProofs: 0,
    pythonSims: 3,
    executiveEvaluation: "Gauge-sterile 4-strand braid relics (D_4, m_B4 = 16/3 m_p) and null-cone-sequestered unimodular dark energy (N_f^max = 4.77e122) establish the cosmological dark sector before structure formation.",
    breakdowns: [
      {
        title: "21.1 Dark Matter",
        content: "Selects the 4-strand closure D_4 via its prime tripartite core T(3,4), derives m_B4 = (16/3)m_p = 5.0041 GeV, contrasts sphaleron portals against cogenesis, and verifies Bullet Cluster compliance."
      },
      {
        title: "21.2 Dark Energy",
        content: "Proves null-cone UV sequestering of local vacuum stress, fixes w = -1 via global unimodular gravity, and maps rho_Lambda to de Sitter binary-plaquette capacity N_f^max = 4.77e122."
      },
      {
        title: "21.3 Cosmic Coincidence",
        content: "Derives the exact flat-LambdaCDM matter-dark-energy crossover age and 18.19 Gyr coexistence plateau from the dynamical phase flow."
      },
      {
        title: "21.4 Formal Synthesis",
        content: "Synthesizes 4-strand dark relics, null-cone UV sequestering, unimodular horizon capacity, and cosmic coincidence before handing off to Linear Cosmology."
      }
    ],
    specialists: [
      {
        area: "For Dark Matter Physicists",
        text: "Deleting the fixed sterile strand from D_4 exposes the prime tripartite core T(3,4) = 8_19, certifying br(D_4) = 4, exact 3-strand gauge sterility, and sigma/m_B4 << 1 cm^2/g."
      },
      {
        area: "For Relic Theorists",
        text: "Null-cone emergent gravity sequesters local Planck-scale Master Equation vacuum stress identically, leaving Lambda_eff as a global unimodular constant (w = -1) matching Sorkin four-volume scaling."
      },
      {
        area: "For Cosmologists",
        text: "Deriving Omega_c/Omega_b = 16/3 and exact w = -1 prior to recombination fixes the homogeneous dark-sector inventory for Chapter 22's CMB and matter power spectrum."
      }
    ],
    analogy: "Missing bricks in a brick wall. The gauge-sterile 4-strand knots carry no electromagnetic charge, yet they still shape the gravitational architecture of the cosmos.",
    link: "/monograph/output/relics/21.1",
    style: "A",
    definitions: [
      {
        term: "4-Strand Dark Relic (B_4)",
        definition: "Homologically protected, gauge-sterile 4-strand braid defects surviving as asymmetric cold dark matter."
      },
      {
        term: "Master Equation Vacuum Pressure",
        definition: "Stationary negative isotropic pressure sustained by unpinned 3-cycle creation at the homeostatic attractor."
      }
    ],
    historicalCallout: {
      title: "Peebles' Vacuum Cosmology",
      text: "Jim Peebles pioneered modern cosmological models of dark matter and dark energy. QBD provides a pre-geometric origin for both: gauge-sterile 4-strand relics and stationary Master Equation vacuum pressure."
    }
  },
  {
    num: 22,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Linear Cosmology and the Matter Spectrum",
    taxonomy: "Cosmology",
    status: "Complete",
    leanProofs: 0,
    pythonSims: 9,
    executiveEvaluation: "First-principles Newtonian-gauge Einstein-Boltzmann integration propagates Chapters 19-21 through recombination, visibility-averaged Silk damping, CMB acoustic peaks (ell = 220, 530, 810), and the linear matter power spectrum (sigma_8 = 0.8221 -> 0.8114 with massive neutrinos, r_BAO = 151.25 Mpc).",
    breakdowns: [
      {
        title: "22.1 Primordial Plasma",
        content: "Computes Peebles hydrogen recombination kinetics, optical depth, and photon visibility in redshift and conformal time."
      },
      {
        title: "22.2 Acoustic Oscillations and Angular Projection",
        content: "Derives visibility-averaged Silk damping (ell_D,eff = 1636.9, alpha_eff = 1.410) and Nyquist-resolved line-of-sight CMB peaks (220, 530, 810) directly from Einstein-Boltzmann ODEs."
      },
      {
        title: "22.3 Dark Matter Scaffolding and Baryonic Catch-Up",
        content: "Unites collisionless B_4 decoupling, Meszaros equality growth, Jeans collapse, and baryonic catch-up inside the coupled transfer hierarchy."
      },
      {
        title: "22.4 Matter Power Spectrum and Observational Tests",
        content: "Predicts P_m(k), sigma_8, and the real-space BAO peak directly from Chapter 19's A_s without Eisenstein-Hu fits, alongside Lyman-alpha projection and the smoothed tidal Hessian."
      },
      {
        title: "22.5 Formal Synthesis",
        content: "Synthesizes first-principles linear cosmology and hands off the smoothed tidal covariance to nonlinear collapse in Chapter 23."
      },
    ],
    specialists: [
      {
        area: "For Cosmologists",
        text: "The visibility and drag integrals distinguish photon decoupling from the end of baryon drag."
      },
      {
        area: "For Structure Formation Researchers",
        text: "The matter spectrum fixes the trace variance of the smoothed initial deformation tensor."
      },
    ],
    analogy: "A sound wave travels farther if the medium supports it for longer.",
    link: "/monograph/output/web/22.1",
    style: "E",
    sandbox: "timeline",
    definitions: [
      {
        term: "Sound horizon",
        definition: "The comoving distance a sound wave travels before a specified epoch."
      }
    ],
    historicalCallout: {
      title: "Acoustic scales",
      text: "The acoustic scale appears in both the microwave sky and the spatial correlations of matter."
    }
  },
  {
    num: 23,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Nonlinear Structure and the Cosmic Web",
    taxonomy: "Structure",
    status: "Complete",
    leanProofs: 0,
    pythonSims: 6,
    executiveEvaluation: "Derives anisotropic Doroshkevich collapse, self-consistent 1D Vlasov-Poisson sheet binding, adiabatic void vacuum locking, exact 3D periodic cancellation and converged GR curved-volume LTB backreaction (+1.44e-8), and falsifiable Milky Way halo bounds on heavy B5 relics.",
    breakdowns: [
      {
        title: "23.1 Deformation and Anisotropic Caustic Collapse",
        content: "Derives the isotropic 1/15 tidal covariance, normalized Doroshkevich eigenvalue spectrum, and finite-time reachable caustic counts."
      },
      {
        title: "23.2 Multistream Transport and Graph Regularization",
        content: "Proves weak multistream momentum balance, positive velocity-dispersion stress, 1D Vlasov-Poisson pancake binding, Hall cell-capacity feasibility, and the 115-decade caustic-to-Planck gap."
      },
      {
        title: "23.3 Void Dynamics and Vacuum Relaxation",
        content: "Proves adiabatic void cycle locking (|rho_void - rho*| <= 4.37e-56) under the locked drift clock alongside 1265-shell spherical void evacuation."
      },
      {
        title: "23.4 Spatial Averaging and Kinematic Backreaction",
        content: "Proves exact 3D periodic cosmic-web cancellation (s = 1) and consistent-IBP GR curved-volume LTB backreaction converging to Omega_Q = +1.4385e-8."
      },
      {
        title: "23.5 Energetic Relic Production and Propagation",
        content: "Establishes the B5 -> B4 + B3 strand-count obstruction, locked m_B4 = (16/3) m_p recoil, gravitational P4 proxy (~6.5e-66), 998.7x Milky Way halo dominance, and Auger bound tau_5/f_5 >= 3.27e30 s."
      },
      {
        title: "23.6 Formal Synthesis",
        content: "Consolidates nonlinear cosmic-web collapse, void locking, relativistic averaging, and halo relic bounds ahead of Chapter 24."
      },
    ],
    specialists: [
      {
        area: "For Cosmologists",
        text: "The comparison of shear and expansion variance depends on the averaging domain."
      },
      {
        area: "For Particle Astrophysicists",
        text: "The propagation model distinguishes the relic carrier from its air-shower secondaries."
      },
    ],
    analogy: "A fold in a sheet can place several layers above the same point.",
    link: "/monograph/output/structure/23.1",
    style: "E",
    sandbox: "timeline",
    definitions: [
      {
        term: "Caustic",
        definition: "A location where the displacement map has a singular Jacobian."
      }
    ],
    historicalCallout: {
      title: "The Zel’dovich approximation",
      text: "A displacement field describes the approach to the first crossing of matter trajectories."
    }
  },
  {
    num: 24,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Gravitational Extremes",
    taxonomy: "Extremes",
    status: "Theoretical Model",
    leanProofs: 0,
    pythonSims: 5,
    executiveEvaluation: "Interval calculations distinguish stable and unstable radial modes for two stars with the same quadratic equation of state.",
    breakdowns: [
      {
        title: "24.1 Degenerate Matter and Certified Radial Stability",
        content: "Bounds the lowest squared radial frequency at two central densities and locates a numerical mass maximum separately."
      },
      {
        title: "24.2 Relativistic Core Arrest and Discrete Curvature",
        content: "Bounds discrete curvature and derives a finite-radius bounce for homogeneous dust under a squared-reciprocal gravitational coupling."
      },
      {
        title: "24.3 Matched Exterior, Horizons, and Entropy Capacity",
        content: "Matches the moving core to a spherical exterior, classifies its horizons and bounds the entropy of calibrated binary faces."
      },
      {
        title: "24.4 Near-Extremal Evaporation and Horizon Entropy Crossing",
        content: "Derives the inverse-time decay of excess mass and determines when two proposed entropy branches cross before the limiting area is reached."
      },
      {
        title: "24.5 Flagged External-Memory Recovery on the Moving Cut",
        content: "Tracks a routed qubit through two ticks and proves when external memory preserves its correlations with a reference."
      },
      {
        title: "24.6 Formal Synthesis",
        content: "Indexes the notation for stellar stability, core collapse, horizon geometry, evaporation and quantum recovery."
      }
    ],
    specialists: [
      {
        area: "For Relativists",
        text: "The radial comparison uses the same cold equation of state in equilibrium and in the perturbation operator."
      },
      {
        area: "For Numerical Analysts",
        text: "Outward rounding encloses the pressure surface before the radial coordinate is normalized."
      }
    ],
    analogy: "A radial oscillation tests whether a compressed star returns toward equilibrium or moves farther away.",
    link: "/monograph/output/extremes/24.1",
    style: "B",
    definitions: [
      {
        term: "Fundamental radial mode",
        definition: "The radial oscillation with the lowest squared frequency."
      }
    ],
    historicalCallout: {
      title: "Relativistic hydrostatics",
      text: "The Tolman–Oppenheimer–Volkoff equations couple the pressure profile of a spherical star to its enclosed gravitational mass."
    }
  },
  {
    num: 25,
    part: "Part IV: Phenomenological Consequences (The Output)",
    title: "Quantum Condensates",
    taxonomy: "Condensates",
    status: "Theoretical Model",
    leanProofs: 0,
    pythonSims: 3,
    executiveEvaluation: "Charged condensates provide a setting for comparing static magnetic screening with the dynamics of phase slips.",
    breakdowns: [
      {
        title: "25.1 Charged Pair Stiffness, Discrete Screening, and Fluxoid Quantization",
        content: "Derives the discrete London profile and distinguishes magnetic flux from the integer fluxoid of a charged condensate."
      },
      {
        title: "25.2 Integer Curls and Relative Gibbs Weights",
        content: "Integrates the gauge field and bounds the probability of a large connected vortex component at a specified vertex."
      },
      {
        title: "25.3 Local Vortex Slip Dynamics and Linear Resistivity",
        content: "Bounds the slip contribution to linear resistivity as the smaller transverse dimension grows."
      },
      {
        title: "25.4 Formal Synthesis",
        content: "Indexes the notation for magnetic screening, integer vortex weights and the linear response of the phase-slip channel."
      }
    ],
    specialists: [
      {
        area: "For Condensed Matter Physicists",
        text: "The screening model relates penetration depth to pair density, charge and effective mass."
      },
      {
        area: "For Quantum Information Researchers",
        text: "A parity readout identifies winding counts that differ by two. The transport model keeps the signed integer count."
      }
    ],
    analogy: "A closed contour records how many turns the phase makes around a hole in a specimen.",
    link: "/monograph/output/condensates/25.1",
    style: "B",
    definitions: [
      {
        term: "Penetration depth",
        definition: "The distance over which an exponential magnetic profile falls by a factor of e."
      }
    ],
    historicalCallout: {
      title: "London screening",
      text: "The London equations describe the decay of a static magnetic field inside a superconductor."
    }
  }
];
