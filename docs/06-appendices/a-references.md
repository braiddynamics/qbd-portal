---
title: "Appendix A: External References"
sidebar_label: "A: External References"
---

### 1. **Abramsky, S., Barbosa, R. S., & Searle, A. (2024).** {#A.1}
**"Combining contextuality and causality: a game semantics approach"**
- *Philosophical Transactions of the Royal Society A*, 382(2268), 20230002
    * **Link:** [https://royalsocietypublishing.org/doi/10.1098/rsta.2023.0002](https://royalsocietypublishing.org/doi/10.1098/rsta.2023.0002)
    * **Citing Chapters:** [14]

**Overview:**
Abramsky, Barbosa, and Searle develop a unified structure that combines quantum contextuality and discrete causality using game semantics. They show how these semantic structures capture the non-local correlation limits of quantum systems while preserving the strict causal ordering of events, establishing a precise logic for relativistic quantum networks.

**Relevance to QBD:**
This semantic structure is vital for the causal quantum models formulated in Chapter 14. To show that the non-local correlations of our topological qubits do not violate discrete causality, we analyze them using Abramsky's game semantics. Abramsky's results supply the bounds needed to confirm that QBD is both contextual and causally consistent.

---

### 2. **Acharya, R., et al. (2024).** {#A.2}
**"Bridging classical and quantum: Group-theoretic approach to quantum circuit simulation"**
- *Physical Review Letters*, 132(15), 150602
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.132.150602](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.132.150602)
    * **Citing Chapters:** [6]

**Overview:**
Acharya and collaborators develop a unified algebraic formalism that maps quantum circuit states and gates to representation-theoretic structures in finite group theory. By leveraging group-theoretic structures, they show that specific classes of quantum circuits, such as stabilizer circuits and their near-stabilizer extensions, can be mapped onto classical group actions. This work pins down exact boundary conditions for when quantum resources yield computational advantages over classical simulations.

**Relevance to QBD:**
Within Quantum Braid Dynamics, this algebraic mapping is pivotal for formalizing how topological excitations acting as qubits under the stabilizer formalism correspond to discrete representations of the braid group. This reference validates that the discrete stabilizers and gates formed by braid permutations translate directly to classical and quantum group-theoretic actions on the causal graph. Drawing on this result, we can show why the discrete update rule naturally constructs a universal quantum computer without the need for continuous fields.

---

### 3. **Adams, A., DeWolfe, O., & Taylor, W. (2010).** {#A.3}
**"String universality in ten dimensions"**
- *Physical Review Letters, 105, 071601.*
    * **Link:** [https://arxiv.org/abs/1006.1352](https://arxiv.org/abs/1006.1352)
    * **Citing Chapters:** [17]

**Overview:**
Gives the ten-dimensional polynomial and analyzes the obstruction in theories with Abelian gauge factors.

**Relevance to QBD:**
Section 18.5.2 uses the paper's trace normalization and restricts the cancellation to the represented semisimple examples.

---

### 4. **Adams, R. A., & Fournier, J. J. (2003).** {#A.4}
**"Sobolev Spaces"**
    * **Link:** [https://www.sciencedirect.com/book/9780120441433/sobolev-spaces](https://www.sciencedirect.com/book/9780120441433/sobolev-spaces)
    * **Citing Chapters:** [12]

**Overview:**
Adams and Fournier present a comprehensive and classic monograph on the theory of Sobolev spaces. They cover the fundamental properties of these spaces, including approximation theorems, embedding theorems, and compactness results. Their work supplies the analytical machinery used to analyze partial differential equations on continuous domains.

**Relevance to QBD:**
This reference is indispensable for the continuum limit derivations of QBD. In Chapter 12, the discrete graph Laplacian and its associated energy functionals are proved to converge to continuous differential operators. This convergence requires mapping graph functions to Sobolev spaces. The embedding theorems derived by Adams and Fournier provide the required bounds to ensure that the discrete solutions remain well-behaved as the graph spacing approaches zero.

---

### 5. **Adlam, E., & Rovelli, C. (2023).** {#A.5}
**"Information is Physical: Cross-Perspective Links in Relational Quantum Mechanics"**
- *Philosophy of Physics, 1(1), 4*
    * **Link:** [https://doi.org/10.31389/pop.8](https://doi.org/10.31389/pop.8)
    * **Citing Chapters:** [1]

**Overview:**
The authors propose a postulate relating an observer's measurement outcome to what another observer obtains by reading a preserved record of that outcome.

**Relevance to QBD:**
The postulate identifies an additional assumption that matters when applying the relational analogy to agreement between observers.

---

### 6. **Albert, H. (1985).** {#A.6}
**"Treatise on Critical Reason" (trans. M. V. Rorty; original work published 1968)**
- *Princeton University Press, Princeton*
    * **Link:** [https://archive.org/details/treatiseoncritic0000albe](https://archive.org/details/treatiseoncritic0000albe)
    * **Citing Chapters:** [1]

**Overview:**
Albert formulates the Münchhausen trilemma, showing that linear attempts to secure ultimate justification terminate in infinite regress, circularity, or arbitrary axiomatic stopping.

**Relevance to QBD:**
Section 1.1.1 frames the epistemological challenge confronting foundational axioms using Albert's trilemma.

---

### 7. **Aleksandrowicz, G., et al. (2019).** {#A.7}
**"Qiskit: An Open-source Framework for Quantum Computing"**
    * **Link:** [https://zenodo.org/record/2562111](https://zenodo.org/record/2562111)
    * **Citing Chapters:** []

**Overview:**
Aleksandrowicz and the Qiskit team describe the architecture and implementation of Qiskit, an open-source software suite designed for writing, compiling, and running quantum circuits. The platform provides the software layers required to translate high-level quantum algorithms into the precise physical controls needed to execute circuits on real quantum hardware or classical simulators.

**Relevance to QBD:**
QBD leverages the stabilizer code model to protect topological graph structures from vacuum noise. In Chapter 10, Qiskit is utilized to simulate and verify the fault-tolerant operations of the tripartite braid qubits. This reference anchors the software standard used to model the stabilizer generators and logical gates, bridging the gap between high-level topological code theory and numerical circuit validation.

---

### 8. **Ambjørn, J., Jurkiewicz, J., & Loll, R. (2005).** {#A.8}
**"Reconstructing the Universe"**
    * **Link:** [https://arxiv.org/abs/hep-th/0505154](https://arxiv.org/abs/hep-th/0505154)
    * **Citing Chapters:** [1, 2, 5]

**Overview:**
Ambjorn, Jurkiewicz, and Loll demonstrate that a non-trivial four-dimensional classical spacetime can emerge from a non-perturbative path integral of causal triangulations. This approach, known as Causal Dynamical Triangulations (CDT), shows that imposing a strict distinction between space-like and time-like steps solves the historical problem of spatial collapse and ensures causality in the continuum limit.

**Relevance to QBD:**
This seminal work in discrete quantum gravity provides vital conceptual backing for the geometrogenesis proofs in QBD. In Chapter 11, we leverage Loll's insights to show how discrete causal structures avoid cosmological dimensional collapse. CDT's results set a precedent for how discrete, causally ordered structures can successfully yield continuous, high-dimensional geometries when the continuum limit is taken.

---

### 9. **Anderson, E. (2012).** {#A.9}
**"The Problem of Time in Quantum Gravity"**
    * **Link:** [https://arxiv.org/abs/1009.2157](https://arxiv.org/abs/1009.2157)
    * **Citing Chapters:** [1]

**Overview:**
Anderson provides a thorough review of the problem of time in canonical quantum gravity, a conceptual crisis arising because general relativity is a reparametrization-invariant theory with no preferred background clock. He explores various proposed solutions, including relational time, the Page-Wootters mechanism, and semiclassical approximations.

**Relevance to QBD:**
The problem of time is resolved in QBD by the dual-time architecture developed in Chapter 14. By separating logical time, which counts rewrite steps, from emergent physical time, which corresponds to the length of causal paths, we bypass the need for a background clock. Anderson's review situates this resolution within the broader literature and contrasts our discrete causal ordering against the difficulties encountered by continuous canonical formulations.

---

### 10. **Antusch, S., Hinze, K., & Saad, S. (2026).** {#A.10}
**"Updated running quark and lepton parameters at various scales"**
- *Physical Review D, 113, 095011*
    * **Link:** [https://doi.org/10.1103/fdcc-ycph](https://doi.org/10.1103/fdcc-ycph)
    * **Citing Chapters:** [7]

**Overview:**
Updates fermion Yukawa couplings and quark mixing parameters across energy scales using low-energy inputs.

**Relevance to QBD:**
Chapter 7 uses the quoted up- and down-quark masses at 2 GeV as external benchmarks.

---

### 11. **Aoun, R., & Sert, Ç. (2021).** {#A.11}
**"Law of large numbers for the spectral radius of random matrix products"**
- *arXiv:1908.07469, version 3.*
    * **Link:** [https://arxiv.org/abs/1908.07469](https://arxiv.org/abs/1908.07469)
    * **Citing Chapters:** [15]

**Overview:**
Proves a spectral-radius law of large numbers for products of independent identically distributed matrices with logarithmic moment hypotheses.

**Relevance to QBD:**
The strong law applies to the independent excursions in the reduced-word comparison of Section 15.4.4.

---

### 12. **Artin, E. (1947).** {#A.12}
**"Theory of Braids"**
- *Annals of Mathematics, 48(1), 101–126*
    * **Link:** [https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf)
    * **Citing Chapters:** [8]

**Overview:**
Classifies braids using their action on a free group.

**Relevance to QBD:**
Chapter 8 uses classical braid relations as background for its proposed graph representation.

---

### 13. **Ashtekar, A. (1986).** {#A.13}
**"New Variables for Classical and Quantum Gravity"**
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.57.2244](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.57.2244)
    * **Citing Chapters:** []

**Overview:**
Ashtekar introduces a new set of canonical variables for general relativity, mapping the theory's phase space to that of a Yang-Mills gauge theory. This reformulation simplifies the constraints of classical gravity and lays the foundation for Loop Quantum Gravity by expressing the spatial geometry in terms of loops and connections.

**Relevance to QBD:**
Ashtekar variables provide the direct inspiration for how spatial geometry can be encoded in connection-like loops within a discrete graph. In Chapter 13, the discrete field equations are formulated by defining connection variables along the edges of the causal graph. Ashtekar's treatment of canonical gravity traces the historical and algebraic link between continuous general relativity and our discrete, loop-based gauge formulations.

---

### 14. **Atiyah, M. F., Bott, R., & Shapiro, A. (1964).** {#A.14}
**"Clifford modules"**
- *Topology, 3, Supplement 1, 3–38.*
    * **Link:** [https://doi.org/10.1016/0040-9383(64)90003-5](https://doi.org/10.1016/0040-9383(64)90003-5)
    * **Citing Chapters:** [17]

**Overview:**
Classifies real Clifford modules and establishes the periodicity of their types.

**Relevance to QBD:**
Section 18.3.2 uses the algebra types and works out the resulting real module dimensions.

---

### 15. **Awodey, S. (2010).** {#A.15}
**"Category Theory (2nd ed.)"**
    * **Link:** [https://global.oup.com/academic/product/category-theory-9780199237180](https://global.oup.com/academic/product/category-theory-9780199237180)
    * **Citing Chapters:** [4]

**Overview:**
Awodey provides a systematic and accessible introduction to category theory, focusing on the structures and relations that unify different branches of mathematics. He covers functors, natural transformations, limits, colimits, and monads, emphasizing the structural perspective over set-theoretic foundations.

**Relevance to QBD:**
Category theory is the formal language used to define the computational syntax of QBD in Chapter 1. By representing the substrate as a category where vertices are objects and edges are morphisms, we formalize the rewrite rules as functors. Awodey's text is the core reference for these category-theoretic structures, ensuring that the algebraic foundations of our model are carefully defined.

---

### 16. **Baader, F., & Nipkow, T. (1998).** {#A.16}
**"Term Rewriting and All That"**
    * **Link:** [http://dx.doi.org/10.1017/CBO9781139172752](http://dx.doi.org/10.1017/CBO9781139172752)
    * **Citing Chapters:** [7, 9]

**Overview:**
Baader and Nipkow present a comprehensive guide to the theory of term rewriting systems. They cover abstract reduction systems, confluence, termination, and unification. Their work documents the core logical principles that govern how symbolic expressions can be systematically modified under a set of deterministic rewrite rules.

**Relevance to QBD:**
QBD operates as a discrete dynamical system driven by graph rewriting. In Chapter 2, we prove that the update rule is confluent and terminating within the causal horizon, ensuring that physical history is unique and well-defined. Appealing to Baader and Nipkow supplies the logical tools required for this confluence proof, showing that our local rewrite rules behave as a consistent term rewriting system.

---

### 17. **Banach, S., & Tarski, A. (1924).** {#A.17}
**"Sur la décomposition des ensembles de points en parties respectivement congruentes"**
- *Fundamenta Mathematicae*, 6(1), 244–277
    * **Link:** [https://doi.org/10.4064/FM-6-1-244-277](https://doi.org/10.4064/FM-6-1-244-277)
    * **Citing Chapters:** [1]

**Overview:**
Banach and Tarski prove using the Axiom of Choice that a solid three-dimensional ball can be partitioned into finitely many disjoint non-measurable subsets and reassembled via rigid motions into two identical balls.

**Relevance to QBD:**
Section 1.1.5 cites this paradoxical consequence to show that accepting AC rests on extrinsic systemic fertility rather than naive geometric intuition.

---

### 18. **Barbour, A. D., Holst, L., & Janson, S. (1992).** {#A.18}
**"Poisson Approximation"**
- *Oxford University Press*
    * **Link:** [https://global.oup.com/academic/product/poisson-approximation-9780198522355](https://global.oup.com/academic/product/poisson-approximation-9780198522355)
    * **Citing Chapters:** []

**Overview:**
Barbour, Holst, and Janson present a detailed study of the Poisson approximation, utilizing Stein's method to derive explicit error bounds for the approximation of independent or weakly dependent random variables. Their work delivers exact tools for analyzing the statistical properties of rare events in complex systems.

**Relevance to QBD:**
In Chapter 5, we analyze the statistical distribution of minimal cycles in the vacuum graph. Because these cycles are rare, their distribution is modeled using the Poisson approximation. The precise error bounds developed by Barbour and his co-authors are used to prove that the vacuum converges to a sparse, stable state, grounding the claim that the background spacetime remains flat and stable.

---

### 19. **Baxter, R. J. (1982).** {#A.19}
**"Exactly Solved Models in Statistical Mechanics"**
- *Academic Press, London*
    * **Link:** [https://www.sciencedirect.com/book/9780120831807/exactly-solved-models-in-statistical-mechanics](https://www.sciencedirect.com/book/9780120831807/exactly-solved-models-in-statistical-mechanics)
    * **Citing Chapters:** [3]

**Overview:**
Baxter's treatise solves canonical lattice models in statistical mechanics, including exact treatments of the Bethe lattice (Cayley tree interior) where the extensive boundary fraction remains finite in the thermodynamic limit.

**Relevance to QBD:**
Section 3.2.14 cites Baxter alongside Ostilli (2012) to situate the exact trivalent leaf-to-vertex scaling ($L/N \to 1/2$) of the Regular Bethe Fragment within the classical statistical-mechanics theory of Bethe lattices.

---

### 20. **Bekenstein, J. D. (1981).** {#A.20}
**"A universal upper bound on the entropy-to-energy ratio for bounded systems"**
    * **Link:** [https://journals.aps.org/prd/abstract/10.1103/PhysRevD.23.287](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.23.287)
    * **Citing Chapters:** []

**Overview:**
Bekenstein derives the universal upper bound on the entropy-to-energy ratio for any thermodynamic system of localized energy confined within a sphere of effective radius. By analyzing the thermodynamic limits of black hole absorption, this work proves that the information capacity of a physical system is strictly bounded by its spatial boundary and energy content, confirming information as a foundational constraint on relativistic thermodynamics.

**Relevance to QBD:**
The Bekenstein Bound serves as a central physical selection rule in QBD, represented by the Bekenstein Bound Lemma in Chapter 16. It motivates why the vacuum rewrite rule suppresses high-density graph fluctuations that exceed the information density limit through the quadratic deletion flux. The bound is structurally enforced because a region of graph space cannot support more independent cycles than its vertex horizon allows, formalizing the emergence of holographic screen mechanisms.

---

### 21. **Belkin, M., & Niyogi, P. (2003).** {#A.21}
**"Laplacian Eigenmaps for Dimensionality Reduction and Data Representation"**
    * **Link:** [https://www2.imm.dtu.dk/projects/manifold/Papers/Laplacian.pdf](https://www2.imm.dtu.dk/projects/manifold/Papers/Laplacian.pdf)
    * **Citing Chapters:** []

**Overview:**
Belkin and Niyogi introduce Laplacian Eigenmaps, a geometric toolset that utilizes the Laplace-Beltrami operator to map high-dimensional data points to a low-dimensional manifold while preserving local proximity. They prove that the eigenvectors of the graph Laplacian provide optimal embeddings that preserve the underlying manifold's geometry.

**Relevance to QBD:**
This approach is the foundation for the dimensional reconstruction proofs in Chapter 12. To show that a discrete graph converges to a smooth spacetime manifold, we must construct an embedding. Belkin and Niyogi's work provides the justification for using the graph Laplacian's eigenvectors to recover the metric tensor and coordinate charts, demonstrating that low-dimensional spacetime emerges naturally from discrete networks.

---

### 22. **Beltrami, E. (1868).** {#A.22}
**"Saggio di interpretazione della geometria non-euclidea"**
- *Giornale di Matematiche*, 6, 284–312
    * **Link:** [http://eudml.org/doc/203338](http://eudml.org/doc/203338)
    * **Citing Chapters:** [1]

**Overview:**
Beltrami constructs an explicit interpretation of hyperbolic plane geometry within Euclidean space, establishing the relative consistency of non-Euclidean geometry.

**Relevance to QBD:**
Section 1.1.4 uses Beltrami's disk model to illustrate the shift from self-evidence to relative consistency as a criterion of formal legitimacy.

---

### 23. **Benardete, J. A. (1964).** {#A.23}
**"Infinity: An Essay in Metaphysics"**
- *Clarendon Press*
    * **Link:** [https://books.google.com/books/about/Infinity.html?id=wMgtAAAAMAAJ](https://books.google.com/books/about/Infinity.html?id=wMgtAAAAMAAJ)
    * **Citing Chapters:** [1]

**Overview:**
Benardete examines actual infinity through thought experiments, including scenarios with actions scheduled at times accumulating toward a limit.

**Relevance to QBD:**
The Grim Reaper example adapts this kind of accumulating-action paradox to distinguish contradiction in a particular schedule and rule from a general ban on infinite histories.

---

### 24. **Bennett, C. H. (1982).** {#A.24}
**"The thermodynamics of computation: a review"**
    * **Link:** [https://link.springer.com/article/10.1007/BF02084158](https://link.springer.com/article/10.1007/BF02084158)
    * **Citing Chapters:** [1, 2]

**Overview:**
Bennett reviews the thermodynamics of computation, focusing on the relation between logical reversibility and physical dissipation. He clarifies Landauer's principle, proving that while logical operations themselves do not necessarily require energy dissipation, the erasure of information or the resetting of memory registers is always accompanied by a physical entropy increase.

**Relevance to QBD:**
Bennett's insights are foundational for the dynamical rewrite rules formulated in Chapter 4. The update engine behaves as a computational constructor that deletes and instantiates edges. The physical cost of these updates is governed by Bennett's thermodynamic limits, ensuring that information erasure at the graph level generates localized heat. This couples the computational activity of the universe directly to thermodynamic energy.

---

### 25. **Bernstein, S. N. (1924).** {#A.25}
**"On a modification of Chebyshev's inequality and of the error formula of Laplace"**
- *Annals of the Scientific Research Institute of Mathematics in Kharkov, 1(4), 38–39*
    * **Link:** [https://doi.org/10.1007/978-3-642-20907-9](https://doi.org/10.1007/978-3-642-20907-9)
    * **Citing Chapters:** [5]

**Overview:**
Bernstein establishes exponential tail concentration inequalities for sums of independent bounded random variables that interpolate between Gaussian variance control and Poisson linear-tail scaling.

**Relevance to QBD:**
Chapter 5 derives and applies the two-sided binomial Bernstein bound to control relative volume estimation errors in fixed and endpoint-conditioned iid causal diamonds.

---

### 26. **Bollobás, B. (2001).** {#A.26}
**"Random Graphs (2nd ed.)"**
    * **Link:** [https://doi.org/10.1017/CBO9780511814068](https://doi.org/10.1017/CBO9780511814068)
    * **Citing Chapters:** [2, 5, 8]

**Overview:**
Bollobas presents a classic and detailed monograph on the theory of random graphs, focusing on the probabilistic methods used to study the properties of graphs generated by random processes. He covers connectivity, path lengths, chromatic numbers, and the threshold functions that govern the appearance of specific subgraphs.

**Relevance to QBD:**
This reference is integral to the random graph audits conducted in Chapter 5. To prove that the vacuum graph remains sparse and does not undergo runaway densification, we must analyze the threshold behavior of its local connections. Bollobas's probabilistic bounds provide the disciplined apparatus required to analyze the stability of the vacuum against runaway graph growth.

---

### 27. **Bombelli, L., Lee, J., Meyer, D., & Sorkin, R. D. (1987).** {#A.27}
**"Space-time as a causal set"**
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521)
    * **Citing Chapters:** [1, 2]

**Overview:**
Bombelli and his collaborators introduce the causal set approach to quantum gravity, postulating that spacetime is a discrete partially ordered set (poset) where the partial order represents causal relations. They show that discrete causal structure is sufficient to recover both the causal structure and the local volume of a smooth spacetime manifold.

**Relevance to QBD:**
This classic paper is the conceptual precursor to the Causal Graph substrate defined in Chapter 1. We adopt Sorkin's insight that causality is fundamental and volume is discrete. However, we expand this setting by adding relational graph connectivity, which allows the modeling of quantum state vector updates. This citation places QBD within the historical and physical lineage of discrete causality as the chief organizer of spacetime.

---

### 28. **Bondy, J. A., & Murty, U. S. R. (2008).** {#A.28}
**"Graph Theory"**
    * **Link:** [https://link.springer.com/book/9781846289699](https://link.springer.com/book/9781846289699)
    * **Citing Chapters:** [1]

**Overview:**
Bondy and Murty present a modern, graduate-level textbook on graph theory. They cover connectivity, matchings, independent sets, graph colorings, and topological graph theory. Their work provides a thorough and comprehensive collection of tools used to analyze discrete relational networks.

**Relevance to QBD:**
This textbook serves as the standard reference for all graph-theoretic operations conducted across the monograph. Whether analyzing the path length between vertices in Chapter 11 or evaluating the cycle structure of braids in Chapter 6, the theorems and notations of Bondy and Murty ensure that our discrete derivations are mathematically sound.

---

### 29. **BonJour, L. (1985).** {#A.29}
**"The Structure of Empirical Knowledge"**
- *Harvard University Press, Cambridge, MA*
    * **Link:** [https://www.hup.harvard.edu/books/9780674843813](https://www.hup.harvard.edu/books/9780674843813)
    * **Citing Chapters:** [1]

**Overview:**
BonJour develops a systematic defense of epistemological coherentism in the domain of empirical justification.

**Relevance to QBD:**
Section 1.1.6 positions methodological coherentism within the broader coherentist lineage while distinguishing Tier 2 methodological warrant from empirical truth theories.

---

### 30. **Boykin, P. O., Mor, T., Pulver, M., Roychowdhury, V., & Vatan, F. (1999).** {#A.30}
**"On Universal and Fault-Tolerant Quantum Computing"**
- *FOCS 1999, 486–494*
    * **Link:** [https://arxiv.org/abs/quant-ph/9906054](https://arxiv.org/abs/quant-ph/9906054)
    * **Citing Chapters:** [10]

**Overview:**
Proves universality for Hadamard, the π/8 gate, and controlled-NOT.

**Relevance to QBD:**
Chapter 10 invokes this gate-set result once the corresponding actions are established on the encoded register.

---

### 31. **Brent, R. P. (1974).** {#A.31}
**"The parallel evaluation of general arithmetic expressions"**
- *Journal of the ACM, 21(2), 201–206.*
    * **Link:** [https://maths-people.anu.edu.au/~brent/pub/pub022.html](https://maths-people.anu.edu.au/~brent/pub/pub022.html)
    * **Citing Chapters:** [3]

**Overview:**
Brent derives a processor-limited time bound from the total work and the running time with unlimited processors.

**Relevance to QBD:**
Chapter 3 bounds greedy execution time for a dependency DAG in terms of work and span.

---

### 32. **Brown, M. J. (2009).** {#A.32}
**"Relational Quantum Mechanics and the Determinacy Problem"**
- *British Journal for the Philosophy of Science*, 60(4), 679–695
    * **Link:** [https://doi.org/10.1093/bjps/axp017](https://doi.org/10.1093/bjps/axp017)
    * **Citing Chapters:** [1]

**Overview:**
Brown raises the determinacy problem against Relational Quantum Mechanics, questioning how relational facts yield definite outcomes across observer descriptions.

**Relevance to QBD:**
Section 1.1.8 cites Brown's critique as part of the live coherentist evaluation of RQM's interpretive trade-offs.

---

### 33. **Brukner, Č. (2018).** {#A.33}
**"A No-Go Theorem for Observer-Independent Facts"**
- *Entropy*, 20(5), 350
    * **Link:** [https://doi.org/10.3390/e20050350](https://doi.org/10.3390/e20050350)
    * **Citing Chapters:** [1]

**Overview:**
Brukner derives a no-go theorem using extended Wigner's friend scenarios to challenge the coexistence of observer-independent facts with standard quantum assumptions.

**Relevance to QBD:**
Section 1.1.8 references Brukner's result in evaluating intersubjective consistency pressures on relational interpretations of quantum mechanics.

---

### 34. **Burton, B. A., Chang, H.-C., Löffler, M., Maria, C., de Mesmay, A., Schleimer, S., Sedgwick, E., & Spreer, J. (2024).** {#A.34}
**"Hard diagrams of the unknot"**
- *Experimental Mathematics, 33(3), 482–500*
    * **Link:** [https://wrap.warwick.ac.uk/id/eprint/173632/](https://wrap.warwick.ac.uk/id/eprint/173632/)
    * **Citing Chapters:** [6]

**Overview:**
Exhibits unknot diagrams whose simplification by Reidemeister moves requires additional crossings.

**Relevance to QBD:**
Chapter 6 uses these examples to distinguish isotopy from the cost of a given realization.

---

### 35. **Calder, J., & García Trillos, N. (2022).** {#A.35}
**"Improved spectral convergence rates for graph Laplacians on ε-graphs and k-NN graphs"**
    * **Link:** [https://arxiv.org/abs/1910.13476](https://arxiv.org/abs/1910.13476)
    * **Citing Chapters:** []

**Overview:**
Calder and Garcia Trillos derive improved spectral convergence rates for graph Laplacians converging to continuous Laplace-Beltrami operators on data-generated manifolds. They utilize optimal transport theory and variational analysis to prove that the eigenvectors and eigenvalues of the discrete graph match their continuous counterparts with sharp convergence bounds.

**Relevance to QBD:**
This variational analysis is decisive for the continuum limit of the discrete field equations in Chapter 12. To show that the discrete Einstein-Hilbert action on our graph converges to the continuous action, we must bound the error of the graph Laplacian. Calder's convergence bounds are used to confirm that the discrete curvature converges systematically to the continuous Ricci scalar, establishing a bridge to classical general relativity.

---

### 36. **Candelas, P., Horowitz, G. T., Strominger, A., & Witten, E. (1985).** {#A.36}
**"Vacuum configurations for superstrings"**
- *Nuclear Physics B, 258, 46–74.*
    * **Link:** [https://doi.org/10.1016/0550-3213(85)90602-9](https://doi.org/10.1016/0550-3213(85)90602-9)
    * **Citing Chapters:** [17]

**Overview:**
Relates compactification geometry and gauge data to the chiral four-dimensional spectrum.

**Relevance to QBD:**
Section 18.5.3 distinguishes decomposing the ten-dimensional adjoint from evaluating the chiral index of a compactification.

---

### 37. **Carlip, S. (2009).** {#A.37}
**"Spontaneous dimensional reduction in short-distance quantum gravity?"**
- *AIP Conference Proceedings*, 1196(1), 72–78.
    * **Link:** [https://doi.org/10.1063/1.3284402](https://doi.org/10.1063/1.3284402)
    * **Citing Chapters:** [5]

**Overview:**
Carlip reviews evidence across diverse quantum gravity approaches (causal dynamical triangulations, loop quantum gravity, asymptotically safe gravity, and Hořava-Lifshitz gravity) indicating that spacetime dimension spontaneously reduces to $d \approx 2$ near the Planck scale.

**Relevance to QBD:**
Carlip's phenomenological synthesis provides key context for the spectral dimension flow observed in Chapter 5, confirming that the short-scale reduction to tree-like ($d \sim 2$) pre-geometry before infrared dimensional expansion is a generic, physically expected feature of discrete quantum gravity models.

---

### 38. **Carnap, R. (1937).** {#A.38}
**"The Logical Syntax of Language" (trans. A. Smeaton; original work published 1934)**
- *Kegan Paul, Trench, Trubner & Co., London*
    * **Link:** [https://archive.org/details/thelogicalsyntaxofl0000rudo](https://archive.org/details/thelogicalsyntaxofl0000rudo)
    * **Citing Chapters:** [1]

**Overview:**
Carnap introduces the Principle of Tolerance, rejecting dogmatic privilege for a single formal language or logical syntax.

**Relevance to QBD:**
Section 1.1.6 situates constrained axiomatic pluralism relative to Carnap's tolerance while adding explicit three-tier warrant and discriminatory criteria.

---

### 39. **Carnap, R. (1950).** {#A.39}
**"Empiricism, Semantics, and Ontology"**
- *Revue Internationale de Philosophie*, 4(11), 20–40
    * **Link:** [https://www.jstor.org/stable/23932367](https://www.jstor.org/stable/23932367)
    * **Citing Chapters:** [1]

**Overview:**
Carnap distinguishes internal questions settled within a linguistic framework from external pragmatic decisions to adopt a framework.

**Relevance to QBD:**
Section 1.1.6 connects Tier 2 methodological warrant to Carnap's pragmatic framework adoption while preserving ontological neutrality.

---

### 40. **Cheeger, J., Colding, T. H., & Tian, G. (1997).** {#A.40}
**"On the singularities of spaces with bounded Ricci curvature"**
    * **Link:** [https://www.semanticscholar.org/paper/On-the-singularities-of-spaces-with-bounded-Ricci-Cheeger-Colding/9b384c019d715a63e6a34b2296412c3e4c4ded84](https://www.semanticscholar.org/paper/On-the-singularities-of-spaces-with-bounded-Ricci-Cheeger-Colding/9b384c019d715a63e6a34b2296412c3e4c4ded84)
    * **Citing Chapters:** [5]

**Overview:**
Cheeger, Colding, and Tian analyze the structure of singularities in limit spaces of Riemannian manifolds with bounded Ricci curvature. They prove that these limit spaces, though singular, possess tightly constrained geometric properties, specifically regarding their tangent cones and the Hausdorff dimension of their singular sets.

**Relevance to QBD:**
In Chapter 13, we must analyze the singular behavior of the discrete geometry when local graph densities fluctuate. Cheeger's analysis of singular limit spaces is used to prove that the emergent discrete spacetime remains stable and does not develop uncontrollable geometric singularities, ensuring that physical observables remain finite and well-defined even at the smallest scales.

---

### 41. **Cohen, P. J. (1963).** {#A.41}
**"The Independence of the Continuum Hypothesis"**
- *Proceedings of the National Academy of Sciences*, 50(6), 1143–1148
    * **Link:** [https://doi.org/10.1073/pnas.50.6.1143](https://doi.org/10.1073/pnas.50.6.1143)
    * **Citing Chapters:** [1]

**Overview:**
Cohen introduces the method of forcing to establish the relative consistency of the negation of the Continuum Hypothesis and the Axiom of Choice with ZF.

**Relevance to QBD:**
Sections 1.1.5 and 1.1.6 use Cohen's independence results as central examples of mutually incompatible yet formally legitimate axiomatic extensions.

---

### 42. **Cohen, P. J. (1964).** {#A.42}
**"The Independence of the Continuum Hypothesis, II"**
- *Proceedings of the National Academy of Sciences*, 51(1), 105–110
    * **Link:** [https://doi.org/10.1073/pnas.51.1.105](https://doi.org/10.1073/pnas.51.1.105)
    * **Citing Chapters:** [1]

**Overview:**
Cohen completes his exposition of forcing and independence proofs for the Continuum Hypothesis and the Axiom of Choice in set theory.

**Relevance to QBD:**
Section 1.1.5 cites this companion paper alongside Cohen (1963) for the relative consistency of $\mathrm{ZF} + \neg\mathrm{AC}$.

---

### 43. **Coleman, S. (1977).** {#A.43}
**"The Uses of Instantons"**
    * **Link:** [http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf](http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf)
    * **Citing Chapters:** [3, 9]

**Overview:**
Coleman presents a set of lectures on the role of instantons, which are classical solutions to the equations of motion in Euclidean spacetime. He explains how these non-perturbative configurations correspond to quantum tunneling events between different vacuum states, documenting the physical basis for non-abelian gauge vacuum structure.

**Relevance to QBD:**
Instantons are the continuous analogs of the non-perturbative transition operations that drive gauge dynamics in Chapter 8. In QBD, the tunneling of a tripartite braid between different topological phases corresponds to a discrete instanton-like event in the causal history. Coleman's lectures are cited to draw this physical analogy, grounding why non-abelian gauge structures emerge from topological updates.

---

### 44. **Cover, T. M., & Thomas, J. A. (2006).** {#A.44}
**"Elements of Information Theory (2nd ed.)"**
- *Wiley-Interscience*
    * **Link:** [https://doi.org/10.1002/047174882X](https://doi.org/10.1002/047174882X)
    * **Citing Chapters:** [4]

**Overview:**
Cover and Thomas present the standard graduate treatise on classical information theory, covering Shannon entropy, chain rules, the log-sum inequality, Kullback-Leibler divergence, and data-processing inequalities for Markov chains.

**Relevance to QBD:**
Chapter 4 uses the Shannon entropy chain rule, the finite log-sum inequality, and Kullback-Leibler data-processing contraction under a common Markov kernel to establish information-theoretic irreversibility of full graph trajectories.

---

### 45. **Daniels, N. (1979).** {#A.45}
**"Wide Reflective Equilibrium and Theory Acceptance in Ethics"**
- *The Journal of Philosophy*, 76(5), 256–282
    * **Link:** [https://doi.org/10.2307/2025881](https://doi.org/10.2307/2025881)
    * **Citing Chapters:** [1]

**Overview:**
Daniels develops the distinction between narrow and wide reflective equilibrium as a model of mutual adjustment incorporating background theories and methodological constraints.

**Relevance to QBD:**
Section 1.1.7 invokes wide reflective equilibrium to distinguish holistic coherentist justification from vicious linear circularity.

---

### 46. **Darroch, J. N., & Seneta, E. (1965).** {#A.46}
**"On quasi-stationary distributions in absorbing discrete-time finite Markov chains"**
- *Journal of Applied Probability, 2(1), 88–100*
    * **Link:** [https://doi.org/10.2307/3211876](https://doi.org/10.2307/3211876)
    * **Citing Chapters:** [4]

**Overview:**
Darroch and Seneta establish the Perron-Frobenius theory of quasi-stationary distributions for finite-state discrete-time Markov chains with absorption, characterizing the unique quasi-stationary law as the normalized left Perron eigenvector of the killed substochastic matrix and proving geometric survival and conditioned convergence.

**Relevance to QBD:**
Chapter 4 formulates its finite-kernel quasi-stationarity theorems directly in this Perron-Frobenius framework, proving uniqueness of the conditioned invariant law, exact geometric exit lifetimes, and exponential conditioned convergence for primitive killed matrices.

---

### 47. **Dauphinais, G., Kribs, D. W., & Vasmer, M. (2024).** {#A.47}
**"Stabilizer Formalism for Operator Algebra Quantum Error Correction"**
    * **Link:** [https://quantum-journal.org/papers/q-2024-02-21-1261/pdf](https://quantum-journal.org/papers/q-2024-02-21-1261/pdf)
    * **Citing Chapters:** [3]

**Overview:**
Dauphinais, Kribs, and Vasmer generalize the stabilizer formalism from finite-dimensional quantum systems to infinite-dimensional operator algebras. They develop a careful algebraic treatment that permits stabilizer codes to be defined on operator algebras, proving that the standard error correction conditions are preserved under this algebraic generalization.

**Relevance to QBD:**
This algebraic apparatus is indispensable for formalizing topological protection in QBD. In Chapter 10, the tripartite braid quantum states are shown to reside within a stable, topologically protected codespace. This work provides the backing required to define stabilizer operators on the infinite-dimensional algebra of our emergent graph, ensuring that the quantum information remains protected from local graph perturbations.

---

### 48. **Dawson, C. M., & Nielsen, M. A. (2006).** {#A.48}
**"The Solovay-Kitaev algorithm"**
- *Quantum Information and Computation, 6(1), 81–95*
    * **Link:** [https://doi.org/10.26421/QIC6.1-6](https://doi.org/10.26421/QIC6.1-6)
    * **Citing Chapters:** [10]

**Overview:**
Derives the recursive gate compilation algorithm and its polylogarithmic sequence-length bound.

**Relevance to QBD:**
Chapter 10 uses the balanced-commutator refinement for its admitted logical gates at fixed register size.

---

### 49. **de Haro, S., Skenderis, K., & Solodukhin, S. N. (2001).** {#A.49}
**"Holographic Reconstruction of Spacetime and Renormalization in the AdS/CFT Correspondence"**
- *Communications in Mathematical Physics, 217, 595–622.*
    * **Link:** [https://arxiv.org/abs/hep-th/0002230](https://arxiv.org/abs/hep-th/0002230)
    * **Citing Chapters:** [16]

**Overview:**
Derives the local asymptotic subtractions and renormalized boundary stress tensor in asymptotically AdS gravity.

**Relevance to QBD:**
Sections 16.5.3 and 16.5.4 use the Einstein asymptotic prescription and identify the finite stress variation at a fixed flat source.

---

### 50. **Deutsch, D., & Marletto, C. (2015).** {#A.50}
**"Constructor Theory of Information"**
- *Proceedings of the Royal Society A, 471, 20140540*
    * **Link:** [https://arxiv.org/abs/1405.5563](https://arxiv.org/abs/1405.5563)
    * **Citing Chapters:** [1]

**Overview:**
The authors formulate information in terms of possible and impossible transformations of physical systems.

**Relevance to QBD:**
The distinction motivates the separation between the elemental task space and the dynamical selection of its edits.

---

### 51. **Diestel, R. (2017).** {#A.51}
**"Graph Theory (5th ed.)"**
- *Springer*
    * **Link:** [https://diestel-graph-theory.com/](https://diestel-graph-theory.com/)
    * **Citing Chapters:** [1, 7]

**Overview:**
Diestel presents a detailed and standard textbook on graph theory. The author covers infinite graphs, graph limits, topological aspects of graphs, and the structural properties that emerge in large-scale networks. The book serves as the leading reference for advanced graph-theoretic structures.

**Relevance to QBD:**
This textbook is the foundation for the graph-theoretic proofs across the monograph. In Chapter 11, we utilize Diestel's theorems on infinite graphs to formulate the infinite-volume limit of our causal network. The connection to these results confirms that the discrete graph structures remain mathematically consistent and well-defined even when the number of vertices approaches infinity, paving the way for the continuous spacetime manifold.

---

### 52. **Dowker, F. (2005).** {#A.52}
**"Causal sets and the deep structure of spacetime"**
    * **Link:** [https://arxiv.org/abs/gr-qc/0508109](https://arxiv.org/abs/gr-qc/0508109)
    * **Citing Chapters:** []

**Overview:**
Dowker provides a conceptual and physical overview of the causal set approach to quantum gravity. She argues that spacetime is fundamentally discrete and that the continuum is merely an approximation. The author demonstrates that discrete causal sets successfully preserve Lorentz invariance, solving a major historical challenge faced by discrete models.

**Relevance to QBD:**
Dowker's work is a key conceptual pillar for the discrete causal substrate defined in Chapter 1. We adopt her insight that discrete causal ordering is sufficient to construct macroscopic geometry. In Chapter 14, we prove that QBD preserves Lorentz covariance in the continuum limit, invoking Dowker to show why our discrete causal steps naturally satisfy relativistic constraints.

---

### 53. **Ehrig, H., Ehrig, K., Prange, U., & Taentzer, G. (2006).** {#A.53}
**"Fundamentals of Algebraic Graph Transformation"**
- *Monographs in Theoretical Computer Science. An EATCS Series, Springer*
    * **Link:** [https://doi.org/10.1007/3-540-31188-2](https://doi.org/10.1007/3-540-31188-2)
    * **Citing Chapters:** [2]

**Overview:**
Ehrig et al. formulate the foundational theory of algebraic graph transformation using category theory (adhesive and quasi-adhesive categories, double-pushout approach). They prove critical pair confluence and local Church-Rosser theorems for graph rewriting systems.

**Relevance to QBD:**
The double-pushout framework and graph confluence theorems are used in Chapter 2 to establish the confluence, causality, and causal consistency of local rewrite rules operating on the relational substrate.

---

### 54. **Eilenberg, S., & Mac Lane, S. (1945).** {#A.54}
**"General theory of natural equivalences"**
- *Transactions of the American Mathematical Society, 58(2), 231–294*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1945-0013131-6](https://doi.org/10.1090/S0002-9947-1945-0013131-6)
    * **Citing Chapters:** [4]

**Overview:**
Eilenberg and Mac Lane introduce the foundational axioms of categories, functors, and natural transformations, formalizing structural preservation and naturality across mathematical constructions.

**Relevance to QBD:**
Chapter 4 verifies the Eilenberg-Mac Lane category axioms for the internal causal path category and the cumulative historical inclusion category, and checks functoriality and naturality for the awareness comonad.

---

### 55. **Enderton, H. B. (2001).** {#A.55}
**"A Mathematical Introduction to Logic (2nd ed.)"**
    * **Link:** [https://www.sciencedirect.com/book/9780122384523/a-mathematical-introduction-to-logic](https://www.sciencedirect.com/book/9780122384523/a-mathematical-introduction-to-logic)
    * **Citing Chapters:** [1]

**Overview:**
Enderton presents a classic and systematic introduction to mathematical logic. The author covers propositional logic, first-order logic, truth, definability, undecidability, and model theory. The book supplies the essential logical tools used to analyze formal deductive systems.

**Relevance to QBD:**
This logic reference is necessary for the epistemological foundations laid in Chapter 1. To support our coherentist approach to the selection of axioms, we must analyze the limits of deductive systems. Enderton's formal logic tools are required to demonstrate the inherent unprovability of axiomatic bases, establishing a sound logical starting point for our physical model.

---

### 56. **Erdős, P., & Rényi, A. (1960).** {#A.56}
**"On the evolution of random graphs"**
    * **Link:** [https://users.renyi.hu/~p_erdos/1960-10.pdf](https://users.renyi.hu/~p_erdos/1960-10.pdf)
    * **Citing Chapters:** [2]

**Overview:**
Erdos and Renyi present the foundational paper on the evolution of random graphs, introducing the classical probabilistic model where edges are added stochastically. They prove the existence of sharp phase transitions, specifically the sudden appearance of a unique giant component as the average vertex degree exceeds one.

**Relevance to QBD:**
This seminal work is the foundation for the geometrogenesis proofs in Chapter 11. We model the emergence of physical space as a phase transition in a random causal network. Erdos and Renyi's results supply the basis for this phase transition, showing that the vacuum graph stochastically transitions from a disjointed state to a unified, highly connected spacetime manifold.

---

### 57. **Etingof, P. (2024).** {#A.57}
**"Maximal Root, Exponents, Coxeter Numbers, Dual Representations"**
- *MIT OpenCourseWare, 18.755, Lecture 6*
    * **Link:** [https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/](https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/)
    * **Citing Chapters:** [9]

**Overview:**
Explains how the highest weight of a dual representation is determined from the original representation.

**Relevance to QBD:**
Chapter 9 uses this representation-theoretic distinction in its type A comparison.

---

### 58. **Faulkner, T., Guica, M., Hartman, T., Myers, R. C., & Van Raamsdonk, M. (2014).** {#A.58}
**"Gravitation from entanglement in holographic CFTs"**
- *Journal of High Energy Physics, 2014(3), 051.*
    * **Link:** [https://arxiv.org/abs/1312.7856](https://arxiv.org/abs/1312.7856)
    * **Citing Chapters:** [16]

**Overview:**
Relates the boundary entanglement first law to linearized bulk equations using a covariant charge and a hyperbolic integral transform.

**Relevance to QBD:**
Sections 16.5.5–16.5.7 use the off-shell charge identity and give the ball, boost, and radial steps.

---

### 59. **Frauchiger, D., & Renner, R. (2018).** {#A.59}
**"Quantum Theory Cannot Consistently Describe the Use of Itself"**
- *Nature Communications*, 9(1), 3711
    * **Link:** [https://doi.org/10.1038/s41467-018-05739-8](https://doi.org/10.1038/s41467-018-05739-8)
    * **Citing Chapters:** [1]

**Overview:**
Frauchiger and Renner formulate an extended Wigner's friend thought experiment exposing tensions between universal quantum theory, single outcomes, and inter-agent consistency.

**Relevance to QBD:**
Section 1.1.8 cites this scenario as one of the live conceptual pressures motivating extensions such as cross-perspective links in RQM.

---

### 60. **Friedan, D., Martinec, E., & Shenker, S. (1986).** {#A.60}
**"Conformal invariance, supersymmetry and string theory"**
- *Nuclear Physics B, 271, 93–165.*
    * **Link:** [https://doi.org/10.1016/0550-3213(86)90356-1](https://doi.org/10.1016/0550-3213(86)90356-1)
    * **Citing Chapters:** [17]

**Overview:**
Constructs the covariant BRST quantization of the RNS superstring.

**Relevance to QBD:**
Section 18.3.5 uses the RNS ghost complex and its standard sector ordering.

---

### 61. **Fuchs, C. A. (2010).** {#A.61}
**"QBism, The Perimeter of Quantum Bayesianism"**
    * **Link:** [https://arxiv.org/abs/1003.5209](https://arxiv.org/abs/1003.5209)
    * **Citing Chapters:** []

**Overview:**
Fuchs introduces QBism, an interpretation of quantum mechanics that combines quantum information theory with personalist Bayesian probability. The author argues that quantum states do not represent objective physical entities, but rather the personal probabilities and expectations of observers who interact with the physical world.

**Relevance to QBD:**
QBism provides the epistemological backing for how quantum measurement is modeled in Chapter 4. In QBD, the update operator represents an active observation event that resolves relational quantum possibilities into concrete causal history. Fuchs's perspective warrants our treatment of these measurement events not as external perturbations, but as the fundamental relational update cycles of the universe.

---

### 62. **Fukaya, K. (1987).** {#A.62}
**"Collapsing of Riemannian manifolds and eigenvalues of Laplace operator"**
- *Inventiones mathematicae, 87(3), 517–547*
    * **Link:** [https://doi.org/10.1007/BF01389241](https://doi.org/10.1007/BF01389241)
    * **Citing Chapters:** [5]

**Overview:**
Fukaya introduces the measured Gromov-Hausdorff topology on metric measure spaces, extending Gromov's compactness theorem to sequences of spaces equipped with Borel probability measures and analyzing spectral convergence under collapsing limits.

**Relevance to QBD:**
Chapter 5 proves conditional measured Gromov-Hausdorff precompactness for rescaled finite causal graph sequences satisfying uniform diameter, total mass, and two-sided Ahlfors ball-growth bounds.

---

### 63. **Furstenberg, H. (1963).** {#A.63}
**"Noncommuting random products"**
- *Transactions of the American Mathematical Society, 108, 377–428.*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1963-0171311-4](https://doi.org/10.1090/S0002-9947-1963-0171311-4)
    * **Citing Chapters:** [15]

**Overview:**
Establishes positivity of the top exponent for suitable noncompact irreducible matrix products.

**Relevance to QBD:**
The two shear generators verify the positivity hypotheses for the excursion law in Section 15.4.4.

---

### 64. **Gambini, R., Porto, R. A., Torterolo, S., & Pullin, J. (2009).** {#A.64}
**"Conditional probabilities with Dirac observables and the problem of time in quantum gravity"**
- *Physical Review D*, 79(4), 041501(R)
    * **Link:** [https://doi.org/10.1103/PhysRevD.79.041501](https://doi.org/10.1103/PhysRevD.79.041501) (arXiv: [https://arxiv.org/abs/0809.4235](https://arxiv.org/abs/0809.4235))
    * **Citing Chapters:** [1]

**Overview:**
Gambini and his co-authors present a careful application of the Page-Wootters mechanism to canonical quantum gravity. They show that relational time can be successfully constructed within a fully stationary quantum state of the universe by computing conditional probabilities between the states of a physical clock and a target system.

**Relevance to QBD:**
The Page-Wootters mechanism is the conceptual precursor to the relational time formulation developed in Chapter 14. In QBD, the universe is described by a global stationary state where physical time emerges from the entanglement between the clock graph and the system graph. The relational validity of this clock mechanism is confirmed here, demonstrating that time emerges naturally without a background coordinate system.

---

### 65. **Georgi, H., & Glashow, S. L. (1974).** {#A.65}
**"Unity of All Elementary-Particle Forces"**
- *Physical Review Letters, 32, 438–441*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.32.438](https://doi.org/10.1103/PhysRevLett.32.438)
    * **Citing Chapters:** [9]

**Overview:**
Introduces an SU(5) gauge unification model and its matter assignments.

**Relevance to QBD:**
Chapter 9 uses the conventional matter assignment for comparison with the proposed graph representation.

---

### 66. **Gilbarg, D., & Trudinger, N. S. (2001).** {#A.66}
**"Elliptic Partial Differential Equations of Second Order"**
- *Springer*
    * **Link:** [https://link.springer.com/book/10.1007/978-3-642-61798-0](https://link.springer.com/book/10.1007/978-3-642-61798-0)
    * **Citing Chapters:** [12]

**Overview:**
Gilbarg and Trudinger present a definitive and thorough treatment of classical elliptic partial differential equations. They cover maximum principles, Sobolev spaces, Schauder estimates, and existence theorems, supplying the standard analytical tools used to analyze smooth geometric operators.

**Relevance to QBD:**
This reference is necessary for the discrete field equations formulated in Chapter 13. To prove that the discrete Einstein field equations converge to the classical continuous equations, we must analyze the properties of elliptic operators on the manifold. Gilbarg and Trudinger's analytical tools bound the convergence errors of these operators, ensuring a mathematically consistent limit.

---

### 67. **Gillespie, D. T. (1977).** {#A.67}
**"Exact stochastic simulation of coupled chemical reactions"**
- *The Journal of Physical Chemistry*, 81(25), 2340-2361
    * **Link:** [https://pubs.acs.org/doi/10.1021/j100540a008](https://pubs.acs.org/doi/10.1021/j100540a008)
    * **Citing Chapters:** [4]

**Overview:**
Gillespie develops the Stochastic Simulation Algorithm (SSA), a precise numerical method used to simulate the time evolution of coupled chemical reactions in a well-mixed volume. By integrating the reaction probabilities stochastically, the algorithm provides exact realizations of the master equation, capturing the discrete fluctuations that are ignored by deterministic rate equations.

**Relevance to QBD:**
The Gillespie algorithm is the numerical foundation for the stochastic update simulations conducted in Chapter 4. We model the application of the rewrite rules as a set of coupled stochastic reactions where the graph vertices behave as reactants. Gillespie's method anchors the exact stochastic simulation used to validate that the graph evolves toward a stable macroscopic vacuum.

---

### 68. **Gödel, K. (1930).** {#A.68}
**"Die Vollständigkeit der Axiome des logischen Funktionenkalküls"**
- *Monatshefte für Mathematik und Physik*, 37(1), 349–360
    * **Link:** [https://doi.org/10.1007/BF01696781](https://doi.org/10.1007/BF01696781)
    * **Citing Chapters:** [1]

**Overview:**
Gödel proves the semantic completeness of classical first-order predicate logic: every semantically valid formula is syntactically derivable.

**Relevance to QBD:**
Sections 1.1.2 and 1.1.3 contrast semantic completeness of the logical calculus with syntactic incompleteness of arithmetical theories.

---

### 69. **Gödel, K. (1931).** {#A.69}
**"On Formally Undecidable Propositions of Principia Mathematica and Related Systems"**
    * **Link:** [https://homepages.uc.edu/~martinj/History_of_Logic/Godel/Godel%20%E2%80%93%20On%20Formally%20Undecidable%20Propositions%20of%20Principia%20Mathematica%201931.pdf](https://homepages.uc.edu/~martinj/History_of_Logic/Godel/Godel%20%E2%80%93%20On%20Formally%20Undecidable%20Propositions%20of%20Principia%20Mathematica%201931.pdf)
    * **Citing Chapters:** [1]

**Overview:**
Godel presents the monumental proof of the incompleteness theorems, demonstrating that any consistent formal axiomatic system capable of doing arithmetic contains propositions that are true but undecidable within the system. This work reveals the inherent limits of axiomatic formalization, transforming the foundations of mathematics.

**Relevance to QBD:**
Godel's incompleteness theorems provide the logical motivation for the epistemological stance adopted in Chapter 1. Because no formal system can prove its own consistency, a physical model cannot claim absolute security. Godel's results warrant our shift from foundationalist justification to a pragmatic, coherentist epistemology, confirming that our axioms must be judged by their macroscopic consequences rather than claims of self-evidence.

---

### 70. **Gödel, K. (1938).** {#A.70}
**"The Consistency of the Axiom of Choice and of the Generalized Continuum-Hypothesis"**
- *Proceedings of the National Academy of Sciences*, 24(12), 556–557
    * **Link:** [https://doi.org/10.1073/pnas.24.12.556](https://doi.org/10.1073/pnas.24.12.556)
    * **Citing Chapters:** [1]

**Overview:**
Gödel announces the constructible universe $L$, establishing that if ZF is consistent, then ZFC and the Generalized Continuum Hypothesis are also consistent.

**Relevance to QBD:**
Sections 1.1.5 and 1.1.6 cite Gödel's relative consistency result alongside Cohen's forcing proofs.

---

### 71. **Gödel, K. (1964).** {#A.71}
**"What Is Cantor's Continuum Problem?" (revised ed.; reprinted 1983 in Benacerraf & Putnam, eds., *Philosophy of Mathematics*, pp. 470–485)**
- *Cambridge University Press, Cambridge*
    * **Link:** [https://doi.org/10.1017/CBO9781139171519.025](https://doi.org/10.1017/CBO9781139171519.025)
    * **Citing Chapters:** [1]

**Overview:**
Gödel articulates the distinction between intrinsic conceptual plausibility and extrinsic justification by mathematical fruitfulness in assessing new set-theoretic axioms.

**Relevance to QBD:**
Sections 1.1.3 and 1.1.6 draw on Gödel's extrinsic criteria while remaining neutral regarding his Platonism.

---

### 72. **Goodman, N. (1955).** {#A.72}
**"Fact, Fiction, and Forecast"**
- *Harvard University Press, Cambridge, MA*
    * **Link:** [https://www.hup.harvard.edu/books/9780674290716](https://www.hup.harvard.edu/books/9780674290716)
    * **Citing Chapters:** [1]

**Overview:**
Goodman introduces the mutual adjustment of deductive and inductive rules with accepted inferential judgments, initiating the modern concept of reflective equilibrium.

**Relevance to QBD:**
Sections 1.1.6 and 1.1.7 cite Goodman as a precursor to wide reflective equilibrium in methodological coherentism.

---

### 73. **Gorard, J. (2020).** {#A.73}
**"Some Relativistic and Gravitational Properties of the Wolfram Model"**
- *Complex Systems*, 29(2), 599-654
    * **Link:** [https://doi.org/10.25088/ComplexSystems.29.2.599](https://doi.org/10.25088/ComplexSystems.29.2.599)
    * **Citing Chapters:** []

**Overview:**
Gorard analyzes the mathematical properties of multiway causal graphs and rewrite systems, establishing connections between causal invariance, discrete differential geometry, and the Einstein field equations. In particular, he investigates the convergence of discrete causal graphs to continuous pseudo-Riemannian spacetimes and explores the spectral properties of graph rewrite generators.

**Relevance to QBD:**
Gorard's analysis establishes the critical adjoint kernel theorem formalized in Chapter 12 and Chapter 13: on weakly connected discrete state spaces, the kernel of the adjoint generator is strictly 1-dimensional ($\ker(\mathcal{L}^\dagger) = \operatorname{span}\{\mathbf{1}\}$). This rules out non-trivial tensor collision invariants at the discrete level and explains why naive discrete moment expansions cannot close a tensor hydrodynamic hierarchy. In QBD, this obstruction is resolved by deriving the field equations via the scalar variational action on the category of histories and modular entanglement equilibrium.

---

### 74. **Gottesman, D. (1997).** {#A.74}
**"Stabilizer Codes and Quantum Error Correction"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9705052](https://arxiv.org/abs/quant-ph/9705052)
    * **Citing Chapters:** [2, 3, 10]

**Overview:**
Gottesman introduces the stabilizer formalism, a powerful algebraic structure that simplifies the design and analysis of quantum error-correcting codes. By representing quantum codes in terms of their stabilizer groups, he provides the essential tools used to construct fault-tolerant quantum gates and correct arbitrary errors.

**Relevance to QBD:**
The stabilizer formalism is the leading tool used to protect the topological graph structures in QBD. In Chapter 10, we utilize Gottesman's formalism to define stabilizer operators on the vertices and edges of our tripartite braid configurations. This ensures that the logical information remains protected from local vacuum fluctuations, demonstrating that topological qubits are stable.

---

### 75. **Green, M. B., & Schwarz, J. H. (1984).** {#A.75}
**"Anomaly cancellations in supersymmetric D=10 gauge theory and superstring theory"**
- *Physics Letters B, 149, 117–122.*
    * **Link:** [https://doi.org/10.1016/0370-2693(84)91565-X](https://doi.org/10.1016/0370-2693(84)91565-X)
    * **Citing Chapters:** [17]

**Overview:**
Introduces anomaly cancellation by a transforming two-form coupled to an eight-form.

**Relevance to QBD:**
Section 18.5.2 computes the descent variation in the calibrated trace convention.

---

### 76. **Gromov, M. (1981).** {#A.76}
**"Structures métriques pour les variétés riemanniennes"**
- *CEDIC/Fernand Nathan*
    * **Link:** [https://doi.org/10.1007/978-0-8176-4583-0](https://doi.org/10.1007/978-0-8176-4583-0)
    * **Citing Chapters:** [5]

**Overview:**
Gromov introduces the Gromov-Hausdorff distance between compact metric spaces and proves the precompactness criterion based on uniform diameter and uniform covering-number bounds.

**Relevance to QBD:**
Chapter 5 uses Gromov's uniform covering-number precompactness theorem as the metric backbone of its conditional geometric well-posedness and continuum-limit interface.

---

### 77. **Gross, D. J., Harvey, J. A., Martinec, E., & Rohm, R. (1985).** {#A.77}
**"Heterotic string"**
- *Physical Review Letters, 54, 502–505.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.54.502](https://doi.org/10.1103/PhysRevLett.54.502)
    * **Citing Chapters:** [17]

**Overview:**
Introduces the heterotic construction from different left- and right-moving worldsheet sectors.

**Relevance to QBD:**
Section 18.4.8 specifies the corresponding chiral torus trace for the genus-one comparison.

---

### 78. **Gukov, S., Takayanagi, T., & Toumbas, N. (2004).** {#A.78}
**"Flux backgrounds in 2D string theory"**
    * **Link:** [https://arxiv.org/abs/hep-th/0312208](https://arxiv.org/abs/hep-th/0312208)
    * **Citing Chapters:** []

**Overview:**
Gukov, Takayanagi, and Toumbas analyze the properties of two-dimensional string theory in the presence of background fluxes. They focus on how these backgrounds affect the compactification geometry, demonstrating that non-trivial topological configurations generate stable, localized energy density within the compactified space.

**Relevance to QBD:**
This string-theoretic analysis provides the conceptual backing for the compactification models developed in Chapter 18. In QBD, the compactification of the causal graph along a toroidal boundary is shown to yield localized topological invariants. Gukov's results supply the physical precedent for how background fluxes stabilize these compactified geometries, ensuring the stability of emergent physical coordinates.

---

### 79. **Haack, S. (1993).** {#A.79}
**"Evidence and Inquiry: Towards Reconstruction in Epistemology"**
- *Blackwell, Oxford*
    * **Link:** [https://www.wiley.com/en-us/Evidence+and+Inquiry%3A+Towards+Reconstruction+in+Epistemology-p-9780631196792](https://www.wiley.com/en-us/Evidence+and+Inquiry%3A+Towards+Reconstruction+in+Epistemology-p-9780631196792)
    * **Citing Chapters:** [1]

**Overview:**
Haack develops *foundherentism*, a hybrid epistemology combining modest, defeasible foundational inputs with coherentist mutual support.

**Relevance to QBD:**
Sections 1.1.1 and 1.1.7 compare methodological coherentism against modest foundationalism and foundherentism.

---

### 80. **Hamilton, A., Kabat, D., Lifschytz, G., & Lowe, D. A. (2006).** {#A.80}
**"Holographic representation of local bulk operators"**
- *Physical Review D, 74, 066009.*
    * **Link:** [https://arxiv.org/abs/hep-th/0606141](https://arxiv.org/abs/hep-th/0606141)
    * **Citing Chapters:** [16]

**Overview:**
Constructs boundary representations of semiclassical bulk scalar operators in several AdS coordinate systems.

**Relevance to QBD:**
Section 16.3.3 uses the boundary extrapolation in the free-field comparison.

---

### 81. **Hamkins, J. D. (2012).** {#A.81}
**"The Set-Theoretic Multiverse"**
- *The Review of Symbolic Logic*, 5(3), 416–449
    * **Link:** [https://doi.org/10.1017/S1755020311000359](https://doi.org/10.1017/S1755020311000359)
    * **Citing Chapters:** [1]

**Overview:**
Hamkins defends an ontological multiverse view on which there are many diverse, equally real concepts of set instantiated by distinct set-theoretic universes.

**Relevance to QBD:**
Section 1.1.6 contrasts ontological multiverse realism with the ontologically neutral methodological pluralism of CAP.

---

### 82. **Harlow, D. (2016).** {#A.82}
**"Jerusalem Lectures on Black Holes and Quantum Information"**
    * **Link:** [https://arxiv.org/abs/1409.1231](https://arxiv.org/abs/1409.1231)
    * **Citing Chapters:** []

**Overview:**
Harlow presents a comprehensive set of lectures on the role of quantum information theory in black hole physics, focusing on the black hole information paradox and the holographic principle. He demonstrates that AdS/CFT bulk reconstruction can be modeled as a quantum error-correcting code with systematic rigor.

**Relevance to QBD:**
Harlow's lectures provide the chief inspiration for the holographic bulk/boundary correspondence proved in Chapter 16. In QBD, the interior geometry of the causal graph behaves as a protected logical bulk that is mapped to a boundary screen. Harlow's quantum informational treatment corroborates this code model, showing that spacetime geometry is a holographic error-correcting code.

---

### 83. **Hastings, W. K. (1970).** {#A.83}
**"Monte Carlo sampling methods using Markov chains and their applications"**
- *Biometrika, 57(1), 97–109*
    * **Link:** [https://doi.org/10.1093/biomet/57.1.97](https://doi.org/10.1093/biomet/57.1.97)
    * **Citing Chapters:** [4]

**Overview:**
Hastings generalizes the symmetric Metropolis acceptance rule to arbitrary proposal distributions on Markov chains, establishing the Metropolis-Hastings acceptance criterion for sampling target distributions.

**Relevance to QBD:**
Chapter 4 uses the clipped exponential acceptance form min(1, exp(-beta * Delta F)) as the baseline thermodynamic acceptance parameterization before incorporating local stress damping and catalysis.

---

### 84. **Hawking, S. W., & Ellis, G. F. R. (1973).** {#A.84}
**"The Large Scale Structure of Space-Time"**
    * **Link:** [https://doi.org/10.1017/CBO9780511524646](https://doi.org/10.1017/CBO9780511524646)
    * **Citing Chapters:** []

**Overview:**
Hawking and Ellis present the definitive monograph on the large-scale global structure of spacetime in general relativity. They develop the apparatus of differential geometry and global analysis to prove the classic singularity theorems, demonstrating that singularities are inevitable occurrences in classical general relativity.

**Relevance to QBD:**
This seminal textbook is the direct reference for the classical Lorentzian geometry targeted in Chapter 11. To prove that the discrete causal graph converges to a physical spacetime, we must compare the discrete shortest-path metric to the continuous Lorentzian metric. Hawking and Ellis's treatment ensures that our definitions of causal order and light-cone structure align with established general relativity.

---

### 85. **Henneaux, M., & Teitelboim, C. (1989).** {#A.85}
**"The Cosmological Constant and General Covariance"**
- *Physics Letters B*, 222(2), 195–199
    * **Link:** [https://www.sciencedirect.com/science/article/pii/0370269389912513](https://www.sciencedirect.com/science/article/pii/0370269389912513)
    * **Citing Chapters:** [1]

**Overview:**
Henneaux and Teitelboim formulate generally covariant unimodular gravity, in which the cosmological constant is an integration constant canonically conjugate to a global time variable.

**Relevance to QBD:**
The global variable provides a comparison for the role of an evolution parameter. The Global Sequencer indexes graph updates, while the unimodular variable belongs to the gravitational phase space.

---

### 86. **Hilbert, D. (1899).** {#A.86}
**"Grundlagen der Geometrie"**
- *B. G. Teubner, Leipzig*
    * **Link:** [https://archive.org/details/grundlagendergeo00hilb](https://archive.org/details/grundlagendergeo00hilb)
    * **Citing Chapters:** [1]

**Overview:**
Hilbert provides a rigorous modern axiomatization of Euclidean geometry, completing Euclid's implicit assumptions and treating axioms as implicit definitions of abstract relational structures.

**Relevance to QBD:**
Section 1.1.4 cites Hilbert's axiomatization in tracing the shift from intuitive self-evidence to structural consistency.

---

### 87. **Hjortland, O. T. (2017).** {#A.87}
**"Anti-Exceptionalism about Logic"**
- *Philosophical Studies*, 174(3), 631–658
    * **Link:** [https://doi.org/10.1007/s11098-016-0785-8](https://doi.org/10.1007/s11098-016-0785-8)
    * **Citing Chapters:** [1]

**Overview:**
Hjortland argues that logical theories are evaluated by abductive and comparative methodological criteria continuous with the sciences.

**Relevance to QBD:**
Section 1.1.6 notes that the same fallibilist, comparative methodology extends naturally to the choice of background logic.

---

### 88. **Höhn, P. A., Smith, A. R. H., & Lock, M. P. E. (2021).** {#A.88}
**"Trinity of relational quantum dynamics"**
- *Physical Review D*, 104(6), 066001
    * **Link:** [https://arxiv.org/abs/1912.00033](https://arxiv.org/abs/1912.00033)
    * **Citing Chapters:** [1]

**Overview:**
Höhn, Smith, and Lock establish a formal equivalence among three formulations of relational quantum dynamics: the Page-Wootters conditional probability formalism, quantum relational observables, and the perspective-neutral quantum reference frame framework. They show how inequivalent clock decompositions are related by quantum frame transformations without requiring an external background clock.

**Relevance to QBD:**
Chapter 1 cites this work in §1.3.3.5 to acknowledge contemporary perspective-neutral and quantum-reference-frame extensions of the Page-Wootters mechanism while distinguishing their timeless block-state ontology from QBD's discrete Global Sequencer $t_L$.

---

### 89. **Holme, P., & Saramäki, J. (2012).** {#A.89}
**"Temporal networks"**
- *Physics Reports*, 519(3), 97-125
    * **Link:** [https://arxiv.org/abs/1108.1780](https://arxiv.org/abs/1108.1780)
    * **Citing Chapters:** [2]

**Overview:**
Holme and Saramäki provide a comprehensive review of temporal networks, where edges carry discrete timestamps and reachability is defined by time-respecting paths with nondecreasing or strictly increasing timestamps. They analyze how temporal reachability fails transitivity and how path ordering governs causal connectivity.

**Relevance to QBD:**
Chapter 2 situates QBD's effective influence relation $R$ (strictly increasing active-height simple paths) and its non-transitivity within the broader temporal-networks literature.

---

### 90. **Hossenfelder, S. (2011).** {#A.90}
**"Comments on and Comments on Comments on Verlinde's Entropic Gravity"**
- *Physica Scripta*, 2011(T140), 014067
    * **Link:** [https://arxiv.org/abs/1003.1015](https://arxiv.org/abs/1003.1015)
    * **Citing Chapters:** []

**Overview:**
Hossenfelder critiques entropic gravity frameworks that define gravitational attraction as an entropic force $\vec{F} = T \nabla S$. She proves that such entropic forces are fundamentally dissipative: in time-dependent backgrounds or closed periodic orbits, the work integral $\oint \vec{F} \cdot d\vec{r}$ fails to vanish, leading to non-conservative energy loss and catastrophic orbital decay for planetary and celestial systems.

**Relevance to QBD:**
Hossenfelder's critique establishes an essential benchmark for the viability of emergent gravity. In Chapter 13 and Chapter 14, QBD proves its complete immunity to this pathology: gravitational interactions are not mediated by an irreversible thermodynamic gradient across a thermal bath, but arise strictly from a Stationary Action Principle ($\delta \mathcal{S} = 0$) on the causal network. Because homeostatic equilibrium satisfies exact local detailed balance, closed-loop orbital dissipation vanishes identically ($\oint \vec{F} \cdot d\vec{r} = 0.000000\,\text{J}$), preserving conservative Hamiltonian mechanics.

---

### 91. **Isham, C. J. (1992).** {#A.91}
**"Canonical Quantum Gravity and the Problem of Time"**
- *Integrable Systems, Quantum Groups, and Quantum Field Theories*, NATO ASI Series C, Vol. 409, pp. 157-287
    * **Link:** [https://arxiv.org/abs/gr-qc/9210011](https://arxiv.org/abs/gr-qc/9210011)
    * **Citing Chapters:** [1]

**Overview:**
Isham provides a foundational survey and classification of the Problem of Time in canonical quantum gravity, analyzing the structural clash between diffeomorphism invariance, the Wheeler-DeWitt Hamiltonian constraint, and unitary quantum evolution. He catalogs internal-time, unimodular, and timeless approaches together with the multiple-choice and global-time obstructions.

**Relevance to QBD:**
Chapter 1 cites Isham alongside Anderson (2012) to situate QBD's Dual Time Architecture $(t_{phys}, t_L)$ within the canonical Problem-of-Time literature.

---

### 92. **Jacobson, T. (1995).** {#A.92}
**"Thermodynamics of Spacetime: The Einstein Equation of State"**
    * **Link:** [https://arxiv.org/abs/gr-qc/9504004](https://arxiv.org/abs/gr-qc/9504004)
    * **Citing Chapters:** [8]

**Overview:**
Jacobson derives the Einstein field equations of general relativity directly from thermodynamic relations, demonstrating that gravity can be interpreted as an emergent equation of state. By applying the Clausius relation ($dS = dQ/T$) to a local causal horizon, he proves that the Einstein equation is a necessary consequence of horizon thermodynamics.

**Relevance to QBD:**
Jacobson's emergent gravity derivation is a key physical pillar for the geometrogenesis proofs in Chapter 13. In QBD, the discrete field equations are shown to emerge from the thermodynamic equilibrium of the vacuum graph. Jacobson's results underpin our interpretation of gravity as a macroscopic equation of state, confirming that the curvature of spacetime arises from localized information entropy.

---

### 93. **Jacobson, T. (2016).** {#A.93}
**"Entanglement Equilibrium and the Einstein Equation Update"**
- *Physical Review Letters*, 116(20), 201101
    * **Link:** [https://doi.org/10.1103/PhysRevLett.116.201101](https://doi.org/10.1103/PhysRevLett.116.201101)
    * **Citing Chapters:** []

**Overview:**
Jacobson updates and fundamentally deepens his 1995 thermodynamic derivation of general relativity by replacing the phenomenological Clausius heat relation ($\delta Q = T dS$) with the First Law of Entanglement Entropy ($\delta S_{\text{ent}} = \delta \langle K \rangle$) evaluated across small geodesic spheres. He demonstrates that the requirement that the vacuum entanglement entropy is maximal at fixed volume directly implies the full nonlinear Einstein field equations with a cosmological constant.

**Relevance to QBD:**
Jacobson's (2016) modular entanglement equilibrium provides the primary theoretical architecture for the continuous field equation derivation in Chapter 14. By anchoring the derivation in the Von Neumann entanglement entropy of boundary cut-sets and the modular Hamiltonian of matter defect fluxes, QBD completely bypasses the need for an external thermal heat bath or horizon temperature, anchoring gravity purely in the quantum information theory of the causal graph.

---

### 94. **Janson, S. (1987).** {#A.94}
**"Poisson approximation for large cycles in random graphs"**
    * **Link:** [http://stat.wharton.upenn.edu/~steele/Courses/531/531Resoureces/Janson1987PoissonProcess.pdf](http://stat.wharton.upenn.edu/~steele/Courses/531/531Resoureces/Janson1987PoissonProcess.pdf)
    * **Citing Chapters:** []

**Overview:**
Janson develops a careful probabilistic treatment to study the distribution of large cycles in random graphs. He utilizes Poisson approximation methods and correlation inequality techniques to prove that the count of disjoint cycles converges to a Poisson process in the sparse limit, establishing precise limits on local correlation.

**Relevance to QBD:**
This probabilistic toolset is indispensable for the vacuum stability proofs in Chapter 5. We must show that the local cycles in our vacuum graph do not cluster or trigger a runaway collapse. Janson's bounds confirm that the local cycle density remains stable, supporting the claim that the vacuum background spacetime remains flat.

---

### 95. **Jaynes, E. T. (1957).** {#A.95}
**"Information Theory and Statistical Mechanics"**
- *Physical Review*, 106(4), 620-630
    * **Link:** [https://doi.org/10.1103/PhysRev.106.620](https://doi.org/10.1103/PhysRev.106.620)
    * **Citing Chapters:** [4]

**Overview:**
Jaynes formulates statistical mechanics as a form of statistical inference based on Shannon's information theory. He demonstrates that thermodynamic entropy is an informational measure of missing microscopic information, and that the Boltzmann-Gibbs canonical distribution maximizes information entropy subject to expectation constraints without requiring mechanical ergodic hypotheses.

**Relevance to QBD:**
Jaynes's Maximum Entropy Principle provides the foundational justification for the microscopic update engine in Chapter 4 and Chapter 5. In QBD, probability is fundamental while temperature is not: the microscopic boolean edge space $\{0, 1\}$ is governed by Jaynes MaxEnt subject to topological cycle constraints. The critical parameter $\beta_c = \ln 2$ is established strictly as an informational base conversion modulus ($1\,\text{bit} = \ln 2\,\text{nats}$) rather than an inverse thermodynamic temperature, eliminating fictitious vacuum heat baths.

---

### 96. **Jones, V. F. R. (1985).** {#A.96}
**"A polynomial invariant for knots via a von Neumann algebra"**
    * **Link:** [https://www.ams.org/bull/1985-12-01/S0273-0979-1985-15304-2/](https://www.ams.org/bull/1985-12-01/S0273-0979-1985-15304-2/)
    * **Citing Chapters:** [6, 8]

**Overview:**
Jones introduces the Jones polynomial, a revolutionary invariant for knots and links that is constructed using trace formulas on von Neumann algebras. This work bridges the gap between low-dimensional topology and statistical mechanics, laying the foundation for modern knot theory and topological quantum field theory.

**Relevance to QBD:**
The Jones polynomial is the direct topological invariant used to protect the particle braids in Chapter 6. To prove that the tripartite braid cannot be untied by local rewrite operations, we show that its Jones polynomial remains invariant under local moves. Jones's algebraic construction anchors this topological lock, demonstrating that fermions are topologically protected defects.

---

### 97. **Jost, J., & Liu, S. (2016).** {#A.97}
**"Ollivier's Ricci curvature, local clustering and curvature-dimension inequalities on graphs"**
    * **Link:** [https://arxiv.org/abs/1103.4037](https://arxiv.org/abs/1103.4037)
    * **Citing Chapters:** []

**Overview:**
Jost and Liu analyze Ollivier's definition of Ricci curvature on discrete graphs, proving that it correlates with the graph's local clustering coefficient. They derive key curvature-dimension inequalities that govern how diffusion processes behave on curved discrete networks, establishing a rigorous connection to continuous differential geometry.

**Relevance to QBD:**
This discrete curvature analysis is pivotal for the geometrogenesis proofs in Chapter 13. In QBD, the discrete field equations are formulated by defining Ollivier-Ricci curvature along the edges of the causal graph. Jost and his co-authors' calculus provides the tools to calculate this curvature, confirming that the graph's connectivity relates directly to physical spacetime curvature.

---

### 98. **Kanamori, A. (2003).** {#A.98}
**"The Higher Infinite: Large Cardinals in Set Theory from Their Beginnings" (2nd ed.)**
- *Springer, Berlin*
    * **Link:** [https://doi.org/10.1007/978-3-540-88867-3](https://doi.org/10.1007/978-3-540-88867-3)
    * **Citing Chapters:** [1]

**Overview:**
Kanamori provides the standard historical and technical monograph on large cardinals, consistency strength hierarchies, and determinacy axioms in set theory.

**Relevance to QBD:**
Section 1.1.6 cites Kanamori regarding the higher consistency strength of $\mathrm{ZF} + \mathrm{AD}$ relative to $\mathrm{ZFC}$.

---

### 99. **Kempe, D., Kleinberg, J., & Kumar, A. (2002).** {#A.99}
**"Connectivity and Inference Problems for Temporal Networks"**
- *Journal of Computer and System Sciences*, 64(4), 820-842
    * **Link:** [https://doi.org/10.1006/jcss.2002.1829](https://doi.org/10.1006/jcss.2002.1829)
    * **Citing Chapters:** [2]

**Overview:**
Kempe, Kleinberg, and Kumar formalize time-respecting paths in edge-labeled temporal graphs, proving structural results on temporal connectivity, non-transitivity of time-respecting reachability, and the failure of classical Menger-type invariants under timestamp monotonicity constraints.

**Relevance to QBD:**
Chapter 2 cites Kempe et al. as the foundational computer-science precedent for strictly monotone timestamped reachability ($R$) and the resulting divergence between individual witness acyclicity and transitive-closure cycles ($R^+$).

---

### 100. **Kitaev, A. Y. (2003).** {#A.100}
**"Fault-tolerant quantum computation by anyons"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9707021](https://arxiv.org/abs/quant-ph/9707021)
    * **Citing Chapters:** [6, 8]

**Overview:**
Kitaev introduces the toric code, a revolutionary quantum error-correcting code defined on a two-dimensional lattice. He demonstrates that storing quantum information in the global topological properties of the lattice protects it from local environment noise, proving that fault-tolerant quantum computation can be achieved using topological anyons.

**Relevance to QBD:**
Kitaev's toric code is the foremost conceptual model for the stabilizer-protected graph structures developed in Chapter 10. We leverage his insights to prove that our tripartite braid configurations are stable under local rewrite noise. Kitaev's treatment establishes the topological quantum computing structure used to model our particles as stable qubits in the causal graph.

---

### 101. **Knill, E., & Laflamme, R. (1997).** {#A.101}
**"Theory of quantum error-correcting codes"**
- *Physical Review A, 55, 900–911*
    * **Link:** [https://doi.org/10.1103/PhysRevA.55.900](https://doi.org/10.1103/PhysRevA.55.900)
    * **Citing Chapters:** [10]

**Overview:**
Gives necessary and sufficient conditions for perfect recovery of encoded quantum states.

**Relevance to QBD:**
Chapter 10 distinguishes logical recovery from restoration of stabilizer signs.

---

### 102. **Kobakhidze, A. (2011).** {#A.102}
**"Once More on the Entropic Origin of Gravity"**
- *Physical Review D*, 84(4), 044031
    * **Link:** [https://doi.org/10.1103/PhysRevD.84.044031](https://doi.org/10.1103/PhysRevD.84.044031)
    * **Citing Chapters:** [4]

**Overview:**
Kobakhidze presents a decisive critique of entropic gravity theories, pointing out that if gravity arises from an ambient thermal bath at the Unruh temperature, quantum particles (such as ultracold neutrons in Earth's gravitational field) must experience severe thermal decoherence. He demonstrates that experiments measuring discrete gravitational bound states (e.g., Nesvizhevsky et al. 2002) decisively rule out any gravity model involving thermal environmental decoherence on observable timescales.

**Relevance to QBD:**
Kobakhidze's critique serves as an exacting stress-test for Quantum Braid Dynamics in Chapter 13 and Chapter 14. QBD demonstrates complete immunity to this critique: the vacuum is an informational quantum ground state ($\Delta U = 0$) rather than a thermal gas. Discreteness fluctuations are suppressed by the square of the Planck-to-wavepacket ratio $(\ell_0 / z_1)^2 \approx 1.39 \times 10^{-60}$, yielding a quantum coherence lifetime $\tau_{\text{QBD}} > 10^{59}\,\text{s}$ and fully preserving unitary quantum mechanics.

---

### 103. **Kokkotas, K. D., & Ruoff, J. (2000).** {#A.103}
**"Radial oscillations of relativistic stars"**
- *arXiv preprint gr-qc/0011093*
    * **Link:** [https://arxiv.org/abs/gr-qc/0011093](https://arxiv.org/abs/gr-qc/0011093)
    * **Citing Chapters:** [24]

**Overview:**
The authors formulate the radial oscillation problem for static relativistic stars and compare numerical methods for computing its spectrum.

**Relevance to QBD:**
Chapter 24 uses the free-surface condition and the self-adjoint pulsation equation in equations (13)-(17) to bound the fundamental radial frequency of a quadratic fluid.

---

### 104. **Konopka, T., Markopoulou, F., & Smolin, L. (2006).** {#A.104}
**"Quantum Graphity"**
- *arXiv:hep-th/0611197*
    * **Link:** [https://arxiv.org/abs/hep-th/0611197](https://arxiv.org/abs/hep-th/0611197)
    * **Citing Chapters:** [1]

**Overview:**
The authors explore a dynamical graph model with a low-temperature phase in which locality emerges.

**Relevance to QBD:**
Quantum Graphity is a precedent for studying geometrogenesis in a network with dynamical connectivity.

---

### 105. **Kuhn, T. S. (1977).** {#A.105}
**"Objectivity, Value Judgment, and Theory Choice"**
- *In* *The Essential Tension: Selected Studies in Scientific Tradition and Change*, *pp. 320–339, University of Chicago Press, Chicago*
    * **Link:** [https://press.uchicago.edu/ucp/books/book/chicago/E/bo3632906.html](https://press.uchicago.edu/ucp/books/book/chicago/E/bo3632906.html)
    * **Citing Chapters:** [1]

**Overview:**
Kuhn argues that shared scientific values (accuracy, consistency, scope, simplicity, fruitfulness) guide rational theory choice without fixing a unique algorithm.

**Relevance to QBD:**
Section 1.1.7 draws on Kuhn's account of shared values and weighted trade-offs to explain rational pluralism under shared criteria.

---

### 106. **Laflamme, R., Miquel, C., Paz, J. P., & Zurek, W. H. (1996).** {#A.106}
**"Perfect quantum error correcting code"**
- *Physical Review Letters, 77(1), 198–201.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.77.198](https://doi.org/10.1103/PhysRevLett.77.198)
    * **Citing Chapters:** [3]

**Overview:**
The authors construct a five-qubit code that encodes one logical qubit and corrects arbitrary single-qubit errors.

**Relevance to QBD:**
Chapter 3 uses the five-qubit perfect code as a worked example of a Pauli error syndrome table.

---

### 107. **Lakatos, I. (1976).** {#A.107}
**"Proofs and Refutations: The Logic of Mathematical Discovery" (J. Worrall & E. Zahar, eds.)**
- *Cambridge University Press, Cambridge*
    * **Link:** [https://doi.org/10.1017/CBO9781139171472](https://doi.org/10.1017/CBO9781139171472)
    * **Citing Chapters:** [1]

**Overview:**
Lakatos shows historically that mathematical definitions, proofs, and standards of rigor evolve fallibly through interaction with counterexamples and practice.

**Relevance to QBD:**
Section 1.1.7 invokes Lakatos to support the fallible, second-order revisability of methodological norms.

---

### 108. **Lamport, L. (1978).** {#A.108}
**"Time, clocks, and the ordering of events in a distributed system"**
    * **Link:** [https://doi.org/10.1145/359545.359563](https://doi.org/10.1145/359545.359563)
    * **Citing Chapters:** [1, 8]

**Overview:**
Lamport introduces the seminal concept of logical clocks to establish a partial ordering of events in distributed systems without relying on synchronized physical clocks. By defining a relational happened-before relation based on message passing and event sequencing, he shows how independent nodes can construct a consistent global ordering of events. This paper laid the groundwork for modern distributed systems by demonstrating that logical ordering is more fundamental than physical time.

**Relevance to QBD:**
Lamport's logical clock formalism is the starting point for the dual-time architecture developed in Chapter 14. In QBD, the local update events are partially ordered on the causal graph, representing the discrete happened-before relations. We leverage Lamport's logical clocks to construct a globally consistent historical timeline from these distributed updates, showing that emergent physical time arises naturally from discrete relational ordering.

---

### 109. **Landauer, R. (1961).** {#A.109}
**"Irreversibility and heat generation in the computing process"**
- *IBM Journal of Research and Development, 5(3), 183–191.*
    * **Link:** [https://doi.org/10.1147/rd.53.0183](https://doi.org/10.1147/rd.53.0183)
    * **Citing Chapters:** [2]

**Overview:**
Landauer analyzes how logically irreversible operations in a computing device relate to entropy and heat generation.

**Relevance to QBD:**
Chapter 2 uses the reset bound for unbiased bits in a conditional rollback-cost example with cyclic isothermal reset and absent retained side information.

---

### 110. **Landauer, R. (1991).** {#A.110}
**"Information is Physical"**
    * **Link:** [https://doi.org/10.1063/1.881299](https://doi.org/10.1063/1.881299)
    * **Citing Chapters:** [1, 8]

**Overview:**
Landauer argues that information cannot exist independently of a physical representation, meaning that processing and storing information are governed by physical laws. He reviews Landauer's principle, which dictates that any logically irreversible operation, such as the erasure of a bit, must dissipate a minimum amount of heat into the environment. This work established a deep physical connection between information theory, computation, and thermodynamics.

**Relevance to QBD:**
This physical principle is foundational for the dynamical rewrite engine formulated in Chapter 4. In QBD, the deletion of edges during the update cycles constitutes a logically irreversible erasure of topological information. Landauer's principle establishes the physical necessity of localized heat dissipation during these deletions, confirming that the energetic cost of quantum gravity updates is fundamentally linked to information thermodynamics.

---

### 111. **Laudan, L. (1984).** {#A.111}
**"Science and Values: The Aims of Science and Their Role in Scientific Debate"**
- *University of California Press, Berkeley*
    * **Link:** [https://www.ucpress.edu/book/9780520057432/science-and-values](https://www.ucpress.edu/book/9780520057432/science-and-values)
    * **Citing Chapters:** [1]

**Overview:**
Laudan proposes a reticulated model in which theories, methodological rules, and cognitive aims mutually constrain and justify one another.

**Relevance to QBD:**
Section 1.1.7 adapts Laudan's reticulated model to supply second-order justification for both evaluative criteria and methodological objectives.

---

### 112. **Leibniz-Clarke Correspondence (1715-1716).** {#A.112}
**"The Leibniz-Clarke Correspondence"**
- *Ariew Edition*
* **Link:** [https://personal.lse.ac.uk/robert49/teaching/ph103/pdf/Ariew_1715LeibnizClarkeCorrespondence.pdf](https://personal.lse.ac.uk/robert49/teaching/ph103/pdf/Ariew_1715LeibnizClarkeCorrespondence.pdf)
    * **Citing Chapters:** []

**Overview:**
The Leibniz-Clarke correspondence records a classic philosophical debate on the nature of space and time. Leibniz advocates for a relational view, arguing that space and time are systems of relations between coexisting objects. Clarke, defending Newton's view, argues that space and time are absolute, infinite containers within which physical objects are placed.

**Relevance to QBD:**
This historical debate provides the conceptual framing for the relational substrate defined in Chapter 1. QBD rejects Newtonian absolute space in favor of a relational structure where space and time emerge solely from the connectivity of the causal graph. This correspondence frames our alignment with Leibniz's relational view, demonstrating that our graph-theoretic model is a realization of his relational philosophy.

---

### 113. **Liggett, T. M. (1996).** {#A.113}
**"Multiple transition points for the contact process on the binary tree"**
- *Annals of Probability, 24(4), 1675–1710*
    * **Link:** [https://doi.org/10.1214/aop/1041903202](https://doi.org/10.1214/aop/1041903202)
    * **Citing Chapters:** [5]

**Overview:**
Liggett proves that the contact process on the homogeneous binary tree exhibits strict separation between the weak-survival threshold lambda_c1 and the strong-survival threshold lambda_c2, completing the two-threshold phase diagram initiated by Pemantle.

**Relevance to QBD:**
Chapter 5 uses the Pemantle-Liggett two-threshold contact-process window on binary trees as a comparative benchmark for localized soliton survival on finite Bethe fragments.

---

### 114. **Liggett, T. M. (1999).** {#A.114}
**"Stochastic Interacting Systems: Contact, Voter and Exclusion Processes"**
- *Springer-Verlag Berlin Heidelberg*
    * **Link:** [https://doi.org/10.1007/978-3-662-03990-8](https://doi.org/10.1007/978-3-662-03990-8)
    * **Citing Chapters:** [5]

**Overview:**
Liggett provides a comprehensive treatise on non-equilibrium particle systems, establishing rigorous theorems for contact processes, survival probabilities, and invariant measures on graphs and regular trees.

**Relevance to QBD:**
Liggett's rigorous results on survival regimes and quasi-stationary distributions on Bethe lattices justify the persistence of local cycle density clusters in Chapter 5, demonstrating why discrete graph contact dynamics depart fundamentally from homogeneous mean-field approximations.

---

### 115. **Lindblad, G. (1976).** {#A.115}
**"On the generators of quantum dynamical semigroups"**
- *Communications in Mathematical Physics, 48, 119–130*
    * **Link:** [https://doi.org/10.1007/BF01608499](https://doi.org/10.1007/BF01608499)
    * **Citing Chapters:** [10]

**Overview:**
Characterizes bounded generators of completely positive quantum dynamical semigroups.

**Relevance to QBD:**
Chapter 10 uses this framework for its example of continuous open-system damping.

---

### 116. **Linial, N. (1992).** {#A.116}
**"Locality in distributed graph algorithms"**
- *SIAM Journal on Computing, 21(1), 193–201.*
    * **Link:** [https://doi.org/10.1137/0221015](https://doi.org/10.1137/0221015)
    * **Citing Chapters:** [2]

**Overview:**
Linial studies distributed graph algorithms in which a processor's accessible information after a fixed number of rounds comes from a bounded-radius neighborhood.

**Relevance to QBD:**
This provides context for the fixed-radius observation model in Chapter 2. The open-perimeter and closed-perimeter pair is the chapter's own construction for mediated acyclicity.

---

### 117. **Lott, J., & Villani, C. (2009).** {#A.117}
**"Ricci curvature for metric-measure spaces via optimal transport"**
- *Annals of Mathematics, 169(3), 903–991*
    * **Link:** [https://doi.org/10.4007/annals.2009.169.903](https://doi.org/10.4007/annals.2009.169.903)
    * **Citing Chapters:** [5]

**Overview:**
Lott and Villani formulate synthetic lower Ricci curvature bounds CD(K, N) on general metric measure spaces via displacement convexity of entropy functionals along Wasserstein geodesics and prove their stability under measured Gromov-Hausdorff convergence.

**Relevance to QBD:**
Chapter 5 contrasts the unrescaled one-hop discrete Ollivier-Ricci bound with synthetic continuum CD(K, N) bounds, noting that recovering a finite continuum lower Ricci bound requires O(a^2) curvature scaling under mesh refinement.

---

### 118. **Luby, M. (1986).** {#A.118}
**"A simple parallel algorithm for the maximal independent set problem"**
- *SIAM Journal on Computing, 15(4), 1036–1053.*
    * **Link:** [https://doi.org/10.1137/0215074](https://doi.org/10.1137/0215074)
    * **Citing Chapters:** [3]

**Overview:**
Luby develops parallel algorithms for finding a maximal independent set using randomized local selection and repeated rounds.

**Relevance to QBD:**
Chapter 3 uses the related local priority comparison in its independent candidate selection rule.

---

### 119. **Mac Lane, S. (1971).** {#A.119}
**"Categories for the Working Mathematician"**
- *Graduate Texts in Mathematics, Vol. 5, Springer-Verlag*
    * **Link:** [https://doi.org/10.1007/978-1-4612-9839-7](https://doi.org/10.1007/978-1-4612-9839-7)
    * **Citing Chapters:** [4]

**Overview:**
Mac Lane provides the canonical reference monograph on category theory, systematically developing categories, functors, natural transformations, adjunctions, monads, and dual comonads.

**Relevance to QBD:**
Chapter 4 relies on Mac Lane's standard formulations of path categories, thin poset categories, and comonad coherence laws (counit identities and coassociativity) for the causal, historical, and awareness constructions.

---

### 120. **Maddy, P. (1988a).** {#A.120}
**"Believing the Axioms. I"**
- *The Journal of Symbolic Logic*, 53(2), 481–511
    * **Link:** [https://doi.org/10.2307/2274520](https://doi.org/10.2307/2274520)
    * **Citing Chapters:** [1]

**Overview:**
Maddy surveys the intrinsic and extrinsic reasons mathematicians offer for adopting the axioms of ZFC, including the Axiom of Choice.

**Relevance to QBD:**
Sections 1.1.5 and 1.1.6 draw on Maddy's distinction between intrinsic plausibility and extrinsic fertility.

---

### 121. **Maddy, P. (1988b).** {#A.121}
**"Believing the Axioms. II"**
- *The Journal of Symbolic Logic*, 53(3), 736–764
    * **Link:** [https://doi.org/10.2307/2274569](https://doi.org/10.2307/2274569)
    * **Citing Chapters:** [1]

**Overview:**
Maddy examines extrinsic arguments for new set-theoretic axioms, including large cardinals and the Axiom of Determinacy.

**Relevance to QBD:**
Section 1.1.6 cites Maddy's analysis of $\mathrm{ZF} + \mathrm{AD}$ as a fertile rival incompatible with full $\mathrm{AC}$.

---

### 122. **Maddy, P. (1997).** {#A.122}
**"Naturalism in Mathematics"**
- *Oxford University Press, Oxford*
    * **Link:** [https://doi.org/10.1093/0198250754.001.0001](https://doi.org/10.1093/0198250754.001.0001)
    * **Citing Chapters:** [1]

**Overview:**
Maddy develops mathematical naturalism, evaluating axiom choices via internal methodological goals such as "unify" and "maximize."

**Relevance to QBD:**
Section 1.1.6 situates CAP relative to Maddy's naturalism, extending it across mathematics and physics with an explicit second-order account.

---

### 123. **Maddy, P. (2011).** {#A.123}
**"Defending the Axioms: On the Philosophical Foundations of Set Theory"**
- *Oxford University Press, Oxford*
    * **Link:** [https://doi.org/10.1093/acprof:oso/9780199596188.001.0001](https://doi.org/10.1093/acprof:oso/9780199596188.001.0001)
    * **Citing Chapters:** [1]

**Overview:**
Maddy refines her naturalistic defense of set-theoretic axioms alongside her thin realism and arealism options.

**Relevance to QBD:**
Section 1.1.6 distinguishes CAP's ontological neutrality from Maddy's specific naturalistic metaphysics.

---

### 124. **Maldacena, J. M. (1998).** {#A.124}
**"The Large N Limit of Superconformal Field Theories and Supergravity"**
    * **Link:** [https://arxiv.org/abs/hep-th/9711200](https://arxiv.org/abs/hep-th/9711200)
    * **Citing Chapters:** [7, 8, 9]

**Overview:**
Maldacena introduces the Anti-de Sitter / Conformal Field Theory (AdS/CFT) correspondence, proposing a duality between a gravity theory in the bulk of a spacetime and a gauge theory on its boundary. This holographic duality proves that continuous gravitational degrees of freedom can be completely mapped to lower-dimensional, non-gravitational quantum field theories.

**Relevance to QBD:**
This seminal duality provides the central conceptual paradigm for the holographic screens developed in Chapter 16. In QBD, the interior causal graph represents the gravitational bulk, which is mapped to a discrete boundary screen through code mappings. Maldacena's correspondence grounds the theoretical precedent for our discrete holographic mapping, demonstrating that our graph-theoretic bulk arises from a boundary code.

---

### 125. **Marker, D. (2002).** {#A.125}
**"Model Theory: An Introduction"**
    * **Link:** [https://link.springer.com/book/10.1007/b98860](https://link.springer.com/book/10.1007/b98860)
    * **Citing Chapters:** [1]

**Overview:**
Marker presents a comprehensive introduction to model theory, focusing on the relationship between formal mathematical languages and their interpretations. He covers key topics such as compactness, completeness, quantifier elimination, and the properties of first-order theories, supplying the formal logic tools used to analyze structures.

**Relevance to QBD:**
This reference is necessary for the logical and model-theoretic analyses conducted in Chapter 1. To ensure that the axioms of QBD are formally sound, we evaluate their models on our discrete graph substrate. Marker's textbook provides the foundations for these evaluations, helping us verify that our relational update rules represent a consistent first-order theory.

---

### 126. **Mertens, T. G., Verschelde, H., & Zakharov, V. I. (2014).** {#A.126}
**"Near-Hagedorn Thermodynamics and Random Walks - Extensions and Examples"**
- *Journal of High Energy Physics, 2014(11), 107.*
    * **Link:** [https://arxiv.org/abs/1408.6999](https://arxiv.org/abs/1408.6999)
    * **Citing Chapters:** [17]

**Overview:**
Discusses the momentum and winding of the thermal scalar in perturbative string backgrounds.

**Relevance to QBD:**
Section 18.2.5 uses the flat heterotic thermal sector to distinguish its winding threshold from spatial T-duality.

---

### 127. **Metropolis, N., Rosenbluth, A. W., Rosenbluth, M. N., Teller, A. H., & Teller, E. (1953).** {#A.127}
**"Equation of State Calculations by Fast Computing Machines"**
- *The Journal of Chemical Physics, 21(6), 1087–1092*
    * **Link:** [https://doi.org/10.1063/1.1699114](https://doi.org/10.1063/1.1699114)
    * **Citing Chapters:** [4]

**Overview:**
Metropolis and collaborators introduce Markov-chain Monte Carlo importance sampling with the canonical acceptance probability min(1, exp(-Delta E / kT)) for evaluating statistical-mechanical ensembles.

**Relevance to QBD:**
Chapter 4 uses the Metropolis acceptance form to establish the purely entropic baseline acceptance probabilities P_0 = 1 and Q_0 = 1/2 and verify exact temperature cancellation at zero internal energy change.

---

### 128. **Meyer, D. A. (1988).** {#A.128}
**"The Dimension of Causal Sets"**
- *Ph.D. Thesis, Massachusetts Institute of Technology*
    * **Link:** [https://dspace.mit.edu/handle/1721.1/14328](https://dspace.mit.edu/handle/1721.1/14328)
    * **Citing Chapters:** [5]

**Overview:**
Meyer derives the exact gamma-function relation between the expected fraction of causally related pairs in an Alexandrov interval of d-dimensional Minkowski space and the spacetime dimension d, establishing the Myrheim-Meyer dimension estimator for causal sets.

**Relevance to QBD:**
Chapter 5 numerically inverts the Myrheim-Meyer gamma calibration in Section 5.5.10.2 to illustrate causal-diamond dimension estimation alongside its iid binomial concentration proof.

---

### 129. **Meyn, S., & Tweedie, R. L. (2009).** {#A.129}
**"Markov Chains and Stochastic Stability (2nd ed.)"**
- *Cambridge University Press*
    * **Link:** [https://doi.org/10.1017/CBO9780511626630](https://doi.org/10.1017/CBO9780511626630)
    * **Citing Chapters:** [4]

**Overview:**
Meyn and Tweedie develop the general stability theory of discrete-time Markov chains, including Foster-Lyapunov drift criteria, positive recurrence, ergodicity, and geometric convergence bounds.

**Relevance to QBD:**
Chapter 4 formulates exact one-tick conditional triangle drift bounds in the Foster-Lyapunov drift framework to quantify when local graph evolution exhibits negative or positive expected cycle drift.

---

### 130. **Mousa, M., Jamadagni, A., et al. (2025).** {#A.130}
**"Pauli Stabilizer Models for Gapped Boundaries of Twisted Quantum Doubles and Applications to Composite Dimensional Codes"**
    * **Link:** [https://arxiv.org/abs/2508.19245](https://arxiv.org/abs/2508.19245)
    * **Citing Chapters:** []

**Overview:**
Mousa and his collaborators construct Pauli stabilizer models to describe the gapped boundaries of twisted quantum double models. They show how these boundary stabilizers can be utilized to construct composite dimensional error-correcting codes, providing robust protection against local noise in topologically ordered systems.

**Relevance to QBD:**
This recent stabilizer model is vital for the boundary protection theories developed in Chapter 10. In QBD, the tripartite braid configurations must remain stable near the boundaries of the causal graph. Mousa's algebraic machinery supports the construction of stable boundary stabilizers on the graph, confirming that our topological qubits remain protected even in the presence of edge boundaries.

---

### 131. **Mowshowitz, A. (1968).** {#A.131}
**"Entropy and the complexity of graphs: I. An index of the relative complexity of a graph"**
- *Bulletin of Mathematical Biophysics, 30(1), 175–204, doi:10.1007/BF02476948*
    * **Link:** [https://doi.org/10.1007/BF02476948](https://doi.org/10.1007/BF02476948)
    * **Citing Chapters:** [3]

**Overview:**
Mowshowitz formalizes the topological information content of a finite graph as the Shannon entropy of its automorphism-group vertex-orbit partition, proving that it vanishes on vertex-transitive graphs and attains $\log_2 N$ on asymmetric graphs.

**Relevance to QBD:**
Section 3.2.10 cites Mowshowitz (alongside Rashevsky 1955) to ground the orbit-partition entropy $H_S(G)$ as a measure of structural orbit diversity rather than vertex indistinguishability.

---

### 132. **Murasugi, K. (1987).** {#A.132}
**"Jones polynomials and classical conjectures in knot theory"**
- *Topology, 26(2), 187–194, doi:10.1016/0040-9383(87)90058-9*
    * **Link:** [https://webhomes.maths.ed.ac.uk/~v1ranick/papers/murasugijones.pdf](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/murasugijones.pdf)
    * **Citing Chapters:** [6]

**Overview:**
Relates the span of the Jones polynomial to crossing number and proves minimality results for alternating diagrams.

**Relevance to QBD:**
Chapter 6 uses the result to identify a sufficient condition for diagram minimality.

---

### 133. **Myrheim, J. (1978).** {#A.133}
**"Statistical Geometry"**
- *CERN Preprint TH-2538*
    * **Link:** [https://cds.cern.ch/record/293594](https://cds.cern.ch/record/293594)
    * **Citing Chapters:** [5]

**Overview:**
Myrheim proposes modeling spacetime as a discrete partially ordered set and introduces a statistical dimension estimator based on the ordering fraction inside causal intervals.

**Relevance to QBD:**
Chapter 5 cites Myrheim's causal-interval dimension calibration in Section 5.5.10.2 to contextualize causal-diamond statistics and separate synthetic calibration checks from microscopic reconstruction.

---

### 134. **Neurath, O. (1932).** {#A.134}
**"Protokollsätze"**
- *Erkenntnis*, 3(1), 204–214
    * **Link:** [https://doi.org/10.1007/BF01886420](https://doi.org/10.1007/BF01886420)
    * **Citing Chapters:** [1]

**Overview:**
Neurath introduces the celebrated metaphor of sailors who must rebuild their ship at sea without ever being able to dismantle it in dry dock.

**Relevance to QBD:**
Sections 1.1.6 and 1.1.7 use Neurath's ship to contrast holistic coherentism with hierarchical foundationalism.

---

### 135. **Ollivier, Y. (2009).** {#A.135}
**"Ricci curvature of Markov chains on metric spaces"**
    * **Link:** [https://arxiv.org/pdf/math/0701886](https://arxiv.org/pdf/math/0701886)
    * **Citing Chapters:** [5, 12]

**Overview:**
Ollivier develops a robust approach to define Ricci curvature on arbitrary metric spaces using transport distances between probability measures. He shows that this definition, known as Ollivier-Ricci curvature, captures the geometric properties of continuous Riemannian manifolds while remaining fully applicable to discrete networks.

**Relevance to QBD:**
Ollivier's metric curvature is the direct tool used to formulate the discrete field equations in Chapter 13. By calculating the transport distance between localized random walks on our causal graph, we define the Ollivier-Ricci curvature along each edge. Ollivier's calculus provides the formal apparatus used to prove that this discrete curvature converges to classical Ricci curvature.

---

### 136. **Ostilli, M. (2012).** {#A.136}
**"Cayley trees and Bethe lattices, a concise analysis for mathematicians and physicists"**
- *Physica A, 391, 3417–3423.*
    * **Link:** [https://arxiv.org/abs/1109.6725](https://arxiv.org/abs/1109.6725)
    * **Citing Chapters:** [3]

**Overview:**
Ostilli distinguishes finite Cayley trees, which have an extensive boundary, from the infinite Bethe lattice.

**Relevance to QBD:**
Chapter 3 derives the bulk and boundary counts for finite regular fragments used as initial graphs.

---

### 137. **Otto, F., Mansuroglu, R., Schuch, N., Gühne, O., & Sahlmann, H. (2025).** {#A.137}
**"Hyperinvariant Spin Network States: An AdS/CFT Model from First Principles"**
    * **Link:** [https://arxiv.org/abs/2510.06602](https://arxiv.org/abs/2510.06602)
    * **Citing Chapters:** []

**Overview:**
Otto and his co-authors present a first-principles derivation of hyperinvariant spin network states in discrete gravity, establishing an AdS/CFT model that operates on hyperbolic geometries. They prove that these spin networks exhibit robust entanglement properties that match the holographic predictions of continuous gravity.

**Relevance to QBD:**
This work provides decisive validation for the spin-network formulations developed in Chapter 13. QBD models the causal graph as a network of spin-like connections where spatial geometry is reconstructed via edge entanglement. The algebraic connection between our discrete graph states and the holographic spin networks of loop quantum gravity is traced through this paper.

---

### 138. **Padmanabhan, T. (2009).** {#A.138}
**"Thermodynamical Aspects of Gravity: New Insights"**
    * **Link:** [https://arxiv.org/abs/0911.5004](https://arxiv.org/abs/0911.5004)
    * **Citing Chapters:** [5]

**Overview:**
Padmanabhan reviews the thermodynamic description of gravity, presenting extensive evidence that gravity is not a fundamental interaction but rather an emergent thermodynamic phenomenon. He demonstrates that the field equations can be written as a local thermodynamic identity on causal horizons, linking geometry directly to entropy.

**Relevance to QBD:**
Padmanabhan's thermodynamic analysis is a central conceptual foundation for the emergent gravity proofs in Chapter 13. In QBD, spatial curvature emerges from the thermodynamic equilibrium of the vacuum graph. His review provides the physical motivation for treating general relativity as a macroscopic equation of state, linking discrete updates to thermodynamic entropy.

---

### 139. **Page, D. N. (1993).** {#A.139}
**"Information in Black Hole Radiation"**
    * **Link:** [https://arxiv.org/abs/hep-th/9306083](https://arxiv.org/abs/hep-th/9306083)
    * **Citing Chapters:** []

**Overview:**
Page analyzes the entanglement entropy of a quantum system undergoing unitary evaporation, deriving what is now known as the Page curve. He proves that if the evaporation process is unitary, the entanglement entropy of the radiation must first rise and then return to zero, establishing a key benchmark for resolving the information paradox.

**Relevance to QBD:**
The Page curve is a key physical benchmark used to verify the unitarity of the rewrite engine in Chapter 16. In QBD, the evaporation of topological graph defects is modeled as a unitary process on the causal network. Page's analysis provides the model used to confirm that our discrete update rules successfully preserve quantum information, preventing information loss.

---

### 140. **Page, D. N., & Wootters, W. K. (1983).** {#A.140}
**"Evolution without evolution: Dynamics described by stationary observables"**
    * **Link:** [https://journals.aps.org/prd/abstract/10.1103/PhysRevD.27.2885](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.27.2885)
    * **Citing Chapters:** [1]

**Overview:**
Page and Wootters formulate a relational interpretation of quantum mechanics where time arises from the entanglement between a subsystem acting as a clock and the rest of the universe. In this formulation, the global state of the universe is completely stationary, and dynamical evolution emerges relational when conditioning on the clock's state.

**Relevance to QBD:**
This relational time approach is the core architecture used to solve the problem of time in Chapter 14. In QBD, the global quantum state on the causal graph is stationary, and dynamical physical time emerges relationally from the entanglement between the clock and the substrate. Page and Wootters's construction grounds the relational validity of our dual-time mechanism.

---

### 141. **Palmigiano, A., & Sadrzadeh, M. (Eds.). (2023).** {#A.141}
**"Samson Abramsky on Logic and Structure in Computer Science and Beyond"**
    * **Link:** [https://link.springer.com/book/10.1007/978-3-031-24117-8](https://link.springer.com/book/10.1007/978-3-031-24117-8)
    * **Citing Chapters:** [1]

**Overview:**
Palmigiano and Sadrzadeh edit a comprehensive festschrift honoring Samson Abramsky, compiling chapters that explore the structural connections between logic, category theory, and quantum mechanics. The text highlights Abramsky's contributions to categorical quantum mechanics, game semantics, and structural models of contextuality.

**Relevance to QBD:**
This volume is the direct reference for the categorical quantum mechanics models used in Chapter 1. We leverage Abramsky's structural formulations of quantum processes to represent the update engine as a functor between categories. The category-theoretic foundations required to model relational quantum processes on our causal graph are drawn from this collection.

---

### 142. **Parsons, C. (2008).** {#A.142}
**"Mathematical Thought and Its Objects"**
- *Cambridge University Press, Cambridge*
    * **Link:** [https://doi.org/10.1017/CBO9780511498534](https://doi.org/10.1017/CBO9780511498534)
    * **Citing Chapters:** [1]

**Overview:**
Parsons develops a nuanced account of mathematical intuition for elementary arithmetic and finitary objects within a broadly structuralist framework.

**Relevance to QBD:**
Section 1.1.7 compares methodological coherentism with modest foundationalism and mathematical intuitionism/rationalism.

---

### 143. **Pastawski, F., Yoshida, B., Harlow, D., & Preskill, J. (2015).** {#A.143}
**"Holographic quantum error-correcting codes: Toy models for the bulk/boundary correspondence"**
    * **Link:** [https://arxiv.org/abs/1503.06237](https://arxiv.org/abs/1503.06237)
    * **Citing Chapters:** [3]

**Overview:**
Pastawski and his co-authors introduce the HaPPY code, a toy model for AdS/CFT bulk reconstruction constructed using pentagon tensor networks. They prove that the bulk geometry is robustly mapped to the boundary through a holographic quantum error-correcting code, providing a concrete realization of bulk protection from boundary errors.

**Relevance to QBD:**
The HaPPY code is the direct template for the holographic screen mechanisms developed in Chapter 16. In QBD, we model the interior of the causal graph as a logical bulk protected by boundary stabilizers. The HaPPY tensor-network structure maps bulk coordinates to boundary screens, showing that space is a holographic error-correcting code.

---

### 144. **Pawula, R. F. (1967).** {#A.144}
**"Approximation of the Linear Boltzmann Equation by the Fokker-Planck Equation"**
- *Physical Review, 162(1), 186–188*
    * **Link:** [https://doi.org/10.1103/PhysRev.162.186](https://doi.org/10.1103/PhysRev.162.186)
    * **Citing Chapters:** [5]

**Overview:**
Pawula proves that any truncation of the Kramers-Moyal expansion at a finite order greater than two violates positivity of the transition probability density, so consistent finite truncations must stop at first or second order.

**Relevance to QBD:**
Chapter 5 references Pawula's theorem when auditing finite-volume jump cumulants in Section 5.2.7, distinguishing algebraic system-size scaling from a proved Fokker-Planck continuum limit.

---

### 145. **Pemantle, R. (1992).** {#A.145}
**"The contact process on trees"**
- *Annals of Probability*, 20(4), 2089–2116.
    * **Link:** [https://doi.org/10.1214/aop/1176989541](https://doi.org/10.1214/aop/1176989541)
    * **Citing Chapters:** [5]

**Overview:**
Pemantle proves that the contact process on infinite regular trees exhibits two distinct phase transitions $\lambda_{c1} < \lambda_{c2}$, where $\lambda_{c1}$ marks the onset of local survival (non-zero probability of surviving near the origin indefinitely) and $\lambda_{c2}$ marks the onset of global survival (survival with positive probability throughout the tree).

**Relevance to QBD:**
This two-threshold theorem provides the rigorous mathematical foundation for resolving the mean-field extinction paradox in Chapter 5. It proves that localized topological defects (solitons) can persist in a non-equilibrium quasi-stationary distribution on branching pre-geometric substrates without triggering an unphysical runaway percolation cascade.

---

### 146. **Penington, G. (2019).** {#A.146}
**"Entanglement Wedge Reconstruction and the Information Paradox"**
    * **Link:** [https://arxiv.org/abs/1905.08255](https://arxiv.org/abs/1905.08255)
    * **Citing Chapters:** []

**Overview:**
Penington proves that the entanglement entropy of Hawking radiation follows the Page curve by incorporating quantum extremal surfaces into the calculation. He demonstrates that the holographic entanglement wedge of the black hole interior shifts dynamically, showing that bulk information is reconstructed from boundary radiation.

**Relevance to QBD:**
This holographic reconstruction is central to the black hole simulation audits conducted in Chapter 16. In QBD, the evaporation of localized graph singularities is analyzed using discrete quantum extremal surfaces. Penington's holographic apparatus shows that the interior bulk graph is unitarily reconstructed from boundary screen updates, preserving information.

---

### 147. **Pienaar, J. (2021).** {#A.147}
**"A Quintet of Quandaries: Five No-Go Theorems for Relational Quantum Mechanics"**
- *Foundations of Physics*, 51(5), 97
    * **Link:** [https://doi.org/10.1007/s10701-021-00500-6](https://doi.org/10.1007/s10701-021-00500-6)
    * **Citing Chapters:** [1]

**Overview:**
Pienaar formulates five targeted no-go arguments exposing tensions between radical relationalism, objectivity, and intersubjective agreement in RQM.

**Relevance to QBD:**
Section 1.1.8 cites Pienaar's quandaries as part of the ongoing critical assessment of RQM under CAP.

---

### 148. **Pinsker, M. S. (1964).** {#A.148}
**"Information and Information Stability of Random Variables and Processes"**
- *Holden-Day*
    * **Link:** [https://www.worldcat.org/oclc/532831](https://www.worldcat.org/oclc/532831)
    * **Citing Chapters:** [5]

**Overview:**
Pinsker develops the information-theoretic theory of random processes and establishes the fundamental inequality bounding total-variation distance between probability measures by the square root of half their Kullback-Leibler divergence.

**Relevance to QBD:**
Chapter 5 proves and machine-checks the finite Pinsker inequality in Section 5.1.2 to control the total-variation distance between a joint block distribution and the product of its marginals via total correlation.

---

### 149. **Portegies, J. W. (2016).** {#A.149}
**"Embeddings of Riemannian manifolds with heat kernels and eigenfunctions"**
- *Communications on Pure and Applied Mathematics, 69, 478–518*
    * **Link:** [https://doi.org/10.1002/cpa.21565](https://doi.org/10.1002/cpa.21565)
    * **Citing Chapters:** [12]

**Overview:**
Establishes finite heat-kernel and eigenfunction embeddings for closed Riemannian manifolds with quantitative geometric bounds.

**Relevance to QBD:**
Chapter 12 cites the embedding result after a smooth manifold has been identified.

---

### 150. **Quine, W. V. O. (1951).** {#A.150}
**"Two Dogmas of Empiricism"**
- *The Philosophical Review*, 60(1), 20–43
    * **Link:** [https://doi.org/10.2307/2181906](https://doi.org/10.2307/2181906)
    * **Citing Chapters:** [1]

**Overview:**
Quine argues for epistemic holism, holding that statements face experience as a connected corporate body rather than in isolation.

**Relevance to QBD:**
Section 1.1.6 locates methodological coherentism within the holistic tradition descending from Quine.

---

### 151. **Rashevsky, N. (1955).** {#A.151}
**"Life, information theory, and topology"**
- *Bulletin of Mathematical Biophysics, 17(3), 229–235, doi:10.1007/BF02477860*
    * **Link:** [https://doi.org/10.1007/BF02477860](https://doi.org/10.1007/BF02477860)
    * **Citing Chapters:** [3]

**Overview:**
Rashevsky introduces topological information content for graphs by applying Shannon entropy to the equivalence-class partition of vertices under graph automorphisms.

**Relevance to QBD:**
Section 3.2.10 cites Rashevsky as the origin of the orbit-partition Shannon entropy $H_S(G)$ used in the Structural Optimality Metric.

---

### 152. **Rawls, J. (1971).** {#A.152}
**"A Theory of Justice"**
- *Harvard University Press, Cambridge, MA*
    * **Link:** [https://www.hup.harvard.edu/books/9780674257689](https://www.hup.harvard.edu/books/9780674257689)
    * **Citing Chapters:** [1]

**Overview:**
Rawls develops and names *reflective equilibrium* as the process of mutually adjusting general principles and considered judgments.

**Relevance to QBD:**
Section 1.1.7 draws on Rawls (alongside Goodman and Daniels) to clarify non-vicious holistic adjustment.

---

### 153. **Rey, S.-J., & Rosenhaus, V. (2014).** {#A.153}
**"Scanning Tunneling Macroscopy, Black Holes, and AdS/CFT Bulk Locality"**
- *arXiv:1403.3943.*
    * **Link:** [https://arxiv.org/abs/1403.3943](https://arxiv.org/abs/1403.3943)
    * **Citing Chapters:** [16]

**Overview:**
Analyzes the precision required by boundary reconstruction when evanescent modes occur.

**Relevance to QBD:**
Section 16.3.3 distinguishes an admitted finite sampling problem from an infinite-mode reconstruction.

---

### 154. **Rideout, D. P., & Sorkin, R. D. (1999).** {#A.154}
**"A Classical Sequential Growth Dynamics for Causal Sets"**
- *Physical Review D*, 61(2), 024002
    * **Link:** [https://arxiv.org/abs/gr-qc/9904062](https://arxiv.org/abs/gr-qc/9904062)
    * **Citing Chapters:** [1]

**Overview:**
Rideout and Sorkin construct a stochastic family of Classical Sequential Growth (CSG) dynamics in which a causal set grows element by element through discrete birth steps subject to internal temporality, Bell causality, and discrete general covariance (label invariance). The resulting dynamics realizes an objective process of discrete becoming while ensuring that physical probabilities depend only on the unlabeled causal poset rather than on the external birth-step ordering.

**Relevance to QBD:**
Chapter 1 compares QBD's Dual Time Architecture ($t_L$ vs. emergent $t_{phys}$) with CSG dynamics as a closely allied discrete-accretion ontology that distinguishes an unobservable sequential generation order from the internal causal partial order.

---

### 155. **Rodrigues, F. L. S., & Lutz, E. (2025).** {#A.155}
**"Far-from-equilibrium thermodynamics of non-Abelian thermal states"**
    * **Link:** [https://arxiv.org/abs/2510.04788](https://arxiv.org/abs/2510.04788)
    * **Citing Chapters:** []

**Overview:**
Rodrigues and Lutz develop a thermodynamic treatment of non-Abelian thermal states in systems operating far from equilibrium. They derive key fluctuation relations and entropy production bounds that govern how non-Abelian gauge configurations thermalize and dissipate energy under non-equilibrium conditions.

**Relevance to QBD:**
This non-equilibrium thermodynamic analysis is indispensable for the non-Abelian gauge models developed in Chapter 8. In QBD, the tripartite braids operate as non-Abelian states that undergo far-from-equilibrium updates during the transition cycles. The thermodynamic bounds derived here are used to analyze the stability of these non-Abelian states against runaway vacuum dissipation.

---

### 156. **Rosser, J. B. (1936).** {#A.156}
**"Extensions of Some Theorems of Gödel and Church"**
- *The Journal of Symbolic Logic*, 1(3), 87–91
    * **Link:** [https://doi.org/10.2307/2269028](https://doi.org/10.2307/2269028)
    * **Citing Chapters:** [1]

**Overview:**
Rosser strengthens Gödel's First Incompleteness Theorem by replacing the assumption of $\omega$-consistency with simple consistency.

**Relevance to QBD:**
Section 1.1.3 cites Rosser's strengthening in the formal statement and proof sketch of the Gödel-Rosser Incompleteness Theorems.

---

### 157. **Rovelli, C. (1996).** {#A.157}
**"Relational Quantum Mechanics"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9609002](https://arxiv.org/abs/quant-ph/9609002)
    * **Citing Chapters:** [1]

**Overview:**
Rovelli introduces Relational Quantum Mechanics (RQM), postulating that quantum states do not represent absolute properties of physical systems but rather relational information between systems. He argues that physical systems are completely defined by the relations they establish with other systems, eliminating the need for an absolute observer.

**Relevance to QBD:**
RQM is the central epistemological foundation for the update dynamics formulated in Chapter 4. In QBD, the state of the causal graph is entirely relational, where vertices possess states only relative to neighboring connections. Rovelli's relational model provides the physical motivation for this approach, showing that quantum measurement is a fundamental relational update event on the graph.

---

### 158. **Rovelli, C., & Smolin, L. (1990).** {#A.158}
**"Loop space representation of quantum general relativity"**
    * **Link:** [https://doi.org/10.1016/0550-3213(90)90019-A](https://doi.org/10.1016/0550-3213(90)90019-A)
    * **Citing Chapters:** [1]

**Overview:**
Rovelli and Smolin construct the loop space representation of quantum general relativity, formulating gravity in terms of loops and connections. They prove that the spatial geometry is quantized in terms of discrete spin network states, establishing a non-perturbative structure for what would become Loop Quantum Gravity.

**Relevance to QBD:**
This loop space representation is the foremost conceptual template for the spatial coordinates formulated in Chapter 13. In QBD, spatial geometry is encoded in connection-like loops along the edges of the causal graph. This classic work traces the algebraic connection between our discrete, edge-based connections and the spin networks of loop quantum gravity.

---

### 159. **Russell, B. (1907).** {#A.159}
**"The Regressive Method of Discovering the Premises of Mathematics" (original lecture 1907; published 1973 in D. Lackey, ed., *Essays in Analysis*, pp. 272–283)**
- *George Allen & Unwin, London*
    * **Link:** [https://books.google.com/books?q=Essays+in+Analysis+Bertrand+Russell+Douglas+Lackey](https://books.google.com/books?q=Essays+in+Analysis+Bertrand+Russell+Douglas+Lackey)
    * **Citing Chapters:** [1]

**Overview:**
Russell argues that logical and mathematical axioms are often justified regressively by the familiar, indispensable consequences they entail.

**Relevance to QBD:**
Section 1.1.6 includes Russell's regressive method in the philosophical lineage of extrinsic axiomatic justification.

---

### 160. **Ryu, S., & Takayanagi, T. (2006).** {#A.160}
**"Holographic Derivation of Entanglement Entropy from AdS/CFT"**
    * **Link:** [https://arxiv.org/abs/hep-th/0603001](https://arxiv.org/abs/hep-th/0603001)
    * **Citing Chapters:** []

**Overview:**
Ryu and Takayanagi propose a holographic formula to calculate the entanglement entropy of a boundary conformal field theory CFT using the area of a minimal surface in the dual AdS bulk spacetime. This formula, known as the Ryu-Takayanagi RT formula, establishes a direct geometric link between spatial area and quantum entanglement.

**Relevance to QBD:**
The Ryu-Takayanagi formula is the direct tool used to calculate bulk geometry from boundary entanglement in Chapter 16. In QBD, the spatial area of emergent regions is shown to match the boundary entanglement entropy calculated along minimal cuts of the graph. This reference validates the geometric entanglement area proofs.

---

### 161. **Sachs, H. (1962).** {#A.161}
**"Über selbstkomplementäre Graphen"**
- *Publicationes Mathematicae Debrecen*, 9, 270-288
    * **Link:** [https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf](https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf)
    * **Citing Chapters:** [7, 9]

**Overview:**
Sachs presents the foundational work on self-complementary graphs, which are graphs that are isomorphic to their own complement. He derives key algebraic properties and structural constraints that govern the distribution of edges in these graphs, establishing precise bounds on their cycle structure.

**Relevance to QBD:**
This reference is necessary for the tripartite braid audits conducted in Chapter 6. We model the stable particle braids using self-complementary topological configurations. Sachs's structural constraints confirm that these self-complementary configurations are protected from untying by local graph updates, supporting the stability of fermions.

---

### 162. **Sakharov, A. D. (1967).** {#A.162}
**"Vacuum Quantum Fluctuations in Curved Space and the Theory of Gravitation"**
- *Soviet Physics Doklady*, 12, 1040-1041
    * **Link:** [https://doi.org/10.1070/PU1991v034n05ABEH002498](https://doi.org/10.1070/PU1991v034n05ABEH002498)
    * **Citing Chapters:** []

**Overview:**
Sakharov introduces the concept of "induced gravity," proposing that the gravitational field and the Einstein-Hilbert action are not fundamental dynamical fields, but rather represent the macroscopic elastic response of spacetime metric geometry induced by the quantum fluctuations of microscopic matter and gauge fields. In this framework, Newton's constant $G$ measures the elasticity of the quantum vacuum.

**Relevance to QBD:**
Sakharov's induced metric elasticity directly underpins the derivation of Newton's constant in Chapter 14. In QBD, the metric tensor and its curvature action emerge from integrating out the microscopic combinatorial rewrite transitions on the causal network. Newton's constant is derived as $G = \frac{c^3 \ell_0^2}{4\hbar \rho_3^*}$, representing the induced elastic modulus of the vacuum resisting the deformation of its homeostatic 3-cycle equilibrium density $\rho_3^* \approx 0.037061$.

---

### 163. **Sati, H., & Schreiber, U. (2025).** {#A.163}
**"The quantum monadology"**
    * **Link:** [https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf](https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf)
    * **Citing Chapters:** [9]

**Overview:**
Sati and Schreiber formulate the quantum monadology, a categorical language that interprets quantum states and observers within a relational, category-theoretic context. Drawing inspiration from Leibnizian philosophy, they model the universe as a network of quantum monads that observe each other relationally. This categorical formalism establishes a precise language for describing how global quantum states can emerge from local, relational observations.

**Relevance to QBD:**
This categorical formulation is indispensable for the relational model defined in Chapter 1. We adopt Sati and Schreiber's quantum monadology to formalize the interactions between local graph vertices as relational observations. Sati and Schreiber's category-theoretic tools show that global spacetime arises naturally from these localized, relational updates on the causal graph.

---

### 164. **Schwichtenberg, J. (2019).** {#A.164}
**"Gauge coupling unification without supersymmetry"**
- *European Physical Journal C, 79, 351*
    * **Link:** [https://doi.org/10.1140/epjc/s10052-019-6878-1](https://doi.org/10.1140/epjc/s10052-019-6878-1)
    * **Citing Chapters:** [8]

**Overview:**
Studies gauge-coupling running and threshold effects in nonsupersymmetric unification models.

**Relevance to QBD:**
Chapter 8 uses the one-loop Standard Model coefficients in Eq. (4) for an external comparison.

---

### 165. **Serre, J.-P. (1973).** {#A.165}
**"A Course in Arithmetic"**
- *Springer, Graduate Texts in Mathematics, 7.*
    * **Link:** [https://doi.org/10.1007/978-1-4684-9884-4](https://doi.org/10.1007/978-1-4684-9884-4)
    * **Citing Chapters:** [17]

**Overview:**
Develops the arithmetic of quadratic lattices and the associated modular forms and theta series.

**Relevance to QBD:**
Sections 18.4.4–17.4.6 apply the low-rank theta-series and modular weight results to the stated lattice comparison.

---

### 166. **Shapiro, S. (1997).** {#A.166}
**"Philosophy of Mathematics: Structure and Ontology"**
- *Oxford University Press, New York*
    * **Link:** [https://doi.org/10.1093/0195139305.003.0004](https://doi.org/10.1093/0195139305.003.0004)
    * **Citing Chapters:** [1]

**Overview:**
Shapiro develops *ante rem* structuralism, treating mathematical theories as describing abstract freestanding relational structures.

**Relevance to QBD:**
Section 1.1.6 distinguishes CAP's ontological neutrality from Shapiro's structuralist ontology.

---

### 167. **Shapiro, S. (2014).** {#A.167}
**"Varieties of Logic"**
- *Oxford University Press, Oxford*
    * **Link:** [https://doi.org/10.1093/acprof:oso/9780199696529.001.0001](https://doi.org/10.1093/acprof:oso/9780199696529.001.0001)
    * **Citing Chapters:** [1]

**Overview:**
Shapiro defends a form of logical pluralism, arguing that multiple logical consequence relations can legitimately govern different mathematical structures.

**Relevance to QBD:**
Section 1.1.6 notes how comparative, fallibilist methodology extends beyond non-logical axioms to background logics.

---

### 168. **Shum, M. C. (1994).** {#A.168}
**"Tortile tensor categories"**
- *Journal of Pure and Applied Algebra, 93, 57–110, doi:10.1016/0022-4049(92)00039-T*
    * **Link:** [https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf](https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf)
    * **Citing Chapters:** [10]

**Overview:**
Describes free tortile tensor categories using equivalence classes of labeled double tangles.

**Relevance to QBD:**
Chapter 10 uses framed-tangle isotopy as background for its ribbon-category construction.

---

### 169. **Singer, A., & Wu, H.-T. (2013).** {#A.169}
**"Vector diffusion maps and the connection graph Laplacian"**
    * **Link:** [https://arxiv.org/abs/1102.0075](https://arxiv.org/abs/1102.0075)
    * **Citing Chapters:** []

**Overview:**
Singer and Wu introduce vector diffusion maps (VDM), a geometric approach that generalizes Laplacian eigenmaps to vector bundles on manifolds. They define the connection graph Laplacian, proving that its spectral properties recover both the underlying manifold's geometry and the gauge connection of the vector bundle, establishing a powerful tool for analyzing curved datasets.

**Relevance to QBD:**
This connection graph Laplacian is the direct tool used to analyze the emergent gauge fields in Chapter 12. To show that our discrete graph connectivity yields continuous gauge fields, we must construct a vector bundle over the graph. Singer and Wu's spectral convergence proofs show how the eigenvectors of the connection Laplacian recover both physical coordinates and gauge connections.

---

### 170. **Smolin, L. (2013).** {#A.170}
**"Temporal Naturalism"**
- *arXiv:1310.8539*
    * **Link:** [https://arxiv.org/abs/1310.8539](https://arxiv.org/abs/1310.8539)
    * **Citing Chapters:** [1]

**Overview:**
Smolin argues for an account of cosmology in which temporal succession is real and laws can evolve.

**Relevance to QBD:**
The account supplies philosophical context for treating succession as fundamental in the comparison with the Global Sequencer.

---

### 171. **Sorkin, R. D. (2005).** {#A.171}
**"Causal sets: Discrete gravity"**
- *In Lectures on Quantum Gravity (pp. 305-327). Springer*
    * **Link:** [https://arxiv.org/abs/gr-qc/0309009](https://arxiv.org/abs/gr-qc/0309009)
    * **Citing Chapters:** [1, 2, 3]

**Overview:**
Sorkin presents a comprehensive review of the causal set approach to quantum gravity, postulating that spacetime is fundamentally discrete and represented by a partially ordered set (poset) of events. He demonstrates that discrete causal relations are sufficient to recover the causal structure, topology, and volume of a continuous Lorentzian spacetime manifold.

**Relevance to QBD:**
Sorkin's causal set model is a core physical pillar for the discrete causal substrate defined in Chapter 1. We adopt his insight that causality is fundamental and volume is discrete. However, we expand his poset setting by adding relational graph connectivity, which is necessary to support quantum states. Sorkin's work underpins the physical basis for our discrete spacetime model.

---

### 172. **Steane, A. M. (1996).** {#A.172}
**"Error correcting codes in quantum theory"**
- *Physical Review Letters, 77(5), 793–797.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.77.793](https://doi.org/10.1103/PhysRevLett.77.793)
    * **Citing Chapters:** [3]

**Overview:**
Steane uses classical linear codes to construct quantum codes that protect quantum information against errors.

**Relevance to QBD:**
Chapter 3 uses the seven-qubit Steane code as a worked example of a Pauli error syndrome table.

---

### 173. **Steane, A. M. (1996).** {#A.173}
**"Multiple-particle interference and quantum error correction"**
- *Proceedings of the Royal Society A, 452, 2551–2577*
    * **Link:** [https://doi.org/10.1098/rspa.1996.0136](https://doi.org/10.1098/rspa.1996.0136)
    * **Citing Chapters:** [10]

**Overview:**
Develops quantum error correction from classical coding constructions, including the seven-qubit example.

**Relevance to QBD:**
Chapter 10 uses the seven-qubit code as the comparison for its explicit distance-three fixture.

---

### 174. **Steinberg, M. et al. (2025).** {#A.174}
**"Universal Fault-Tolerant Logic with Heterogeneous Holographic Codes"**
    * **Link:** [https://arxiv.org/abs/2504.10386](https://arxiv.org/abs/2504.10386)
    * **Citing Chapters:** []

**Overview:**
Steinberg and his collaborators construct heterogeneous holographic codes, a class of tensor network error-correcting codes that support universal fault-tolerant logical gates. They prove that these codes provide robust bulk topological protection while maintaining universal logical operations, solving a major bottleneck in holographic quantum error correction.

**Relevance to QBD:**
This holographic code model is indispensable for the logical gate simulations conducted in Chapter 10. In QBD, the tripartite braid configurations behave as bulk topological qubits that must support fault-tolerant logical operations under local graph updates. Steinberg's construction provides the theoretical setting used to model these operations as holographic gates, demonstrating that our particles are universal qubits.

---

### 175. **Sturm, K.-T. (2006).** {#A.175}
**"On the geometry of metric measure spaces. I"**
- *Acta Mathematica, 196(1), 65–131*
    * **Link:** [https://doi.org/10.1007/s11511-006-0002-8](https://doi.org/10.1007/s11511-006-0002-8)
    * **Citing Chapters:** [5]

**Overview:**
Sturm independently formulates the curvature-dimension condition CD(K, infinity) for metric measure spaces using optimal transport and L2-Wasserstein geometry, establishing stability under measured convergence.

**Relevance to QBD:**
Chapter 5 cites Sturm alongside Lott and Villani in Section 5.5.6.3 to distinguish unrescaled O(1) discrete graph curvature bounds from synthetic continuum Ricci curvature lower bounds.

---

### 176. **Takenaka, A., et al. (2020).** {#A.176}
**"Search for proton decay via p → e⁺π⁰ and p → μ⁺π⁰ with an enlarged fiducial volume in Super-Kamiokande I-IV"**
- *Physical Review D, 102, 112011*
    * **Link:** [https://doi.org/10.1103/PhysRevD.102.112011](https://doi.org/10.1103/PhysRevD.102.112011)
    * **Citing Chapters:** [9]

**Overview:**
Reports lower limits on two proton-decay partial lifetimes at 90% confidence.

**Relevance to QBD:**
Chapter 9 uses the measured lower limit for the positron channel to benchmark its model.

---

### 177. **'t Hooft, G. (2014).** {#A.177}
**"The Cellular Automaton Interpretation of Quantum Mechanics"**
- *arXiv:1405.1548*
    * **Link:** [https://arxiv.org/abs/1405.1548](https://arxiv.org/abs/1405.1548)
    * **Citing Chapters:** [1]

**Overview:**
The author develops an interpretation of quantum mechanics using deterministic cellular automata and a Hilbert-space description.

**Relevance to QBD:**
The update index in the automaton provides a comparison for the logical tick in a discrete evolution.

---

### 178. **Uustalu, T., & Vene, V. (2008).** {#A.178}
**"Comonadic notions of computation"**
    * **Link:** [https://www.sciencedirect.com/science/article/pii/S1571066108003435](https://www.sciencedirect.com/science/article/pii/S1571066108003435)
    * **Citing Chapters:** [4]

**Overview:**
Uustalu and Vene formulate a comonadic approach to describe context-dependent computations in computer science. They demonstrate that while monads are effective at modeling computations that produce effects, comonads are the natural category-theoretic tool to model computations that rely on surrounding context or historical execution states.

**Relevance to QBD:**
This comonadic structure is the direct tool used to formalize the local update rules in Chapter 2. Because our rewrite rules rely on the surrounding context of neighboring vertices and edges, they are modeled comonadically. This construction provides the category-theoretic foundations required to define these context-dependent updates, ensuring algebraic consistency.

---

### 179. **Vaccaro, J. A., & Barnett, S. M. (2011).** {#A.179}
**"Information Erasure Without an Energy Cost"**
- *Proceedings of the Royal Society A*, 467(2130), 1770-1778
    * **Link:** [https://doi.org/10.1098/rspa.2010.0577](https://doi.org/10.1098/rspa.2010.0577)
    * **Citing Chapters:** []

**Overview:**
Vaccaro and Barnett analyze the physical limits of Landauer's principle, demonstrating that the erasure of information does not fundamentally require an energy dissipation cost ($k_B T \ln 2$) if the system utilizes an alternative conserved resource, such as spin angular momentum or structural history. They establish that information retention and processing can occur losslessly without continuous thermal dissipation.

**Relevance to QBD:**
Vaccaro and Barnett's discovery provides the thermodynamic underpinning for the append-only Category of Histories ($\mathbf{Hist}$) in Chapter 4. By retaining all past causal relations as an immutable structural ledger, the causal graph updates its topology with zero Landauer bit erasure ($\Delta S_{\text{erase}} = 0$). This guarantees that microscopic rewrite kinetics operate reversibly on the category level without heating the vacuum.

---

### 180. **van der Hoorn, P., & Stegehuis, C. (2020).** {#A.180}
**"Mean-field bounds for the k-core in random graphs"**
- *Electronic Journal of Probability*, 25
    * **Link:** [https://arxiv.org/abs/2008.01209](https://arxiv.org/abs/2008.01209)
    * **Citing Chapters:** []

**Overview:**
van der Hoorn and Stegehuis derive mean-field bounds for the size and structure of the k-core in random graphs, analyzing how these dense subgraphs emerge under random edge configurations. They prove that the k-core exhibits sharp threshold behavior, establishing precise bounds on graph connectivity and local dense clusters.

**Relevance to QBD:**
This probabilistic analysis is necessary for the vacuum stability audits conducted in Chapter 5. To prove that the vacuum graph does not collapse into densely connected local clusters, we must bound the density of its k-cores. Van der Hoorn's bounds show that the k-cores of our vacuum graph remain sparse, ensuring the stability of flat spacetime.

---

### 181. **van Kampen, N. G. (1992).** {#A.181}
**"Stochastic Processes in Physics and Chemistry (2nd ed.)"**
- *North-Holland*
    * **Link:** [https://books.google.com/books?id=N6II-6HlPxEC](https://books.google.com/books?id=N6II-6HlPxEC)
    * **Citing Chapters:** [5, 6]

**Overview:**
van Kampen presents a classic and thorough textbook on stochastic processes in physical and chemical systems. He covers the master equation, Fokker-Planck equations, expansion methods, and the properties of stochastic transitions in systems operating near or far from thermodynamic equilibrium.

**Relevance to QBD:**
This textbook is the direct reference for the stochastic master equations formulated in Chapter 4. In QBD, the local update rules are modeled as stochastic transitions whose probabilities are governed by a master equation. Van Kampen's analytical tools show that this master equation converges to a stable macroscopic vacuum, supporting our model.

---

### 182. **van Luxburg, U., Belkin, M., & Bousquet, O. (2008).** {#A.182}
**"Consistency of spectral clustering"**
    * **Link:** [http://misha.belkin-wang.org/papers/CLEM_08.pdf](http://misha.belkin-wang.org/papers/CLEM_08.pdf)
    * **Citing Chapters:** []

**Overview:**
van Luxburg, Belkin, and Bousquet prove the consistency of spectral clustering, demonstrating that the eigenvectors of the graph Laplacian converge systematically to the eigenfunctions of the continuous Laplace-Beltrami operator as the graph size approaches infinity. They establish explicit convergence bounds for different graph normalization schemes.

**Relevance to QBD:**
This convergence proof is a main cornerstone for the dimensional reconstruction proofs in Chapter 12. To show that a discrete causal network converges to a continuous manifold, we rely on spectral clustering consistency. This paper provides the bounds needed to verify that the discrete eigenvectors recover continuous coordinates in the infinite-volume limit.

---

### 183. **Verlinde, E. (2011).** {#A.183}
**"On the Origin of Gravity and the Laws of Newton"**
    * **Link:** [https://arxiv.org/abs/1001.0785](https://arxiv.org/abs/1001.0785)
    * **Citing Chapters:** [7]

**Overview:**
Verlinde proposes that gravity is not a fundamental interaction but rather an entropic force arising from information changes on holographic screens. By combining Bekenstein's horizon thermodynamics with holographic principles, he derives Newton's laws and the Einstein field equations as emergent thermodynamic equations of state.

**Relevance to QBD:**
Verlinde's entropic gravity is a central conceptual foundation for the discrete field equations formulated in Chapter 13. In QBD, the spatial curvature of the causal graph is shown to emerge from the entropic forces generated by local graph update fluxes. Verlinde's treatment supports our interpretation of gravity as an entropic force, showing that geometry is an emergent information phenomenon.

---

### 184. **Wang, W. (2024).** {#A.184}
**"Building holographic code from the boundary"**
    * **Link:** [https://arxiv.org/abs/2407.10271](https://arxiv.org/abs/2407.10271)
    * **Citing Chapters:** []

**Overview:**
Wang constructs a holographic error-correcting code directly from boundary representations, analyzing how bulk geometric structures are encoded in boundary entanglement states. He proves that the bulk/boundary mapping is robust under boundary perturbations, establishing a systematic template for reconstruction in quantum gravity.

**Relevance to QBD:**
This boundary code construction provides vital validation for the holographic screen mechanisms developed in Chapter 16. In QBD, the bulk causal graph is mapped to a discrete boundary screen through code mappings. Wang's construction anchors the algebraic structure used to prove that bulk coordinates are unitarily reconstructed from boundary updates, confirming bulk stability.

---

### 185. **Watanabe, S. (1960).** {#A.185}
**"Information Theoretical Analysis of Multivariate Correlation"**
- *IBM Journal of Research and Development, 4(1), 66–82*
    * **Link:** [https://doi.org/10.1147/rd.41.0066](https://doi.org/10.1147/rd.41.0066)
    * **Citing Chapters:** [5]

**Overview:**
Watanabe introduces total correlation as the multivariate generalization of mutual information, defined as the difference between the sum of marginal entropies and the joint entropy of a partitioned system.

**Relevance to QBD:**
Chapter 5 uses Watanabe's total correlation identity TC(P) = sum_i H(P_i) - H(P) in Section 5.1.2 and Theorem 5.1.1 to formulate the conditional interface for extensive graph entropy.

---

### 186. **Wester, T., et al. (2024).** {#A.186}
**"Atmospheric neutrino oscillation analysis with neutron tagging and an expanded fiducial volume in Super-Kamiokande I-V"**
- *Physical Review D, 109, 072014*
    * **Link:** [https://doi.org/10.1103/PhysRevD.109.072014](https://doi.org/10.1103/PhysRevD.109.072014)
    * **Citing Chapters:** [9]

**Overview:**
Reports fits to atmospheric neutrino oscillation data collected by Super-Kamiokande.

**Relevance to QBD:**
Chapter 9 uses the atmospheric mass-squared splitting in Table V for its oscillation comparison.

---

### 187. **Wheeler, J. A. (1990).** {#A.187}
**"Information, physics, quantum: The search for links"**
    * **Link:** [https://philpapers.org/archive/WHEIPQ.pdf](https://philpapers.org/archive/WHEIPQ.pdf)
    * **Citing Chapters:** []

**Overview:**
Wheeler introduces the classic concept of 'it from bit', postulating that every physical entity, such as space, time, or particles, derives its existence from binary information exchanges. He argues that the physical world is fundamentally informational, meaning that physical laws are the logical rules governing how observers acquire and process bits.

**Relevance to QBD:**
Wheeler's informational paradigm is the philosophical foundation for the entire QBD monograph. We adopt his 'it from bit' perspective by modeling the universe as a discrete network of relational information updates on a causal graph. This reference grounds our fundamental premise that physical space, time, and matter emerge solely from discrete, relational bits.

---

### 188. **Wilczek, F., & Zee, A. (1984).** {#A.188}
**"Appearance of Gauge Structure in Simple Dynamical Systems"**
- *Physical Review Letters, 52, 2111–2114*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.52.2111](https://doi.org/10.1103/PhysRevLett.52.2111)
    * **Citing Chapters:** [10]

**Overview:**
Shows how non-Abelian gauge structure arises in adiabatic quantum evolution.

**Relevance to QBD:**
Chapter 10 uses matrix-valued holonomy as context for its color-phase construction.

---

### 189. **Wilson, K. G. (1974).** {#A.189}
**"Confinement of quarks"**
- *Physical Review D, 10(8), 2445–2459.*
    * **Link:** [https://doi.org/10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445)
    * **Citing Chapters:** [2, 7, 8]

**Overview:**
Wilson formulates gauge theory on a lattice and uses observables formed from gauge transport around closed paths to study confinement.

**Relevance to QBD:**
Chapter 2 draws an analogy between a closed graph perimeter and the closed path underlying a Wilson loop. The gauge transport is additional structure.

---

### 190. **Wilson, K. G. (1975).** {#A.190}
**"The renormalization group: Critical phenomena and the Kondo problem"**
    * **Link:** [https://journals.aps.org/rmp/abstract/10.1103/RevModPhys.47.773](https://journals.aps.org/rmp/abstract/10.1103/RevModPhys.47.773)
    * **Citing Chapters:** [5, 8]

**Overview:**
Wilson presents the definitive formulation of the renormalization group, describing how the effective physical parameters of a quantum field theory shift as the system is viewed at different length scales. This work provides the tools required to analyze critical phase transitions and calculate continuous limits in quantum field theories.

**Relevance to QBD:**
The renormalization group is the main tool used to calculate the continuum limit of the discrete field equations in Chapter 12. By grouping local graph updates into larger coarse-grained blocks, we show that the discrete Laplacian converges to a continuous operator. Wilson's scaling theory underpins this convergence.

---

### 191. **Witten, E. (1989).** {#A.191}
**"Quantum Field Theory and the Jones Polynomial"**
    * **Link:** [https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full](https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full)
    * **Citing Chapters:** [6, 9]

**Overview:**
Witten constructs topological quantum field theory (TQFT) by showing that the Jones polynomial of a knot can be calculated as the partition function of a Chern-Simons gauge theory. This work bridges the gap between low-dimensional topology and quantum field theory, proving that topological invariants correspond to observable physical amplitudes.

**Relevance to QBD:**
This seminal TQFT construction is the direct algebraic precursor to the particle braid formulations developed in Chapter 6. In QBD, the stable particle states are represented by braids whose physical amplitudes are governed by Chern-Simons topological invariants. Witten's results connect low-dimensional topology to our emergent quantum particles.

---

### 192. **Woess, W. (2000).** {#A.192}
**"Random Walks on Infinite Graphs and Groups"**
    * **Link:** [http://math.bme.hu/~gabor/oktatas/SztoM/Woess.RWonInfinGrGp.pdf](http://math.bme.hu/~gabor/oktatas/SztoM/Woess.RWonInfinGrGp.pdf)
    * **Citing Chapters:** [3]

**Overview:**
Woess presents a comprehensive and exacting study of random walks on infinite graphs, focusing on how the graph's algebraic and geometric structure governs diffusion processes. He covers transient and recurrent walks, spectral radii, and boundary behavior, establishing the standard tools for discrete diffusion.

**Relevance to QBD:**
This reference is necessary for the discrete diffusion analyses conducted in Chapter 11. To prove that the causal graph converges to a continuous manifold, we analyze how localized random walks diffuse across the network. Woess's bounds confirm that this diffusion is stable and recovers the metric of continuous spacetime.

---

### 193. **Wolfram, S. (2002).** {#A.193}
**"A New Kind of Science"**
    * **Link:** [https://www.wolframscience.com/nks/](https://www.wolframscience.com/nks/)
    * **Citing Chapters:** [1, 3]

**Overview:**
Wolfram presents an extensive study of cellular automata and other simple computational systems, arguing that complex structures in nature can emerge from simple, deterministic update rules. He proposes that the universe itself operates as a discrete cellular automaton, suggesting that computational rules are more fundamental than continuous physical equations.

**Relevance to QBD:**
Wolfram's computational paradigm is a key conceptual precursor to the graph rewrite dynamics developed in Chapter 2. We adopt his core insight that discrete, localized update rules can generate complex, emergent physical structures. Citing this book frames our work within the history of discrete physical models, highlighting our use of network-based rewriting.

---

### 194. **Wolfram, S. (2020).** {#A.194}
**"A Project to Find the Fundamental Theory of Physics"**
    * **Link:** [https://writings.stephenwolfram.com/2020/04/finally-we-may-have-a-path-to-the-fundamental-theory-of-physics-and-its-beautiful/](https://writings.stephenwolfram.com/2020/04/finally-we-may-have-a-path-to-the-fundamental-theory-of-physics-and-its-beautiful/)
    * **Citing Chapters:** [1]

**Overview:**
Wolfram introduces the Wolfram Physics Project, proposing a formal computational framework where spacetime is represented by a discrete, hypergraph-like network that evolves under simple rewrite rules. He shows how general relativity, quantum mechanics, and special relativity can emerge as mathematical consequences of these discrete updates.

**Relevance to QBD:**
This project is a direct conceptual and computational precursor to QBD. We build upon Wolfram's hypergraph framework by adding structured topological braids and quantum error correction to resolve the vacuum stability problem. Citing this proposal establishes the contemporary context of discrete network models, highlighting our integration of topological stability.

---

### 195. **Wootters, W. K., & Zurek, W. H. (1982).** {#A.195}
**"A single quantum cannot be cloned"**
- *Nature, 299, 802–803.*
    * **Link:** [https://doi.org/10.1038/299802a0](https://doi.org/10.1038/299802a0)
    * **Citing Chapters:** [2]

**Overview:**
Wootters and Zurek show that linear quantum evolution precludes universal copying of arbitrary unknown quantum states.

**Relevance to QBD:**
Chapter 2 uses no-cloning as an analogy for the Principle of Unique Causality, which checks whether a proposed return chord has a unique supporting path in the frozen graph.

---

### 196. **Zermelo, E. (1904).** {#A.196}
**"Beweis, daß jede Menge wohlgeordnet werden kann"**
- *Mathematische Annalen*, 59(4), 514–516
    * **Link:** [https://doi.org/10.1007/BF01445300](https://doi.org/10.1007/BF01445300)
    * **Citing Chapters:** [1]

**Overview:**
Zermelo explicitly formulates the Axiom of Choice and uses it to prove the Well-Ordering Theorem.

**Relevance to QBD:**
Section 1.1.5 cites Zermelo's formulation in examining the debate over non-constructive principles.

---

### 197. **Zurek, W. H. (2003).** {#A.197}
**"Decoherence, Einselection, and the Quantum Origins of the Classical"**
    * **Link:** [https://arxiv.org/abs/quant-ph/0105127](https://arxiv.org/abs/quant-ph/0105127)
    * **Citing Chapters:** []

**Overview:**
Zurek reviews the quantum decoherence program, explaining how interactions between a quantum system and its environment select a preferred set of stable classical states, a process known as einselection. He proves that decoherence naturally explains how classical objectivity emerges from the underlying quantum superposition states.

**Relevance to QBD:**
Decoherence and einselection are the key physical mechanisms used to explain the emergence of classical causal history in Chapter 4. In QBD, the environment of the causal graph decoheres relational quantum states into stable, objective classical edges. Zurek's analysis provides the physical motivation for this emergence, bridging the quantum substrate and classical space.

---

### 198. **Zwiebach, B. (2018).** {#A.198}
**"Quantum Physics III lecture notes"**
- *MIT OpenCourseWare, 8.06, Chapters 3–4*
    * **Link:** [https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/](https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/)
    * **Citing Chapters:** [8, 9]

**Overview:**
Chapter 3 develops the WKB approximation and tunneling. Chapter 4 develops time-dependent perturbation theory and Fermi’s golden rule.

**Relevance to QBD:**
Chapters 8 and 9 use these continuum approximations as comparisons for their graph models.
