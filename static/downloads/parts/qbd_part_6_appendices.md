# Part 6: Appendices

### 1. **Abramsky, S., Barbosa, R. S., & Searle, A. (2024).** {#A.1}
**"Combining contextuality and causality: a game semantics approach"**
- *Philosophical Transactions of the Royal Society A*, 382(2268), 20230002
    * **Link:** [https://royalsocietypublishing.org/doi/10.1098/rsta.2023.0002](https://royalsocietypublishing.org/doi/10.1098/rsta.2023.0002)


**Overview:**
Abramsky, Barbosa, and Searle develop a unified structure that combines quantum contextuality and discrete causality using game semantics. They show how these semantic structures capture the non-local correlation limits of quantum systems while preserving the strict causal ordering of events, establishing a precise logic for relativistic quantum networks.

**Relevance to QBD:**
This semantic structure is vital for the causal quantum models formulated in Chapter 14. To show that the non-local correlations of our topological qubits do not violate discrete causality, we analyze them using Abramsky's game semantics. Abramsky's results supply the bounds needed to confirm that QBD is both contextual and causally consistent.

---

### 2. **Acharya, R., et al. (2024).** {#A.2}
**"Bridging classical and quantum: Group-theoretic approach to quantum circuit simulation"**
- *Physical Review Letters*, 132(15), 150602
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.132.150602](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.132.150602)


**Overview:**
Acharya and collaborators develop a unified algebraic formalism that maps quantum circuit states and gates to representation-theoretic structures in finite group theory. By leveraging group-theoretic structures, they show that specific classes of quantum circuits, such as stabilizer circuits and their near-stabilizer extensions, can be mapped onto classical group actions. This work pins down exact boundary conditions for when quantum resources yield computational advantages over classical simulations.

**Relevance to QBD:**
Within Quantum Braid Dynamics, this algebraic mapping is pivotal for formalizing how topological excitations acting as qubits under the stabilizer formalism correspond to discrete representations of the braid group. This reference validates that the discrete stabilizers and gates formed by braid permutations translate directly to classical and quantum group-theoretic actions on the causal graph. Drawing on this result, we can show why the discrete update rule naturally constructs a universal quantum computer without the need for continuous fields.

---

### 3. **Adams, A., DeWolfe, O., & Taylor, W. (2010).** {#A.3}
**"String universality in ten dimensions"**
- *Physical Review Letters, 105, 071601.*
    * **Link:** [https://arxiv.org/abs/1006.1352](https://arxiv.org/abs/1006.1352)


**Overview:**
Gives the ten-dimensional polynomial and analyzes the obstruction in theories with Abelian gauge factors.

**Relevance to QBD:**
Section 18.5.2 uses the paper's trace normalization and restricts the cancellation to the represented semisimple examples.

---

### 4. **Adams, R. A., & Fournier, J. J. (2003).** {#A.4}
**"Sobolev Spaces"**
    * **Link:** [https://www.sciencedirect.com/book/9780120441433/sobolev-spaces](https://www.sciencedirect.com/book/9780120441433/sobolev-spaces)


**Overview:**
Adams and Fournier present a comprehensive and classic monograph on the theory of Sobolev spaces. They cover the fundamental properties of these spaces, including approximation theorems, embedding theorems, and compactness results. Their work supplies the analytical machinery used to analyze partial differential equations on continuous domains.

**Relevance to QBD:**
This reference is indispensable for the continuum limit derivations of QBD. In Chapter 12, the discrete graph Laplacian and its associated energy functionals are proved to converge to continuous differential operators. This convergence requires mapping graph functions to Sobolev spaces. The embedding theorems derived by Adams and Fournier provide the required bounds to ensure that the discrete solutions remain well-behaved as the graph spacing approaches zero.

---

### 5. **Adlam, E., & Rovelli, C. (2023).** {#A.5}
**"Information is Physical: Cross-Perspective Links in Relational Quantum Mechanics"**
- *Philosophy of Physics, 1(1), 4*
    * **Link:** [https://doi.org/10.31389/pop.8](https://doi.org/10.31389/pop.8)


**Overview:**
The authors propose a postulate relating an observer's measurement outcome to what another observer obtains by reading a preserved record of that outcome.

**Relevance to QBD:**
The postulate identifies an additional assumption that matters when applying the relational analogy to agreement between observers.

---

### 6. **Aleksandrowicz, G., et al. (2019).** {#A.6}
**"Qiskit: An Open-source Framework for Quantum Computing"**
    * **Link:** [https://zenodo.org/record/2562111](https://zenodo.org/record/2562111)


**Overview:**
Aleksandrowicz and the Qiskit team describe the architecture and implementation of Qiskit, an open-source software suite designed for writing, compiling, and running quantum circuits. The platform provides the software layers required to translate high-level quantum algorithms into the precise physical controls needed to execute circuits on real quantum hardware or classical simulators.

**Relevance to QBD:**
QBD leverages the stabilizer code model to protect topological graph structures from vacuum noise. In Chapter 10, Qiskit is utilized to simulate and verify the fault-tolerant operations of the tripartite braid qubits. This reference anchors the software standard used to model the stabilizer generators and logical gates, bridging the gap between high-level topological code theory and numerical circuit validation.

---

### 7. **Ambjørn, J., Jurkiewicz, J., & Loll, R. (2005).** {#A.7}
**"Reconstructing the Universe"**
    * **Link:** [https://arxiv.org/abs/hep-th/0505154](https://arxiv.org/abs/hep-th/0505154)


**Overview:**
Ambjorn, Jurkiewicz, and Loll demonstrate that a non-trivial four-dimensional classical spacetime can emerge from a non-perturbative path integral of causal triangulations. This approach, known as Causal Dynamical Triangulations (CDT), shows that imposing a strict distinction between space-like and time-like steps solves the historical problem of spatial collapse and ensures causality in the continuum limit.

**Relevance to QBD:**
This seminal work in discrete quantum gravity provides vital conceptual backing for the geometrogenesis proofs in QBD. In Chapter 11, we leverage Loll's insights to show how discrete causal structures avoid cosmological dimensional collapse. CDT's results set a precedent for how discrete, causally ordered structures can successfully yield continuous, high-dimensional geometries when the continuum limit is taken.

---

### 8. **Anderson, E. (2012).** {#A.8}
**"The Problem of Time in Quantum Gravity"**
    * **Link:** [https://arxiv.org/abs/1009.2157](https://arxiv.org/abs/1009.2157)


**Overview:**
Anderson provides a thorough review of the problem of time in canonical quantum gravity, a conceptual crisis arising because general relativity is a reparametrization-invariant theory with no preferred background clock. He explores various proposed solutions, including relational time, the Page-Wootters mechanism, and semiclassical approximations.

**Relevance to QBD:**
The problem of time is resolved in QBD by the dual-time architecture developed in Chapter 14. By separating logical time, which counts rewrite steps, from emergent physical time, which corresponds to the length of causal paths, we bypass the need for a background clock. Anderson's review situates this resolution within the broader literature and contrasts our discrete causal ordering against the difficulties encountered by continuous canonical formulations.

---

### 9. **Antusch, S., Hinze, K., & Saad, S. (2026).** {#A.9}
**"Updated running quark and lepton parameters at various scales"**
- *Physical Review D, 113, 095011*
    * **Link:** [https://doi.org/10.1103/fdcc-ycph](https://doi.org/10.1103/fdcc-ycph)


**Overview:**
Updates fermion Yukawa couplings and quark mixing parameters across energy scales using low-energy inputs.

**Relevance to QBD:**
Chapter 7 uses the quoted up- and down-quark masses at 2 GeV as external benchmarks.

---

### 10. **Aoun, R., & Sert, Ç. (2021).** {#A.10}
**"Law of large numbers for the spectral radius of random matrix products"**
- *arXiv:1908.07469, version 3.*
    * **Link:** [https://arxiv.org/abs/1908.07469](https://arxiv.org/abs/1908.07469)


**Overview:**
Proves a spectral-radius law of large numbers for products of independent identically distributed matrices with logarithmic moment hypotheses.

**Relevance to QBD:**
The strong law applies to the independent excursions in the reduced-word comparison of Section 15.4.4.

---

### 11. **Artin, E. (1947).** {#A.11}
**"Theory of Braids"**
- *Annals of Mathematics, 48(1), 101–126*
    * **Link:** [https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/artinbraids.pdf)


**Overview:**
Classifies braids using their action on a free group.

**Relevance to QBD:**
Chapter 8 uses classical braid relations as background for its proposed graph representation.

---

### 12. **Ashtekar, A. (1986).** {#A.12}
**"New Variables for Classical and Quantum Gravity"**
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.57.2244](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.57.2244)


**Overview:**
Ashtekar introduces a new set of canonical variables for general relativity, mapping the theory's phase space to that of a Yang-Mills gauge theory. This reformulation simplifies the constraints of classical gravity and lays the foundation for Loop Quantum Gravity by expressing the spatial geometry in terms of loops and connections.

**Relevance to QBD:**
Ashtekar variables provide the direct inspiration for how spatial geometry can be encoded in connection-like loops within a discrete graph. In Chapter 13, the discrete field equations are formulated by defining connection variables along the edges of the causal graph. Ashtekar's treatment of canonical gravity traces the historical and algebraic link between continuous general relativity and our discrete, loop-based gauge formulations.

---

### 13. **Atiyah, M. F., Bott, R., & Shapiro, A. (1964).** {#A.13}
**"Clifford modules"**
- *Topology, 3, Supplement 1, 3–38.*
    * **Link:** [https://doi.org/10.1016/0040-9383(64)90003-5](https://doi.org/10.1016/0040-9383(64)90003-5)


**Overview:**
Classifies real Clifford modules and establishes the periodicity of their types.

**Relevance to QBD:**
Section 18.3.2 uses the algebra types and works out the resulting real module dimensions.

---

### 14. **Awodey, S. (2010).** {#A.14}
**"Category Theory (2nd ed.)"**
    * **Link:** [https://global.oup.com/academic/product/category-theory-9780199237180](https://global.oup.com/academic/product/category-theory-9780199237180)


**Overview:**
Awodey provides a systematic and accessible introduction to category theory, focusing on the structures and relations that unify different branches of mathematics. He covers functors, natural transformations, limits, colimits, and monads, emphasizing the structural perspective over set-theoretic foundations.

**Relevance to QBD:**
Category theory is the formal language used to define the computational syntax of QBD in Chapter 1. By representing the substrate as a category where vertices are objects and edges are morphisms, we formalize the rewrite rules as functors. Awodey's text is the core reference for these category-theoretic structures, ensuring that the algebraic foundations of our model are carefully defined.

---

### 15. **Baader, F., & Nipkow, T. (1998).** {#A.15}
**"Term Rewriting and All That"**
    * **Link:** [http://dx.doi.org/10.1017/CBO9781139172752](http://dx.doi.org/10.1017/CBO9781139172752)


**Overview:**
Baader and Nipkow present a comprehensive guide to the theory of term rewriting systems. They cover abstract reduction systems, confluence, termination, and unification. Their work documents the core logical principles that govern how symbolic expressions can be systematically modified under a set of deterministic rewrite rules.

**Relevance to QBD:**
QBD operates as a discrete dynamical system driven by graph rewriting. In Chapter 2, we prove that the update rule is confluent and terminating within the causal horizon, ensuring that physical history is unique and well-defined. Appealing to Baader and Nipkow supplies the logical tools required for this confluence proof, showing that our local rewrite rules behave as a consistent term rewriting system.

---

### 16. **Barbour, A. D., Holst, L., & Janson, S. (1992).** {#A.16}
**"Poisson Approximation"**
- *Oxford University Press*
    * **Link:** [https://global.oup.com/academic/product/poisson-approximation-9780198522355](https://global.oup.com/academic/product/poisson-approximation-9780198522355)


**Overview:**
Barbour, Holst, and Janson present a detailed study of the Poisson approximation, utilizing Stein's method to derive explicit error bounds for the approximation of independent or weakly dependent random variables. Their work delivers exact tools for analyzing the statistical properties of rare events in complex systems.

**Relevance to QBD:**
In Chapter 5, we analyze the statistical distribution of minimal cycles in the vacuum graph. Because these cycles are rare, their distribution is modeled using the Poisson approximation. The precise error bounds developed by Barbour and his co-authors are used to prove that the vacuum converges to a sparse, stable state, grounding the claim that the background spacetime remains flat and stable.

---

### 17. **Bekenstein, J. D. (1981).** {#A.17}
**"A universal upper bound on the entropy-to-energy ratio for bounded systems"**
    * **Link:** [https://journals.aps.org/prd/abstract/10.1103/PhysRevD.23.287](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.23.287)


**Overview:**
Bekenstein derives the universal upper bound on the entropy-to-energy ratio for any thermodynamic system of localized energy confined within a sphere of effective radius. By analyzing the thermodynamic limits of black hole absorption, this work proves that the information capacity of a physical system is strictly bounded by its spatial boundary and energy content, confirming information as a foundational constraint on relativistic thermodynamics.

**Relevance to QBD:**
The Bekenstein Bound serves as a central physical selection rule in QBD, represented by the Bekenstein Bound Lemma in Chapter 16. It motivates why the vacuum rewrite rule suppresses high-density graph fluctuations that exceed the information density limit through the quadratic deletion flux. The bound is structurally enforced because a region of graph space cannot support more independent cycles than its vertex horizon allows, formalizing the emergence of holographic screen mechanisms.

---

### 18. **Belkin, M., & Niyogi, P. (2003).** {#A.18}
**"Laplacian Eigenmaps for Dimensionality Reduction and Data Representation"**
    * **Link:** [https://www2.imm.dtu.dk/projects/manifold/Papers/Laplacian.pdf](https://www2.imm.dtu.dk/projects/manifold/Papers/Laplacian.pdf)


**Overview:**
Belkin and Niyogi introduce Laplacian Eigenmaps, a geometric toolset that utilizes the Laplace-Beltrami operator to map high-dimensional data points to a low-dimensional manifold while preserving local proximity. They prove that the eigenvectors of the graph Laplacian provide optimal embeddings that preserve the underlying manifold's geometry.

**Relevance to QBD:**
This approach is the foundation for the dimensional reconstruction proofs in Chapter 12. To show that a discrete graph converges to a smooth spacetime manifold, we must construct an embedding. Belkin and Niyogi's work provides the justification for using the graph Laplacian's eigenvectors to recover the metric tensor and coordinate charts, demonstrating that low-dimensional spacetime emerges naturally from discrete networks.

---

### 19. **Benardete, J. A. (1964).** {#A.19}
**"Infinity: An Essay in Metaphysics"**
- *Clarendon Press*
    * **Link:** [https://books.google.com/books/about/Infinity.html?id=wMgtAAAAMAAJ](https://books.google.com/books/about/Infinity.html?id=wMgtAAAAMAAJ)


**Overview:**
Benardete examines actual infinity through thought experiments, including scenarios with actions scheduled at times accumulating toward a limit.

**Relevance to QBD:**
The Grim Reaper example adapts this kind of accumulating-action paradox to distinguish contradiction in a particular schedule and rule from a general ban on infinite histories.

---

### 20. **Bennett, C. H. (1982).** {#A.20}
**"The thermodynamics of computation: a review"**
    * **Link:** [https://link.springer.com/article/10.1007/BF02084158](https://link.springer.com/article/10.1007/BF02084158)


**Overview:**
Bennett reviews the thermodynamics of computation, focusing on the relation between logical reversibility and physical dissipation. He clarifies Landauer's principle, proving that while logical operations themselves do not necessarily require energy dissipation, the erasure of information or the resetting of memory registers is always accompanied by a physical entropy increase.

**Relevance to QBD:**
Bennett's insights are foundational for the dynamical rewrite rules formulated in Chapter 4. The update engine behaves as a computational constructor that deletes and instantiates edges. The physical cost of these updates is governed by Bennett's thermodynamic limits, ensuring that information erasure at the graph level generates localized heat. This couples the computational activity of the universe directly to thermodynamic energy.

---

### 21. **Bernstein, S. N. (1924).** {#A.21}
**"On a modification of Chebyshev's inequality and of the error formula of Laplace"**
- *Annals of the Scientific Research Institute of Mathematics in Kharkov, 1(4), 38–39*
    * **Link:** [https://doi.org/10.1007/978-3-642-20907-9](https://doi.org/10.1007/978-3-642-20907-9)


**Overview:**
Bernstein establishes exponential tail concentration inequalities for sums of independent bounded random variables that interpolate between Gaussian variance control and Poisson linear-tail scaling.

**Relevance to QBD:**
Chapter 5 derives and applies the two-sided binomial Bernstein bound to control relative volume estimation errors in fixed and endpoint-conditioned iid causal diamonds.

---

### 22. **Bollobás, B. (2001).** {#A.22}
**"Random Graphs (2nd ed.)"**
    * **Link:** [https://doi.org/10.1017/CBO9780511814068](https://doi.org/10.1017/CBO9780511814068)


**Overview:**
Bollobas presents a classic and detailed monograph on the theory of random graphs, focusing on the probabilistic methods used to study the properties of graphs generated by random processes. He covers connectivity, path lengths, chromatic numbers, and the threshold functions that govern the appearance of specific subgraphs.

**Relevance to QBD:**
This reference is integral to the random graph audits conducted in Chapter 5. To prove that the vacuum graph remains sparse and does not undergo runaway densification, we must analyze the threshold behavior of its local connections. Bollobas's probabilistic bounds provide the disciplined apparatus required to analyze the stability of the vacuum against runaway graph growth.

---

### 23. **Bombelli, L., Lee, J., Meyer, D., & Sorkin, R. D. (1987).** {#A.23}
**"Space-time as a causal set"**
    * **Link:** [https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521](https://journals.aps.org/prl/abstract/10.1103/PhysRevLett.59.521)


**Overview:**
Bombelli and his collaborators introduce the causal set approach to quantum gravity, postulating that spacetime is a discrete partially ordered set (poset) where the partial order represents causal relations. They show that discrete causal structure is sufficient to recover both the causal structure and the local volume of a smooth spacetime manifold.

**Relevance to QBD:**
This classic paper is the conceptual precursor to the Causal Graph substrate defined in Chapter 1. We adopt Sorkin's insight that causality is fundamental and volume is discrete. However, we expand this setting by adding relational graph connectivity, which allows the modeling of quantum state vector updates. This citation places QBD within the historical and physical lineage of discrete causality as the chief organizer of spacetime.

---

### 24. **Bondy, J. A., & Murty, U. S. R. (2008).** {#A.24}
**"Graph Theory"**
    * **Link:** [https://link.springer.com/book/9781846289699](https://link.springer.com/book/9781846289699)


**Overview:**
Bondy and Murty present a modern, graduate-level textbook on graph theory. They cover connectivity, matchings, independent sets, graph colorings, and topological graph theory. Their work provides a thorough and comprehensive collection of tools used to analyze discrete relational networks.

**Relevance to QBD:**
This textbook serves as the standard reference for all graph-theoretic operations conducted across the monograph. Whether analyzing the path length between vertices in Chapter 11 or evaluating the cycle structure of braids in Chapter 6, the theorems and notations of Bondy and Murty ensure that our discrete derivations are mathematically sound.

---

### 25. **Boykin, P. O., Mor, T., Pulver, M., Roychowdhury, V., & Vatan, F. (1999).** {#A.25}
**"On Universal and Fault-Tolerant Quantum Computing"**
- *FOCS 1999, 486–494*
    * **Link:** [https://arxiv.org/abs/quant-ph/9906054](https://arxiv.org/abs/quant-ph/9906054)


**Overview:**
Proves universality for Hadamard, the π/8 gate, and controlled-NOT.

**Relevance to QBD:**
Chapter 10 invokes this gate-set result once the corresponding actions are established on the encoded register.

---

### 26. **Brent, R. P. (1974).** {#A.26}
**"The parallel evaluation of general arithmetic expressions"**
- *Journal of the ACM, 21(2), 201–206.*
    * **Link:** [https://maths-people.anu.edu.au/~brent/pub/pub022.html](https://maths-people.anu.edu.au/~brent/pub/pub022.html)


**Overview:**
Brent derives a processor-limited time bound from the total work and the running time with unlimited processors.

**Relevance to QBD:**
Chapter 3 bounds greedy execution time for a dependency DAG in terms of work and span.

---

### 27. **Burton, B. A., Chang, H.-C., Löffler, M., Maria, C., de Mesmay, A., Schleimer, S., Sedgwick, E., & Spreer, J. (2024).** {#A.27}
**"Hard diagrams of the unknot"**
- *Experimental Mathematics, 33(3), 482–500*
    * **Link:** [https://wrap.warwick.ac.uk/id/eprint/173632/](https://wrap.warwick.ac.uk/id/eprint/173632/)


**Overview:**
Exhibits unknot diagrams whose simplification by Reidemeister moves requires additional crossings.

**Relevance to QBD:**
Chapter 6 uses these examples to distinguish isotopy from the cost of a given realization.

---

### 28. **Calder, J., & García Trillos, N. (2022).** {#A.28}
**"Improved spectral convergence rates for graph Laplacians on ε-graphs and k-NN graphs"**
    * **Link:** [https://arxiv.org/abs/1910.13476](https://arxiv.org/abs/1910.13476)


**Overview:**
Calder and Garcia Trillos derive improved spectral convergence rates for graph Laplacians converging to continuous Laplace-Beltrami operators on data-generated manifolds. They utilize optimal transport theory and variational analysis to prove that the eigenvectors and eigenvalues of the discrete graph match their continuous counterparts with sharp convergence bounds.

**Relevance to QBD:**
This variational analysis is decisive for the continuum limit of the discrete field equations in Chapter 12. To show that the discrete Einstein-Hilbert action on our graph converges to the continuous action, we must bound the error of the graph Laplacian. Calder's convergence bounds are used to confirm that the discrete curvature converges systematically to the continuous Ricci scalar, establishing a bridge to classical general relativity.

---

### 29. **Candelas, P., Horowitz, G. T., Strominger, A., & Witten, E. (1985).** {#A.29}
**"Vacuum configurations for superstrings"**
- *Nuclear Physics B, 258, 46–74.*
    * **Link:** [https://doi.org/10.1016/0550-3213(85)90602-9](https://doi.org/10.1016/0550-3213(85)90602-9)


**Overview:**
Relates compactification geometry and gauge data to the chiral four-dimensional spectrum.

**Relevance to QBD:**
Section 18.5.3 distinguishes decomposing the ten-dimensional adjoint from evaluating the chiral index of a compactification.

---

### 30. **Carlip, S. (2009).** {#A.30}
**"Spontaneous dimensional reduction in short-distance quantum gravity?"**
- *AIP Conference Proceedings*, 1196(1), 72–78.
    * **Link:** [https://doi.org/10.1063/1.3284402](https://doi.org/10.1063/1.3284402)


**Overview:**
Carlip reviews evidence across diverse quantum gravity approaches (causal dynamical triangulations, loop quantum gravity, asymptotically safe gravity, and Hořava-Lifshitz gravity) indicating that spacetime dimension spontaneously reduces to $d \approx 2$ near the Planck scale.

**Relevance to QBD:**
Carlip's phenomenological synthesis provides key context for the spectral dimension flow observed in Chapter 5, confirming that the short-scale reduction to tree-like ($d \sim 2$) pre-geometry before infrared dimensional expansion is a generic, physically expected feature of discrete quantum gravity models.

---

### 31. **Cheeger, J., Colding, T. H., & Tian, G. (1997).** {#A.31}
**"On the singularities of spaces with bounded Ricci curvature"**
    * **Link:** [https://www.semanticscholar.org/paper/On-the-singularities-of-spaces-with-bounded-Ricci-Cheeger-Colding/9b384c019d715a63e6a34b2296412c3e4c4ded84](https://www.semanticscholar.org/paper/On-the-singularities-of-spaces-with-bounded-Ricci-Cheeger-Colding/9b384c019d715a63e6a34b2296412c3e4c4ded84)


**Overview:**
Cheeger, Colding, and Tian analyze the structure of singularities in limit spaces of Riemannian manifolds with bounded Ricci curvature. They prove that these limit spaces, though singular, possess tightly constrained geometric properties, specifically regarding their tangent cones and the Hausdorff dimension of their singular sets.

**Relevance to QBD:**
In Chapter 13, we must analyze the singular behavior of the discrete geometry when local graph densities fluctuate. Cheeger's analysis of singular limit spaces is used to prove that the emergent discrete spacetime remains stable and does not develop uncontrollable geometric singularities, ensuring that physical observables remain finite and well-defined even at the smallest scales.

---

### 32. **Coleman, S. (1977).** {#A.32}
**"The Uses of Instantons"**
    * **Link:** [http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf](http://www.physics.mcgill.ca/~jcline/742/Coleman-Instantons.pdf)


**Overview:**
Coleman presents a set of lectures on the role of instantons, which are classical solutions to the equations of motion in Euclidean spacetime. He explains how these non-perturbative configurations correspond to quantum tunneling events between different vacuum states, documenting the physical basis for non-abelian gauge vacuum structure.

**Relevance to QBD:**
Instantons are the continuous analogs of the non-perturbative transition operations that drive gauge dynamics in Chapter 8. In QBD, the tunneling of a tripartite braid between different topological phases corresponds to a discrete instanton-like event in the causal history. Coleman's lectures are cited to draw this physical analogy, grounding why non-abelian gauge structures emerge from topological updates.

---

### 33. **Cover, T. M., & Thomas, J. A. (2006).** {#A.33}
**"Elements of Information Theory (2nd ed.)"**
- *Wiley-Interscience*
    * **Link:** [https://doi.org/10.1002/047174882X](https://doi.org/10.1002/047174882X)


**Overview:**
Cover and Thomas present the standard graduate treatise on classical information theory, covering Shannon entropy, chain rules, the log-sum inequality, Kullback-Leibler divergence, and data-processing inequalities for Markov chains.

**Relevance to QBD:**
Chapter 4 uses the Shannon entropy chain rule, the finite log-sum inequality, and Kullback-Leibler data-processing contraction under a common Markov kernel to establish information-theoretic irreversibility of full graph trajectories.

---

### 34. **Darroch, J. N., & Seneta, E. (1965).** {#A.34}
**"On quasi-stationary distributions in absorbing discrete-time finite Markov chains"**
- *Journal of Applied Probability, 2(1), 88–100*
    * **Link:** [https://doi.org/10.2307/3211876](https://doi.org/10.2307/3211876)


**Overview:**
Darroch and Seneta establish the Perron-Frobenius theory of quasi-stationary distributions for finite-state discrete-time Markov chains with absorption, characterizing the unique quasi-stationary law as the normalized left Perron eigenvector of the killed substochastic matrix and proving geometric survival and conditioned convergence.

**Relevance to QBD:**
Chapter 4 formulates its finite-kernel quasi-stationarity theorems directly in this Perron-Frobenius framework, proving uniqueness of the conditioned invariant law, exact geometric exit lifetimes, and exponential conditioned convergence for primitive killed matrices.

---

### 35. **Dauphinais, G., Kribs, D. W., & Vasmer, M. (2024).** {#A.35}
**"Stabilizer Formalism for Operator Algebra Quantum Error Correction"**
    * **Link:** [https://quantum-journal.org/papers/q-2024-02-21-1261/pdf](https://quantum-journal.org/papers/q-2024-02-21-1261/pdf)


**Overview:**
Dauphinais, Kribs, and Vasmer generalize the stabilizer formalism from finite-dimensional quantum systems to infinite-dimensional operator algebras. They develop a careful algebraic treatment that permits stabilizer codes to be defined on operator algebras, proving that the standard error correction conditions are preserved under this algebraic generalization.

**Relevance to QBD:**
This algebraic apparatus is indispensable for formalizing topological protection in QBD. In Chapter 10, the tripartite braid quantum states are shown to reside within a stable, topologically protected codespace. This work provides the backing required to define stabilizer operators on the infinite-dimensional algebra of our emergent graph, ensuring that the quantum information remains protected from local graph perturbations.

---

### 36. **Dawson, C. M., & Nielsen, M. A. (2006).** {#A.36}
**"The Solovay-Kitaev algorithm"**
- *Quantum Information and Computation, 6(1), 81–95*
    * **Link:** [https://doi.org/10.26421/QIC6.1-6](https://doi.org/10.26421/QIC6.1-6)


**Overview:**
Derives the recursive gate compilation algorithm and its polylogarithmic sequence-length bound.

**Relevance to QBD:**
Chapter 10 uses the balanced-commutator refinement for its admitted logical gates at fixed register size.

---

### 37. **de Haro, S., Skenderis, K., & Solodukhin, S. N. (2001).** {#A.37}
**"Holographic Reconstruction of Spacetime and Renormalization in the AdS/CFT Correspondence"**
- *Communications in Mathematical Physics, 217, 595–622.*
    * **Link:** [https://arxiv.org/abs/hep-th/0002230](https://arxiv.org/abs/hep-th/0002230)


**Overview:**
Derives the local asymptotic subtractions and renormalized boundary stress tensor in asymptotically AdS gravity.

**Relevance to QBD:**
Sections 16.5.3 and 16.5.4 use the Einstein asymptotic prescription and identify the finite stress variation at a fixed flat source.

---

### 38. **Deutsch, D., & Marletto, C. (2015).** {#A.38}
**"Constructor Theory of Information"**
- *Proceedings of the Royal Society A, 471, 20140540*
    * **Link:** [https://arxiv.org/abs/1405.5563](https://arxiv.org/abs/1405.5563)


**Overview:**
The authors formulate information in terms of possible and impossible transformations of physical systems.

**Relevance to QBD:**
The distinction motivates the separation between the elemental task space and the dynamical selection of its edits.

---

### 39. **Diestel, R. (2017).** {#A.39}
**"Graph Theory (5th ed.)"**
- *Springer*
    * **Link:** [https://diestel-graph-theory.com/](https://diestel-graph-theory.com/)


**Overview:**
Diestel presents a detailed and standard textbook on graph theory. The author covers infinite graphs, graph limits, topological aspects of graphs, and the structural properties that emerge in large-scale networks. The book serves as the leading reference for advanced graph-theoretic structures.

**Relevance to QBD:**
This textbook is the foundation for the graph-theoretic proofs across the monograph. In Chapter 11, we utilize Diestel's theorems on infinite graphs to formulate the infinite-volume limit of our causal network. The connection to these results confirms that the discrete graph structures remain mathematically consistent and well-defined even when the number of vertices approaches infinity, paving the way for the continuous spacetime manifold.

---

### 40. **Dowker, F. (2005).** {#A.40}
**"Causal sets and the deep structure of spacetime"**
    * **Link:** [https://arxiv.org/abs/gr-qc/0508109](https://arxiv.org/abs/gr-qc/0508109)


**Overview:**
Dowker provides a conceptual and physical overview of the causal set approach to quantum gravity. She argues that spacetime is fundamentally discrete and that the continuum is merely an approximation. The author demonstrates that discrete causal sets successfully preserve Lorentz invariance, solving a major historical challenge faced by discrete models.

**Relevance to QBD:**
Dowker's work is a key conceptual pillar for the discrete causal substrate defined in Chapter 1. We adopt her insight that discrete causal ordering is sufficient to construct macroscopic geometry. In Chapter 14, we prove that QBD preserves Lorentz covariance in the continuum limit, invoking Dowker to show why our discrete causal steps naturally satisfy relativistic constraints.

---

### 41. **Ehrig, H., Ehrig, K., Prange, U., & Taentzer, G. (2006).** {#A.41}
**"Fundamentals of Algebraic Graph Transformation"**
- *Monographs in Theoretical Computer Science. An EATCS Series, Springer*
    * **Link:** [https://doi.org/10.1007/3-540-31188-2](https://doi.org/10.1007/3-540-31188-2)


**Overview:**
Ehrig et al. formulate the foundational theory of algebraic graph transformation using category theory (adhesive and quasi-adhesive categories, double-pushout approach). They prove critical pair confluence and local Church-Rosser theorems for graph rewriting systems.

**Relevance to QBD:**
The double-pushout framework and graph confluence theorems are used in Chapter 2 to establish the confluence, causality, and causal consistency of local rewrite rules operating on the relational substrate.

---

### 42. **Eilenberg, S., & Mac Lane, S. (1945).** {#A.42}
**"General theory of natural equivalences"**
- *Transactions of the American Mathematical Society, 58(2), 231–294*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1945-0013131-6](https://doi.org/10.1090/S0002-9947-1945-0013131-6)


**Overview:**
Eilenberg and Mac Lane introduce the foundational axioms of categories, functors, and natural transformations, formalizing structural preservation and naturality across mathematical constructions.

**Relevance to QBD:**
Chapter 4 verifies the Eilenberg-Mac Lane category axioms for the internal causal path category and the cumulative historical inclusion category, and checks functoriality and naturality for the awareness comonad.

---

### 43. **Enderton, H. B. (2001).** {#A.43}
**"A Mathematical Introduction to Logic (2nd ed.)"**
    * **Link:** [https://www.sciencedirect.com/book/9780122384523/a-mathematical-introduction-to-logic](https://www.sciencedirect.com/book/9780122384523/a-mathematical-introduction-to-logic)


**Overview:**
Enderton presents a classic and systematic introduction to mathematical logic. The author covers propositional logic, first-order logic, truth, definability, undecidability, and model theory. The book supplies the essential logical tools used to analyze formal deductive systems.

**Relevance to QBD:**
This logic reference is necessary for the epistemological foundations laid in Chapter 1. To support our coherentist approach to the selection of axioms, we must analyze the limits of deductive systems. Enderton's formal logic tools are required to demonstrate the inherent unprovability of axiomatic bases, establishing a sound logical starting point for our physical model.

---

### 44. **Erdős, P., & Rényi, A. (1960).** {#A.44}
**"On the evolution of random graphs"**
    * **Link:** [https://users.renyi.hu/~p_erdos/1960-10.pdf](https://users.renyi.hu/~p_erdos/1960-10.pdf)


**Overview:**
Erdos and Renyi present the foundational paper on the evolution of random graphs, introducing the classical probabilistic model where edges are added stochastically. They prove the existence of sharp phase transitions, specifically the sudden appearance of a unique giant component as the average vertex degree exceeds one.

**Relevance to QBD:**
This seminal work is the foundation for the geometrogenesis proofs in Chapter 11. We model the emergence of physical space as a phase transition in a random causal network. Erdos and Renyi's results supply the basis for this phase transition, showing that the vacuum graph stochastically transitions from a disjointed state to a unified, highly connected spacetime manifold.

---

### 45. **Etingof, P. (2024).** {#A.45}
**"Maximal Root, Exponents, Coxeter Numbers, Dual Representations"**
- *MIT OpenCourseWare, 18.755, Lecture 6*
    * **Link:** [https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/](https://ocw.mit.edu/courses/18-755-lie-groups-and-lie-algebras-ii-spring-2024/resources/mit18_755_s24_lec06_pdf/)


**Overview:**
Explains how the highest weight of a dual representation is determined from the original representation.

**Relevance to QBD:**
Chapter 9 uses this representation-theoretic distinction in its type A comparison.

---

### 46. **Faulkner, T., Guica, M., Hartman, T., Myers, R. C., & Van Raamsdonk, M. (2014).** {#A.46}
**"Gravitation from entanglement in holographic CFTs"**
- *Journal of High Energy Physics, 2014(3), 051.*
    * **Link:** [https://arxiv.org/abs/1312.7856](https://arxiv.org/abs/1312.7856)


**Overview:**
Relates the boundary entanglement first law to linearized bulk equations using a covariant charge and a hyperbolic integral transform.

**Relevance to QBD:**
Sections 16.5.5–16.5.7 use the off-shell charge identity and give the ball, boost, and radial steps.

---

### 47. **Friedan, D., Martinec, E., & Shenker, S. (1986).** {#A.47}
**"Conformal invariance, supersymmetry and string theory"**
- *Nuclear Physics B, 271, 93–165.*
    * **Link:** [https://doi.org/10.1016/0550-3213(86)90356-1](https://doi.org/10.1016/0550-3213(86)90356-1)


**Overview:**
Constructs the covariant BRST quantization of the RNS superstring.

**Relevance to QBD:**
Section 18.3.5 uses the RNS ghost complex and its standard sector ordering.

---

### 48. **Fuchs, C. A. (2010).** {#A.48}
**"QBism, The Perimeter of Quantum Bayesianism"**
    * **Link:** [https://arxiv.org/abs/1003.5209](https://arxiv.org/abs/1003.5209)


**Overview:**
Fuchs introduces QBism, an interpretation of quantum mechanics that combines quantum information theory with personalist Bayesian probability. The author argues that quantum states do not represent objective physical entities, but rather the personal probabilities and expectations of observers who interact with the physical world.

**Relevance to QBD:**
QBism provides the epistemological backing for how quantum measurement is modeled in Chapter 4. In QBD, the update operator represents an active observation event that resolves relational quantum possibilities into concrete causal history. Fuchs's perspective warrants our treatment of these measurement events not as external perturbations, but as the fundamental relational update cycles of the universe.

---

### 49. **Fukaya, K. (1987).** {#A.49}
**"Collapsing of Riemannian manifolds and eigenvalues of Laplace operator"**
- *Inventiones mathematicae, 87(3), 517–547*
    * **Link:** [https://doi.org/10.1007/BF01389241](https://doi.org/10.1007/BF01389241)


**Overview:**
Fukaya introduces the measured Gromov-Hausdorff topology on metric measure spaces, extending Gromov's compactness theorem to sequences of spaces equipped with Borel probability measures and analyzing spectral convergence under collapsing limits.

**Relevance to QBD:**
Chapter 5 proves conditional measured Gromov-Hausdorff precompactness for rescaled finite causal graph sequences satisfying uniform diameter, total mass, and two-sided Ahlfors ball-growth bounds.

---

### 50. **Furstenberg, H. (1963).** {#A.50}
**"Noncommuting random products"**
- *Transactions of the American Mathematical Society, 108, 377–428.*
    * **Link:** [https://doi.org/10.1090/S0002-9947-1963-0171311-4](https://doi.org/10.1090/S0002-9947-1963-0171311-4)


**Overview:**
Establishes positivity of the top exponent for suitable noncompact irreducible matrix products.

**Relevance to QBD:**
The two shear generators verify the positivity hypotheses for the excursion law in Section 15.4.4.

---

### 51. **Gambini, R., Porto, R. A., Torterolo, S., & Pullin, J. (2009).** {#A.51}
**"Conditional probabilities with Dirac observables and the problem of time in quantum gravity"**
- *Physical Review D*, 79(4), 041501(R)
    * **Link:** [https://doi.org/10.1103/PhysRevD.79.041501](https://doi.org/10.1103/PhysRevD.79.041501) (arXiv: [https://arxiv.org/abs/0809.4235](https://arxiv.org/abs/0809.4235))


**Overview:**
Gambini and his co-authors present a careful application of the Page-Wootters mechanism to canonical quantum gravity. They show that relational time can be successfully constructed within a fully stationary quantum state of the universe by computing conditional probabilities between the states of a physical clock and a target system.

**Relevance to QBD:**
The Page-Wootters mechanism is the conceptual precursor to the relational time formulation developed in Chapter 14. In QBD, the universe is described by a global stationary state where physical time emerges from the entanglement between the clock graph and the system graph. The relational validity of this clock mechanism is confirmed here, demonstrating that time emerges naturally without a background coordinate system.

---

### 52. **Georgi, H., & Glashow, S. L. (1974).** {#A.52}
**"Unity of All Elementary-Particle Forces"**
- *Physical Review Letters, 32, 438–441*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.32.438](https://doi.org/10.1103/PhysRevLett.32.438)


**Overview:**
Introduces an SU(5) gauge unification model and its matter assignments.

**Relevance to QBD:**
Chapter 9 uses the conventional matter assignment for comparison with the proposed graph representation.

---

### 53. **Gilbarg, D., & Trudinger, N. S. (2001).** {#A.53}
**"Elliptic Partial Differential Equations of Second Order"**
- *Springer*
    * **Link:** [https://link.springer.com/book/10.1007/978-3-642-61798-0](https://link.springer.com/book/10.1007/978-3-642-61798-0)


**Overview:**
Gilbarg and Trudinger present a definitive and thorough treatment of classical elliptic partial differential equations. They cover maximum principles, Sobolev spaces, Schauder estimates, and existence theorems, supplying the standard analytical tools used to analyze smooth geometric operators.

**Relevance to QBD:**
This reference is necessary for the discrete field equations formulated in Chapter 13. To prove that the discrete Einstein field equations converge to the classical continuous equations, we must analyze the properties of elliptic operators on the manifold. Gilbarg and Trudinger's analytical tools bound the convergence errors of these operators, ensuring a mathematically consistent limit.

---

### 54. **Gillespie, D. T. (1977).** {#A.54}
**"Exact stochastic simulation of coupled chemical reactions"**
- *The Journal of Physical Chemistry*, 81(25), 2340-2361
    * **Link:** [https://pubs.acs.org/doi/10.1021/j100540a008](https://pubs.acs.org/doi/10.1021/j100540a008)


**Overview:**
Gillespie develops the Stochastic Simulation Algorithm (SSA), a precise numerical method used to simulate the time evolution of coupled chemical reactions in a well-mixed volume. By integrating the reaction probabilities stochastically, the algorithm provides exact realizations of the master equation, capturing the discrete fluctuations that are ignored by deterministic rate equations.

**Relevance to QBD:**
The Gillespie algorithm is the numerical foundation for the stochastic update simulations conducted in Chapter 4. We model the application of the rewrite rules as a set of coupled stochastic reactions where the graph vertices behave as reactants. Gillespie's method anchors the exact stochastic simulation used to validate that the graph evolves toward a stable macroscopic vacuum.

---

### 55. **Gödel, K. (1931).** {#A.55}
**"On Formally Undecidable Propositions of Principia Mathematica and Related Systems"**
    * **Link:** [https://homepages.uc.edu/~martinj/History_of_Logic/Godel/Godel%20%E2%80%93%20On%20Formally%20Undecidable%20Propositions%20of%20Principia%20Mathematica%201931.pdf](https://homepages.uc.edu/~martinj/History_of_Logic/Godel/Godel%20%E2%80%93%20On%20Formally%20Undecidable%20Propositions%20of%20Principia%20Mathematica%201931.pdf)


**Overview:**
Godel presents the monumental proof of the incompleteness theorems, demonstrating that any consistent formal axiomatic system capable of doing arithmetic contains propositions that are true but undecidable within the system. This work reveals the inherent limits of axiomatic formalization, transforming the foundations of mathematics.

**Relevance to QBD:**
Godel's incompleteness theorems provide the logical motivation for the epistemological stance adopted in Chapter 1. Because no formal system can prove its own consistency, a physical model cannot claim absolute security. Godel's results warrant our shift from foundationalist justification to a pragmatic, coherentist epistemology, confirming that our axioms must be judged by their macroscopic consequences rather than claims of self-evidence.

---

### 56. **Gorard, J. (2020).** {#A.56}
**"Some Relativistic and Gravitational Properties of the Wolfram Model"**
- *Complex Systems*, 29(2), 599-654
    * **Link:** [https://doi.org/10.25088/ComplexSystems.29.2.599](https://doi.org/10.25088/ComplexSystems.29.2.599)


**Overview:**
Gorard analyzes the mathematical properties of multiway causal graphs and rewrite systems, establishing connections between causal invariance, discrete differential geometry, and the Einstein field equations. In particular, he investigates the convergence of discrete causal graphs to continuous pseudo-Riemannian spacetimes and explores the spectral properties of graph rewrite generators.

**Relevance to QBD:**
Gorard's analysis establishes the critical adjoint kernel theorem formalized in Chapter 12 and Chapter 13: on weakly connected discrete state spaces, the kernel of the adjoint generator is strictly 1-dimensional ($\ker(\mathcal{L}^\dagger) = \operatorname{span}\{\mathbf{1}\}$). This rules out non-trivial tensor collision invariants at the discrete level and explains why naive discrete moment expansions cannot close a tensor hydrodynamic hierarchy. In QBD, this obstruction is resolved by deriving the field equations via the scalar variational action on the category of histories and modular entanglement equilibrium.

---

### 57. **Gottesman, D. (1997).** {#A.57}
**"Stabilizer Codes and Quantum Error Correction"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9705052](https://arxiv.org/abs/quant-ph/9705052)


**Overview:**
Gottesman introduces the stabilizer formalism, a powerful algebraic structure that simplifies the design and analysis of quantum error-correcting codes. By representing quantum codes in terms of their stabilizer groups, he provides the essential tools used to construct fault-tolerant quantum gates and correct arbitrary errors.

**Relevance to QBD:**
The stabilizer formalism is the leading tool used to protect the topological graph structures in QBD. In Chapter 10, we utilize Gottesman's formalism to define stabilizer operators on the vertices and edges of our tripartite braid configurations. This ensures that the logical information remains protected from local vacuum fluctuations, demonstrating that topological qubits are stable.

---

### 58. **Green, M. B., & Schwarz, J. H. (1984).** {#A.58}
**"Anomaly cancellations in supersymmetric D=10 gauge theory and superstring theory"**
- *Physics Letters B, 149, 117–122.*
    * **Link:** [https://doi.org/10.1016/0370-2693(84)91565-X](https://doi.org/10.1016/0370-2693(84)91565-X)


**Overview:**
Introduces anomaly cancellation by a transforming two-form coupled to an eight-form.

**Relevance to QBD:**
Section 18.5.2 computes the descent variation in the calibrated trace convention.

---

### 59. **Gromov, M. (1981).** {#A.59}
**"Structures métriques pour les variétés riemanniennes"**
- *CEDIC/Fernand Nathan*
    * **Link:** [https://doi.org/10.1007/978-0-8176-4583-0](https://doi.org/10.1007/978-0-8176-4583-0)


**Overview:**
Gromov introduces the Gromov-Hausdorff distance between compact metric spaces and proves the precompactness criterion based on uniform diameter and uniform covering-number bounds.

**Relevance to QBD:**
Chapter 5 uses Gromov's uniform covering-number precompactness theorem as the metric backbone of its conditional geometric well-posedness and continuum-limit interface.

---

### 60. **Gross, D. J., Harvey, J. A., Martinec, E., & Rohm, R. (1985).** {#A.60}
**"Heterotic string"**
- *Physical Review Letters, 54, 502–505.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.54.502](https://doi.org/10.1103/PhysRevLett.54.502)


**Overview:**
Introduces the heterotic construction from different left- and right-moving worldsheet sectors.

**Relevance to QBD:**
Section 18.4.8 specifies the corresponding chiral torus trace for the genus-one comparison.

---

### 61. **Gukov, S., Takayanagi, T., & Toumbas, N. (2004).** {#A.61}
**"Flux backgrounds in 2D string theory"**
    * **Link:** [https://arxiv.org/abs/hep-th/0312208](https://arxiv.org/abs/hep-th/0312208)


**Overview:**
Gukov, Takayanagi, and Toumbas analyze the properties of two-dimensional string theory in the presence of background fluxes. They focus on how these backgrounds affect the compactification geometry, demonstrating that non-trivial topological configurations generate stable, localized energy density within the compactified space.

**Relevance to QBD:**
This string-theoretic analysis provides the conceptual backing for the compactification models developed in Chapter 18. In QBD, the compactification of the causal graph along a toroidal boundary is shown to yield localized topological invariants. Gukov's results supply the physical precedent for how background fluxes stabilize these compactified geometries, ensuring the stability of emergent physical coordinates.

---

### 62. **Hamilton, A., Kabat, D., Lifschytz, G., & Lowe, D. A. (2006).** {#A.62}
**"Holographic representation of local bulk operators"**
- *Physical Review D, 74, 066009.*
    * **Link:** [https://arxiv.org/abs/hep-th/0606141](https://arxiv.org/abs/hep-th/0606141)


**Overview:**
Constructs boundary representations of semiclassical bulk scalar operators in several AdS coordinate systems.

**Relevance to QBD:**
Section 16.3.3 uses the boundary extrapolation in the free-field comparison.

---

### 63. **Harlow, D. (2016).** {#A.63}
**"Jerusalem Lectures on Black Holes and Quantum Information"**
    * **Link:** [https://arxiv.org/abs/1409.1231](https://arxiv.org/abs/1409.1231)


**Overview:**
Harlow presents a comprehensive set of lectures on the role of quantum information theory in black hole physics, focusing on the black hole information paradox and the holographic principle. He demonstrates that AdS/CFT bulk reconstruction can be modeled as a quantum error-correcting code with systematic rigor.

**Relevance to QBD:**
Harlow's lectures provide the chief inspiration for the holographic bulk/boundary correspondence proved in Chapter 16. In QBD, the interior geometry of the causal graph behaves as a protected logical bulk that is mapped to a boundary screen. Harlow's quantum informational treatment corroborates this code model, showing that spacetime geometry is a holographic error-correcting code.

---

### 64. **Hastings, W. K. (1970).** {#A.64}
**"Monte Carlo sampling methods using Markov chains and their applications"**
- *Biometrika, 57(1), 97–109*
    * **Link:** [https://doi.org/10.1093/biomet/57.1.97](https://doi.org/10.1093/biomet/57.1.97)


**Overview:**
Hastings generalizes the symmetric Metropolis acceptance rule to arbitrary proposal distributions on Markov chains, establishing the Metropolis-Hastings acceptance criterion for sampling target distributions.

**Relevance to QBD:**
Chapter 4 uses the clipped exponential acceptance form min(1, exp(-beta * Delta F)) as the baseline thermodynamic acceptance parameterization before incorporating local stress damping and catalysis.

---

### 65. **Hawking, S. W., & Ellis, G. F. R. (1973).** {#A.65}
**"The Large Scale Structure of Space-Time"**
    * **Link:** [https://doi.org/10.1017/CBO9780511524646](https://doi.org/10.1017/CBO9780511524646)


**Overview:**
Hawking and Ellis present the definitive monograph on the large-scale global structure of spacetime in general relativity. They develop the apparatus of differential geometry and global analysis to prove the classic singularity theorems, demonstrating that singularities are inevitable occurrences in classical general relativity.

**Relevance to QBD:**
This seminal textbook is the direct reference for the classical Lorentzian geometry targeted in Chapter 11. To prove that the discrete causal graph converges to a physical spacetime, we must compare the discrete shortest-path metric to the continuous Lorentzian metric. Hawking and Ellis's treatment ensures that our definitions of causal order and light-cone structure align with established general relativity.

---

### 66. **Henneaux, M., & Teitelboim, C. (1989).** {#A.66}
**"The Cosmological Constant and General Covariance"**
- *Physics Letters B*, 222(2), 195–199
    * **Link:** [https://www.sciencedirect.com/science/article/pii/0370269389912513](https://www.sciencedirect.com/science/article/pii/0370269389912513)


**Overview:**
Henneaux and Teitelboim formulate generally covariant unimodular gravity, in which the cosmological constant is an integration constant canonically conjugate to a global time variable.

**Relevance to QBD:**
The global variable provides a comparison for the role of an evolution parameter. The Global Sequencer indexes graph updates, while the unimodular variable belongs to the gravitational phase space.

---

### 67. **Hossenfelder, S. (2011).** {#A.67}
**"Comments on and Comments on Comments on Verlinde's Entropic Gravity"**
- *Physica Scripta*, 2011(T140), 014067
    * **Link:** [https://arxiv.org/abs/1003.1015](https://arxiv.org/abs/1003.1015)


**Overview:**
Hossenfelder critiques entropic gravity frameworks that define gravitational attraction as an entropic force $\vec{F} = T \nabla S$. She proves that such entropic forces are fundamentally dissipative: in time-dependent backgrounds or closed periodic orbits, the work integral $\oint \vec{F} \cdot d\vec{r}$ fails to vanish, leading to non-conservative energy loss and catastrophic orbital decay for planetary and celestial systems.

**Relevance to QBD:**
Hossenfelder's critique establishes an essential benchmark for the viability of emergent gravity. In Chapter 13 and Chapter 14, QBD proves its complete immunity to this pathology: gravitational interactions are not mediated by an irreversible thermodynamic gradient across a thermal bath, but arise strictly from a Stationary Action Principle ($\delta \mathcal{S} = 0$) on the causal network. Because homeostatic equilibrium satisfies exact local detailed balance, closed-loop orbital dissipation vanishes identically ($\oint \vec{F} \cdot d\vec{r} = 0.000000\,\text{J}$), preserving conservative Hamiltonian mechanics.

---

### 68. **Jacobson, T. (1995).** {#A.68}
**"Thermodynamics of Spacetime: The Einstein Equation of State"**
    * **Link:** [https://arxiv.org/abs/gr-qc/9504004](https://arxiv.org/abs/gr-qc/9504004)


**Overview:**
Jacobson derives the Einstein field equations of general relativity directly from thermodynamic relations, demonstrating that gravity can be interpreted as an emergent equation of state. By applying the Clausius relation ($dS = dQ/T$) to a local causal horizon, he proves that the Einstein equation is a necessary consequence of horizon thermodynamics.

**Relevance to QBD:**
Jacobson's emergent gravity derivation is a key physical pillar for the geometrogenesis proofs in Chapter 13. In QBD, the discrete field equations are shown to emerge from the thermodynamic equilibrium of the vacuum graph. Jacobson's results underpin our interpretation of gravity as a macroscopic equation of state, confirming that the curvature of spacetime arises from localized information entropy.

---

### 69. **Jacobson, T. (2016).** {#A.69}
**"Entanglement Equilibrium and the Einstein Equation Update"**
- *Physical Review Letters*, 116(20), 201101
    * **Link:** [https://doi.org/10.1103/PhysRevLett.116.201101](https://doi.org/10.1103/PhysRevLett.116.201101)


**Overview:**
Jacobson updates and fundamentally deepens his 1995 thermodynamic derivation of general relativity by replacing the phenomenological Clausius heat relation ($\delta Q = T dS$) with the First Law of Entanglement Entropy ($\delta S_{\text{ent}} = \delta \langle K \rangle$) evaluated across small geodesic spheres. He demonstrates that the requirement that the vacuum entanglement entropy is maximal at fixed volume directly implies the full nonlinear Einstein field equations with a cosmological constant.

**Relevance to QBD:**
Jacobson's (2016) modular entanglement equilibrium provides the primary theoretical architecture for the continuous field equation derivation in Chapter 14. By anchoring the derivation in the Von Neumann entanglement entropy of boundary cut-sets and the modular Hamiltonian of matter defect fluxes, QBD completely bypasses the need for an external thermal heat bath or horizon temperature, anchoring gravity purely in the quantum information theory of the causal graph.

---

### 70. **Janson, S. (1987).** {#A.70}
**"Poisson approximation for large cycles in random graphs"**
    * **Link:** [http://stat.wharton.upenn.edu/~steele/Courses/531/531Resoureces/Janson1987PoissonProcess.pdf](http://stat.wharton.upenn.edu/~steele/Courses/531/531Resoureces/Janson1987PoissonProcess.pdf)


**Overview:**
Janson develops a careful probabilistic treatment to study the distribution of large cycles in random graphs. He utilizes Poisson approximation methods and correlation inequality techniques to prove that the count of disjoint cycles converges to a Poisson process in the sparse limit, establishing precise limits on local correlation.

**Relevance to QBD:**
This probabilistic toolset is indispensable for the vacuum stability proofs in Chapter 5. We must show that the local cycles in our vacuum graph do not cluster or trigger a runaway collapse. Janson's bounds confirm that the local cycle density remains stable, supporting the claim that the vacuum background spacetime remains flat.

---

### 71. **Jaynes, E. T. (1957).** {#A.71}
**"Information Theory and Statistical Mechanics"**
- *Physical Review*, 106(4), 620-630
    * **Link:** [https://doi.org/10.1103/PhysRev.106.620](https://doi.org/10.1103/PhysRev.106.620)


**Overview:**
Jaynes formulates statistical mechanics as a form of statistical inference based on Shannon's information theory. He demonstrates that thermodynamic entropy is an informational measure of missing microscopic information, and that the Boltzmann-Gibbs canonical distribution maximizes information entropy subject to expectation constraints without requiring mechanical ergodic hypotheses.

**Relevance to QBD:**
Jaynes's Maximum Entropy Principle provides the foundational justification for the microscopic update engine in Chapter 4 and Chapter 5. In QBD, probability is fundamental while temperature is not: the microscopic boolean edge space $\{0, 1\}$ is governed by Jaynes MaxEnt subject to topological cycle constraints. The critical parameter $\beta_c = \ln 2$ is established strictly as an informational base conversion modulus ($1\,\text{bit} = \ln 2\,\text{nats}$) rather than an inverse thermodynamic temperature, eliminating fictitious vacuum heat baths.

---

### 72. **Jones, V. F. R. (1985).** {#A.72}
**"A polynomial invariant for knots via a von Neumann algebra"**
    * **Link:** [https://www.ams.org/bull/1985-12-01/S0273-0979-1985-15304-2/](https://www.ams.org/bull/1985-12-01/S0273-0979-1985-15304-2/)


**Overview:**
Jones introduces the Jones polynomial, a revolutionary invariant for knots and links that is constructed using trace formulas on von Neumann algebras. This work bridges the gap between low-dimensional topology and statistical mechanics, laying the foundation for modern knot theory and topological quantum field theory.

**Relevance to QBD:**
The Jones polynomial is the direct topological invariant used to protect the particle braids in Chapter 6. To prove that the tripartite braid cannot be untied by local rewrite operations, we show that its Jones polynomial remains invariant under local moves. Jones's algebraic construction anchors this topological lock, demonstrating that fermions are topologically protected defects.

---

### 73. **Jost, J., & Liu, S. (2016).** {#A.73}
**"Ollivier's Ricci curvature, local clustering and curvature-dimension inequalities on graphs"**
    * **Link:** [https://arxiv.org/abs/1103.4037](https://arxiv.org/abs/1103.4037)


**Overview:**
Jost and Liu analyze Ollivier's definition of Ricci curvature on discrete graphs, proving that it correlates with the graph's local clustering coefficient. They derive key curvature-dimension inequalities that govern how diffusion processes behave on curved discrete networks, establishing a rigorous connection to continuous differential geometry.

**Relevance to QBD:**
This discrete curvature analysis is pivotal for the geometrogenesis proofs in Chapter 13. In QBD, the discrete field equations are formulated by defining Ollivier-Ricci curvature along the edges of the causal graph. Jost and his co-authors' calculus provides the tools to calculate this curvature, confirming that the graph's connectivity relates directly to physical spacetime curvature.

---

### 74. **Kitaev, A. Y. (2003).** {#A.74}
**"Fault-tolerant quantum computation by anyons"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9707021](https://arxiv.org/abs/quant-ph/9707021)


**Overview:**
Kitaev introduces the toric code, a revolutionary quantum error-correcting code defined on a two-dimensional lattice. He demonstrates that storing quantum information in the global topological properties of the lattice protects it from local environment noise, proving that fault-tolerant quantum computation can be achieved using topological anyons.

**Relevance to QBD:**
Kitaev's toric code is the foremost conceptual model for the stabilizer-protected graph structures developed in Chapter 10. We leverage his insights to prove that our tripartite braid configurations are stable under local rewrite noise. Kitaev's treatment establishes the topological quantum computing structure used to model our particles as stable qubits in the causal graph.

---

### 75. **Knill, E., & Laflamme, R. (1997).** {#A.75}
**"Theory of quantum error-correcting codes"**
- *Physical Review A, 55, 900–911*
    * **Link:** [https://doi.org/10.1103/PhysRevA.55.900](https://doi.org/10.1103/PhysRevA.55.900)


**Overview:**
Gives necessary and sufficient conditions for perfect recovery of encoded quantum states.

**Relevance to QBD:**
Chapter 10 distinguishes logical recovery from restoration of stabilizer signs.

---

### 76. **Kobakhidze, A. (2011).** {#A.76}
**"Once More on the Entropic Origin of Gravity"**
- *Physical Review D*, 84(4), 044031
    * **Link:** [https://doi.org/10.1103/PhysRevD.84.044031](https://doi.org/10.1103/PhysRevD.84.044031)


**Overview:**
Kobakhidze presents a decisive critique of entropic gravity theories, pointing out that if gravity arises from an ambient thermal bath at the Unruh temperature, quantum particles (such as ultracold neutrons in Earth's gravitational field) must experience severe thermal decoherence. He demonstrates that experiments measuring discrete gravitational bound states (e.g., Nesvizhevsky et al. 2002) decisively rule out any gravity model involving thermal environmental decoherence on observable timescales.

**Relevance to QBD:**
Kobakhidze's critique serves as an exacting stress-test for Quantum Braid Dynamics in Chapter 13 and Chapter 14. QBD demonstrates complete immunity to this critique: the vacuum is an informational quantum ground state ($\Delta U = 0$) rather than a thermal gas. Discreteness fluctuations are suppressed by the square of the Planck-to-wavepacket ratio $(\ell_0 / z_1)^2 \approx 1.39 \times 10^{-60}$, yielding a quantum coherence lifetime $\tau_{\text{QBD}} > 10^{59}\,\text{s}$ and fully preserving unitary quantum mechanics.

---

### 77. **Konopka, T., Markopoulou, F., & Smolin, L. (2006).** {#A.77}
**"Quantum Graphity"**
- *arXiv:hep-th/0611197*
    * **Link:** [https://arxiv.org/abs/hep-th/0611197](https://arxiv.org/abs/hep-th/0611197)


**Overview:**
The authors explore a dynamical graph model with a low-temperature phase in which locality emerges.

**Relevance to QBD:**
Quantum Graphity is a precedent for studying geometrogenesis in a network with dynamical connectivity.

---

### 78. **Laflamme, R., Miquel, C., Paz, J. P., & Zurek, W. H. (1996).** {#A.78}
**"Perfect quantum error correcting code"**
- *Physical Review Letters, 77(1), 198–201.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.77.198](https://doi.org/10.1103/PhysRevLett.77.198)


**Overview:**
The authors construct a five-qubit code that encodes one logical qubit and corrects arbitrary single-qubit errors.

**Relevance to QBD:**
Chapter 3 uses the five-qubit perfect code as a worked example of a Pauli error syndrome table.

---

### 79. **Lamport, L. (1978).** {#A.79}
**"Time, clocks, and the ordering of events in a distributed system"**
    * **Link:** [https://doi.org/10.1145/359545.359563](https://doi.org/10.1145/359545.359563)


**Overview:**
Lamport introduces the seminal concept of logical clocks to establish a partial ordering of events in distributed systems without relying on synchronized physical clocks. By defining a relational happened-before relation based on message passing and event sequencing, he shows how independent nodes can construct a consistent global ordering of events. This paper laid the groundwork for modern distributed systems by demonstrating that logical ordering is more fundamental than physical time.

**Relevance to QBD:**
Lamport's logical clock formalism is the starting point for the dual-time architecture developed in Chapter 14. In QBD, the local update events are partially ordered on the causal graph, representing the discrete happened-before relations. We leverage Lamport's logical clocks to construct a globally consistent historical timeline from these distributed updates, showing that emergent physical time arises naturally from discrete relational ordering.

---

### 80. **Landauer, R. (1961).** {#A.80}
**"Irreversibility and heat generation in the computing process"**
- *IBM Journal of Research and Development, 5(3), 183–191.*
    * **Link:** [https://doi.org/10.1147/rd.53.0183](https://doi.org/10.1147/rd.53.0183)


**Overview:**
Landauer analyzes how logically irreversible operations in a computing device relate to entropy and heat generation.

**Relevance to QBD:**
Chapter 2 uses the reset bound for unbiased bits in a conditional rollback-cost example with cyclic isothermal reset and absent retained side information.

---

### 81. **Landauer, R. (1991).** {#A.81}
**"Information is Physical"**
    * **Link:** [https://doi.org/10.1063/1.881299](https://doi.org/10.1063/1.881299)


**Overview:**
Landauer argues that information cannot exist independently of a physical representation, meaning that processing and storing information are governed by physical laws. He reviews Landauer's principle, which dictates that any logically irreversible operation, such as the erasure of a bit, must dissipate a minimum amount of heat into the environment. This work established a deep physical connection between information theory, computation, and thermodynamics.

**Relevance to QBD:**
This physical principle is foundational for the dynamical rewrite engine formulated in Chapter 4. In QBD, the deletion of edges during the update cycles constitutes a logically irreversible erasure of topological information. Landauer's principle establishes the physical necessity of localized heat dissipation during these deletions, confirming that the energetic cost of quantum gravity updates is fundamentally linked to information thermodynamics.

---

### 82. **Leibniz-Clarke Correspondence (1715-1716).** {#A.82}
**"The Leibniz-Clarke Correspondence"**
- *Ariew Edition*
* **Link:** [https://personal.lse.ac.uk/robert49/teaching/ph103/pdf/Ariew_1715LeibnizClarkeCorrespondence.pdf](https://personal.lse.ac.uk/robert49/teaching/ph103/pdf/Ariew_1715LeibnizClarkeCorrespondence.pdf)


**Overview:**
The Leibniz-Clarke correspondence records a classic philosophical debate on the nature of space and time. Leibniz advocates for a relational view, arguing that space and time are systems of relations between coexisting objects. Clarke, defending Newton's view, argues that space and time are absolute, infinite containers within which physical objects are placed.

**Relevance to QBD:**
This historical debate provides the conceptual framing for the relational substrate defined in Chapter 1. QBD rejects Newtonian absolute space in favor of a relational structure where space and time emerge solely from the connectivity of the causal graph. This correspondence frames our alignment with Leibniz's relational view, demonstrating that our graph-theoretic model is a realization of his relational philosophy.

---

### 83. **Liggett, T. M. (1996).** {#A.83}
**"Multiple transition points for the contact process on the binary tree"**
- *Annals of Probability, 24(4), 1675–1710*
    * **Link:** [https://doi.org/10.1214/aop/1041903202](https://doi.org/10.1214/aop/1041903202)


**Overview:**
Liggett proves that the contact process on the homogeneous binary tree exhibits strict separation between the weak-survival threshold lambda_c1 and the strong-survival threshold lambda_c2, completing the two-threshold phase diagram initiated by Pemantle.

**Relevance to QBD:**
Chapter 5 uses the Pemantle-Liggett two-threshold contact-process window on binary trees as a comparative benchmark for localized soliton survival on finite Bethe fragments.

---

### 84. **Liggett, T. M. (1999).** {#A.84}
**"Stochastic Interacting Systems: Contact, Voter and Exclusion Processes"**
- *Springer-Verlag Berlin Heidelberg*
    * **Link:** [https://doi.org/10.1007/978-3-662-03990-8](https://doi.org/10.1007/978-3-662-03990-8)


**Overview:**
Liggett provides a comprehensive treatise on non-equilibrium particle systems, establishing rigorous theorems for contact processes, survival probabilities, and invariant measures on graphs and regular trees.

**Relevance to QBD:**
Liggett's rigorous results on survival regimes and quasi-stationary distributions on Bethe lattices justify the persistence of local cycle density clusters in Chapter 5, demonstrating why discrete graph contact dynamics depart fundamentally from homogeneous mean-field approximations.

---

### 85. **Lindblad, G. (1976).** {#A.85}
**"On the generators of quantum dynamical semigroups"**
- *Communications in Mathematical Physics, 48, 119–130*
    * **Link:** [https://doi.org/10.1007/BF01608499](https://doi.org/10.1007/BF01608499)


**Overview:**
Characterizes bounded generators of completely positive quantum dynamical semigroups.

**Relevance to QBD:**
Chapter 10 uses this framework for its example of continuous open-system damping.

---

### 86. **Linial, N. (1992).** {#A.86}
**"Locality in distributed graph algorithms"**
- *SIAM Journal on Computing, 21(1), 193–201.*
    * **Link:** [https://doi.org/10.1137/0221015](https://doi.org/10.1137/0221015)


**Overview:**
Linial studies distributed graph algorithms in which a processor's accessible information after a fixed number of rounds comes from a bounded-radius neighborhood.

**Relevance to QBD:**
This provides context for the fixed-radius observation model in Chapter 2. The open-perimeter and closed-perimeter pair is the chapter's own construction for mediated acyclicity.

---

### 87. **Lott, J., & Villani, C. (2009).** {#A.87}
**"Ricci curvature for metric-measure spaces via optimal transport"**
- *Annals of Mathematics, 169(3), 903–991*
    * **Link:** [https://doi.org/10.4007/annals.2009.169.903](https://doi.org/10.4007/annals.2009.169.903)


**Overview:**
Lott and Villani formulate synthetic lower Ricci curvature bounds CD(K, N) on general metric measure spaces via displacement convexity of entropy functionals along Wasserstein geodesics and prove their stability under measured Gromov-Hausdorff convergence.

**Relevance to QBD:**
Chapter 5 contrasts the unrescaled one-hop discrete Ollivier-Ricci bound with synthetic continuum CD(K, N) bounds, noting that recovering a finite continuum lower Ricci bound requires O(a^2) curvature scaling under mesh refinement.

---

### 88. **Luby, M. (1986).** {#A.88}
**"A simple parallel algorithm for the maximal independent set problem"**
- *SIAM Journal on Computing, 15(4), 1036–1053.*
    * **Link:** [https://doi.org/10.1137/0215074](https://doi.org/10.1137/0215074)


**Overview:**
Luby develops parallel algorithms for finding a maximal independent set using randomized local selection and repeated rounds.

**Relevance to QBD:**
Chapter 3 uses the related local priority comparison in its independent candidate selection rule.

---

### 89. **Mac Lane, S. (1971).** {#A.89}
**"Categories for the Working Mathematician"**
- *Graduate Texts in Mathematics, Vol. 5, Springer-Verlag*
    * **Link:** [https://doi.org/10.1007/978-1-4612-9839-7](https://doi.org/10.1007/978-1-4612-9839-7)


**Overview:**
Mac Lane provides the canonical reference monograph on category theory, systematically developing categories, functors, natural transformations, adjunctions, monads, and dual comonads.

**Relevance to QBD:**
Chapter 4 relies on Mac Lane's standard formulations of path categories, thin poset categories, and comonad coherence laws (counit identities and coassociativity) for the causal, historical, and awareness constructions.

---

### 90. **Maldacena, J. M. (1998).** {#A.90}
**"The Large N Limit of Superconformal Field Theories and Supergravity"**
    * **Link:** [https://arxiv.org/abs/hep-th/9711200](https://arxiv.org/abs/hep-th/9711200)


**Overview:**
Maldacena introduces the Anti-de Sitter / Conformal Field Theory (AdS/CFT) correspondence, proposing a duality between a gravity theory in the bulk of a spacetime and a gauge theory on its boundary. This holographic duality proves that continuous gravitational degrees of freedom can be completely mapped to lower-dimensional, non-gravitational quantum field theories.

**Relevance to QBD:**
This seminal duality provides the central conceptual paradigm for the holographic screens developed in Chapter 16. In QBD, the interior causal graph represents the gravitational bulk, which is mapped to a discrete boundary screen through code mappings. Maldacena's correspondence grounds the theoretical precedent for our discrete holographic mapping, demonstrating that our graph-theoretic bulk arises from a boundary code.

---

### 91. **Marker, D. (2002).** {#A.91}
**"Model Theory: An Introduction"**
    * **Link:** [https://link.springer.com/book/10.1007/b98860](https://link.springer.com/book/10.1007/b98860)


**Overview:**
Marker presents a comprehensive introduction to model theory, focusing on the relationship between formal mathematical languages and their interpretations. He covers key topics such as compactness, completeness, quantifier elimination, and the properties of first-order theories, supplying the formal logic tools used to analyze structures.

**Relevance to QBD:**
This reference is necessary for the logical and model-theoretic analyses conducted in Chapter 1. To ensure that the axioms of QBD are formally sound, we evaluate their models on our discrete graph substrate. Marker's textbook provides the foundations for these evaluations, helping us verify that our relational update rules represent a consistent first-order theory.

---

### 92. **Mertens, T. G., Verschelde, H., & Zakharov, V. I. (2014).** {#A.92}
**"Near-Hagedorn Thermodynamics and Random Walks - Extensions and Examples"**
- *Journal of High Energy Physics, 2014(11), 107.*
    * **Link:** [https://arxiv.org/abs/1408.6999](https://arxiv.org/abs/1408.6999)


**Overview:**
Discusses the momentum and winding of the thermal scalar in perturbative string backgrounds.

**Relevance to QBD:**
Section 18.2.5 uses the flat heterotic thermal sector to distinguish its winding threshold from spatial T-duality.

---

### 93. **Metropolis, N., Rosenbluth, A. W., Rosenbluth, M. N., Teller, A. H., & Teller, E. (1953).** {#A.93}
**"Equation of State Calculations by Fast Computing Machines"**
- *The Journal of Chemical Physics, 21(6), 1087–1092*
    * **Link:** [https://doi.org/10.1063/1.1699114](https://doi.org/10.1063/1.1699114)


**Overview:**
Metropolis and collaborators introduce Markov-chain Monte Carlo importance sampling with the canonical acceptance probability min(1, exp(-Delta E / kT)) for evaluating statistical-mechanical ensembles.

**Relevance to QBD:**
Chapter 4 uses the Metropolis acceptance form to establish the purely entropic baseline acceptance probabilities P_0 = 1 and Q_0 = 1/2 and verify exact temperature cancellation at zero internal energy change.

---

### 94. **Meyer, D. A. (1988).** {#A.94}
**"The Dimension of Causal Sets"**
- *Ph.D. Thesis, Massachusetts Institute of Technology*
    * **Link:** [https://dspace.mit.edu/handle/1721.1/14328](https://dspace.mit.edu/handle/1721.1/14328)


**Overview:**
Meyer derives the exact gamma-function relation between the expected fraction of causally related pairs in an Alexandrov interval of d-dimensional Minkowski space and the spacetime dimension d, establishing the Myrheim-Meyer dimension estimator for causal sets.

**Relevance to QBD:**
Chapter 5 numerically inverts the Myrheim-Meyer gamma calibration in Section 5.5.10.2 to illustrate causal-diamond dimension estimation alongside its iid binomial concentration proof.

---

### 95. **Meyn, S., & Tweedie, R. L. (2009).** {#A.95}
**"Markov Chains and Stochastic Stability (2nd ed.)"**
- *Cambridge University Press*
    * **Link:** [https://doi.org/10.1017/CBO9780511626630](https://doi.org/10.1017/CBO9780511626630)


**Overview:**
Meyn and Tweedie develop the general stability theory of discrete-time Markov chains, including Foster-Lyapunov drift criteria, positive recurrence, ergodicity, and geometric convergence bounds.

**Relevance to QBD:**
Chapter 4 formulates exact one-tick conditional triangle drift bounds in the Foster-Lyapunov drift framework to quantify when local graph evolution exhibits negative or positive expected cycle drift.

---

### 96. **Mousa, M., Jamadagni, A., et al. (2025).** {#A.96}
**"Pauli Stabilizer Models for Gapped Boundaries of Twisted Quantum Doubles and Applications to Composite Dimensional Codes"**
    * **Link:** [https://arxiv.org/abs/2508.19245](https://arxiv.org/abs/2508.19245)


**Overview:**
Mousa and his collaborators construct Pauli stabilizer models to describe the gapped boundaries of twisted quantum double models. They show how these boundary stabilizers can be utilized to construct composite dimensional error-correcting codes, providing robust protection against local noise in topologically ordered systems.

**Relevance to QBD:**
This recent stabilizer model is vital for the boundary protection theories developed in Chapter 10. In QBD, the tripartite braid configurations must remain stable near the boundaries of the causal graph. Mousa's algebraic machinery supports the construction of stable boundary stabilizers on the graph, confirming that our topological qubits remain protected even in the presence of edge boundaries.

---

### 97. **Murasugi, K. (1987).** {#A.97}
**"Jones polynomials and classical conjectures in knot theory"**
- *Topology, 26(2), 187–194, doi:10.1016/0040-9383(87)90058-9*
    * **Link:** [https://webhomes.maths.ed.ac.uk/~v1ranick/papers/murasugijones.pdf](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/murasugijones.pdf)


**Overview:**
Relates the span of the Jones polynomial to crossing number and proves minimality results for alternating diagrams.

**Relevance to QBD:**
Chapter 6 uses the result to identify a sufficient condition for diagram minimality.

---

### 98. **Myrheim, J. (1978).** {#A.98}
**"Statistical Geometry"**
- *CERN Preprint TH-2538*
    * **Link:** [https://cds.cern.ch/record/293594](https://cds.cern.ch/record/293594)


**Overview:**
Myrheim proposes modeling spacetime as a discrete partially ordered set and introduces a statistical dimension estimator based on the ordering fraction inside causal intervals.

**Relevance to QBD:**
Chapter 5 cites Myrheim's causal-interval dimension calibration in Section 5.5.10.2 to contextualize causal-diamond statistics and separate synthetic calibration checks from microscopic reconstruction.

---

### 99. **Ollivier, Y. (2009).** {#A.99}
**"Ricci curvature of Markov chains on metric spaces"**
    * **Link:** [https://arxiv.org/pdf/math/0701886](https://arxiv.org/pdf/math/0701886)


**Overview:**
Ollivier develops a robust approach to define Ricci curvature on arbitrary metric spaces using transport distances between probability measures. He shows that this definition, known as Ollivier-Ricci curvature, captures the geometric properties of continuous Riemannian manifolds while remaining fully applicable to discrete networks.

**Relevance to QBD:**
Ollivier's metric curvature is the direct tool used to formulate the discrete field equations in Chapter 13. By calculating the transport distance between localized random walks on our causal graph, we define the Ollivier-Ricci curvature along each edge. Ollivier's calculus provides the formal apparatus used to prove that this discrete curvature converges to classical Ricci curvature.

---

### 100. **Ostilli, M. (2012).** {#A.100}
**"Cayley trees and Bethe lattices, a concise analysis for mathematicians and physicists"**
- *Physica A, 391, 3417–3423.*
    * **Link:** [https://arxiv.org/abs/1109.6725](https://arxiv.org/abs/1109.6725)


**Overview:**
Ostilli distinguishes finite Cayley trees, which have an extensive boundary, from the infinite Bethe lattice.

**Relevance to QBD:**
Chapter 3 derives the bulk and boundary counts for finite regular fragments used as initial graphs.

---

### 101. **Otto, F., Mansuroglu, R., Schuch, N., Gühne, O., & Sahlmann, H. (2025).** {#A.101}
**"Hyperinvariant Spin Network States: An AdS/CFT Model from First Principles"**
    * **Link:** [https://arxiv.org/abs/2510.06602](https://arxiv.org/abs/2510.06602)


**Overview:**
Otto and his co-authors present a first-principles derivation of hyperinvariant spin network states in discrete gravity, establishing an AdS/CFT model that operates on hyperbolic geometries. They prove that these spin networks exhibit robust entanglement properties that match the holographic predictions of continuous gravity.

**Relevance to QBD:**
This work provides decisive validation for the spin-network formulations developed in Chapter 13. QBD models the causal graph as a network of spin-like connections where spatial geometry is reconstructed via edge entanglement. The algebraic connection between our discrete graph states and the holographic spin networks of loop quantum gravity is traced through this paper.

---

### 102. **Padmanabhan, T. (2009).** {#A.102}
**"Thermodynamical Aspects of Gravity: New Insights"**
    * **Link:** [https://arxiv.org/abs/0911.5004](https://arxiv.org/abs/0911.5004)


**Overview:**
Padmanabhan reviews the thermodynamic description of gravity, presenting extensive evidence that gravity is not a fundamental interaction but rather an emergent thermodynamic phenomenon. He demonstrates that the field equations can be written as a local thermodynamic identity on causal horizons, linking geometry directly to entropy.

**Relevance to QBD:**
Padmanabhan's thermodynamic analysis is a central conceptual foundation for the emergent gravity proofs in Chapter 13. In QBD, spatial curvature emerges from the thermodynamic equilibrium of the vacuum graph. His review provides the physical motivation for treating general relativity as a macroscopic equation of state, linking discrete updates to thermodynamic entropy.

---

### 103. **Page, D. N. (1993).** {#A.103}
**"Information in Black Hole Radiation"**
    * **Link:** [https://arxiv.org/abs/hep-th/9306083](https://arxiv.org/abs/hep-th/9306083)


**Overview:**
Page analyzes the entanglement entropy of a quantum system undergoing unitary evaporation, deriving what is now known as the Page curve. He proves that if the evaporation process is unitary, the entanglement entropy of the radiation must first rise and then return to zero, establishing a key benchmark for resolving the information paradox.

**Relevance to QBD:**
The Page curve is a key physical benchmark used to verify the unitarity of the rewrite engine in Chapter 16. In QBD, the evaporation of topological graph defects is modeled as a unitary process on the causal network. Page's analysis provides the model used to confirm that our discrete update rules successfully preserve quantum information, preventing information loss.

---

### 104. **Page, D. N., & Wootters, W. K. (1983).** {#A.104}
**"Evolution without evolution: Dynamics described by stationary observables"**
    * **Link:** [https://journals.aps.org/prd/abstract/10.1103/PhysRevD.27.2885](https://journals.aps.org/prd/abstract/10.1103/PhysRevD.27.2885)


**Overview:**
Page and Wootters formulate a relational interpretation of quantum mechanics where time arises from the entanglement between a subsystem acting as a clock and the rest of the universe. In this formulation, the global state of the universe is completely stationary, and dynamical evolution emerges relational when conditioning on the clock's state.

**Relevance to QBD:**
This relational time approach is the core architecture used to solve the problem of time in Chapter 14. In QBD, the global quantum state on the causal graph is stationary, and dynamical physical time emerges relationally from the entanglement between the clock and the substrate. Page and Wootters's construction grounds the relational validity of our dual-time mechanism.

---

### 105. **Palmigiano, A., & Sadrzadeh, M. (Eds.). (2023).** {#A.105}
**"Samson Abramsky on Logic and Structure in Computer Science and Beyond"**
    * **Link:** [https://link.springer.com/book/10.1007/978-3-031-24117-8](https://link.springer.com/book/10.1007/978-3-031-24117-8)


**Overview:**
Palmigiano and Sadrzadeh edit a comprehensive festschrift honoring Samson Abramsky, compiling chapters that explore the structural connections between logic, category theory, and quantum mechanics. The text highlights Abramsky's contributions to categorical quantum mechanics, game semantics, and structural models of contextuality.

**Relevance to QBD:**
This volume is the direct reference for the categorical quantum mechanics models used in Chapter 1. We leverage Abramsky's structural formulations of quantum processes to represent the update engine as a functor between categories. The category-theoretic foundations required to model relational quantum processes on our causal graph are drawn from this collection.

---

### 106. **Pastawski, F., Yoshida, B., Harlow, D., & Preskill, J. (2015).** {#A.106}
**"Holographic quantum error-correcting codes: Toy models for the bulk/boundary correspondence"**
    * **Link:** [https://arxiv.org/abs/1503.06237](https://arxiv.org/abs/1503.06237)


**Overview:**
Pastawski and his co-authors introduce the HaPPY code, a toy model for AdS/CFT bulk reconstruction constructed using pentagon tensor networks. They prove that the bulk geometry is robustly mapped to the boundary through a holographic quantum error-correcting code, providing a concrete realization of bulk protection from boundary errors.

**Relevance to QBD:**
The HaPPY code is the direct template for the holographic screen mechanisms developed in Chapter 16. In QBD, we model the interior of the causal graph as a logical bulk protected by boundary stabilizers. The HaPPY tensor-network structure maps bulk coordinates to boundary screens, showing that space is a holographic error-correcting code.

---

### 107. **Pawula, R. F. (1967).** {#A.107}
**"Approximation of the Linear Boltzmann Equation by the Fokker-Planck Equation"**
- *Physical Review, 162(1), 186–188*
    * **Link:** [https://doi.org/10.1103/PhysRev.162.186](https://doi.org/10.1103/PhysRev.162.186)


**Overview:**
Pawula proves that any truncation of the Kramers-Moyal expansion at a finite order greater than two violates positivity of the transition probability density, so consistent finite truncations must stop at first or second order.

**Relevance to QBD:**
Chapter 5 references Pawula's theorem when auditing finite-volume jump cumulants in Section 5.2.7, distinguishing algebraic system-size scaling from a proved Fokker-Planck continuum limit.

---

### 108. **Pemantle, R. (1992).** {#A.108}
**"The contact process on trees"**
- *Annals of Probability*, 20(4), 2089–2116.
    * **Link:** [https://doi.org/10.1214/aop/1176989541](https://doi.org/10.1214/aop/1176989541)


**Overview:**
Pemantle proves that the contact process on infinite regular trees exhibits two distinct phase transitions $\lambda_{c1} < \lambda_{c2}$, where $\lambda_{c1}$ marks the onset of local survival (non-zero probability of surviving near the origin indefinitely) and $\lambda_{c2}$ marks the onset of global survival (survival with positive probability throughout the tree).

**Relevance to QBD:**
This two-threshold theorem provides the rigorous mathematical foundation for resolving the mean-field extinction paradox in Chapter 5. It proves that localized topological defects (solitons) can persist in a non-equilibrium quasi-stationary distribution on branching pre-geometric substrates without triggering an unphysical runaway percolation cascade.

---

### 109. **Penington, G. (2019).** {#A.109}
**"Entanglement Wedge Reconstruction and the Information Paradox"**
    * **Link:** [https://arxiv.org/abs/1905.08255](https://arxiv.org/abs/1905.08255)


**Overview:**
Penington proves that the entanglement entropy of Hawking radiation follows the Page curve by incorporating quantum extremal surfaces into the calculation. He demonstrates that the holographic entanglement wedge of the black hole interior shifts dynamically, showing that bulk information is reconstructed from boundary radiation.

**Relevance to QBD:**
This holographic reconstruction is central to the black hole simulation audits conducted in Chapter 16. In QBD, the evaporation of localized graph singularities is analyzed using discrete quantum extremal surfaces. Penington's holographic apparatus shows that the interior bulk graph is unitarily reconstructed from boundary screen updates, preserving information.

---

### 110. **Pinsker, M. S. (1964).** {#A.110}
**"Information and Information Stability of Random Variables and Processes"**
- *Holden-Day*
    * **Link:** [https://www.worldcat.org/oclc/532831](https://www.worldcat.org/oclc/532831)


**Overview:**
Pinsker develops the information-theoretic theory of random processes and establishes the fundamental inequality bounding total-variation distance between probability measures by the square root of half their Kullback-Leibler divergence.

**Relevance to QBD:**
Chapter 5 proves and machine-checks the finite Pinsker inequality in Section 5.1.2 to control the total-variation distance between a joint block distribution and the product of its marginals via total correlation.

---

### 111. **Portegies, J. W. (2016).** {#A.111}
**"Embeddings of Riemannian manifolds with heat kernels and eigenfunctions"**
- *Communications on Pure and Applied Mathematics, 69, 478–518*
    * **Link:** [https://doi.org/10.1002/cpa.21565](https://doi.org/10.1002/cpa.21565)


**Overview:**
Establishes finite heat-kernel and eigenfunction embeddings for closed Riemannian manifolds with quantitative geometric bounds.

**Relevance to QBD:**
Chapter 12 cites the embedding result after a smooth manifold has been identified.

---

### 112. **Rey, S.-J., & Rosenhaus, V. (2014).** {#A.112}
**"Scanning Tunneling Macroscopy, Black Holes, and AdS/CFT Bulk Locality"**
- *arXiv:1403.3943.*
    * **Link:** [https://arxiv.org/abs/1403.3943](https://arxiv.org/abs/1403.3943)


**Overview:**
Analyzes the precision required by boundary reconstruction when evanescent modes occur.

**Relevance to QBD:**
Section 16.3.3 distinguishes an admitted finite sampling problem from an infinite-mode reconstruction.

---

### 113. **Rodrigues, F. L. S., & Lutz, E. (2025).** {#A.113}
**"Far-from-equilibrium thermodynamics of non-Abelian thermal states"**
    * **Link:** [https://arxiv.org/abs/2510.04788](https://arxiv.org/abs/2510.04788)


**Overview:**
Rodrigues and Lutz develop a thermodynamic treatment of non-Abelian thermal states in systems operating far from equilibrium. They derive key fluctuation relations and entropy production bounds that govern how non-Abelian gauge configurations thermalize and dissipate energy under non-equilibrium conditions.

**Relevance to QBD:**
This non-equilibrium thermodynamic analysis is indispensable for the non-Abelian gauge models developed in Chapter 8. In QBD, the tripartite braids operate as non-Abelian states that undergo far-from-equilibrium updates during the transition cycles. The thermodynamic bounds derived here are used to analyze the stability of these non-Abelian states against runaway vacuum dissipation.

---

### 114. **Rovelli, C. (1996).** {#A.114}
**"Relational Quantum Mechanics"**
    * **Link:** [https://arxiv.org/abs/quant-ph/9609002](https://arxiv.org/abs/quant-ph/9609002)


**Overview:**
Rovelli introduces Relational Quantum Mechanics (RQM), postulating that quantum states do not represent absolute properties of physical systems but rather relational information between systems. He argues that physical systems are completely defined by the relations they establish with other systems, eliminating the need for an absolute observer.

**Relevance to QBD:**
RQM is the central epistemological foundation for the update dynamics formulated in Chapter 4. In QBD, the state of the causal graph is entirely relational, where vertices possess states only relative to neighboring connections. Rovelli's relational model provides the physical motivation for this approach, showing that quantum measurement is a fundamental relational update event on the graph.

---

### 115. **Rovelli, C., & Smolin, L. (1990).** {#A.115}
**"Loop space representation of quantum general relativity"**
    * **Link:** [https://doi.org/10.1016/0550-3213(90)90019-A](https://doi.org/10.1016/0550-3213(90)90019-A)


**Overview:**
Rovelli and Smolin construct the loop space representation of quantum general relativity, formulating gravity in terms of loops and connections. They prove that the spatial geometry is quantized in terms of discrete spin network states, establishing a non-perturbative structure for what would become Loop Quantum Gravity.

**Relevance to QBD:**
This loop space representation is the foremost conceptual template for the spatial coordinates formulated in Chapter 13. In QBD, spatial geometry is encoded in connection-like loops along the edges of the causal graph. This classic work traces the algebraic connection between our discrete, edge-based connections and the spin networks of loop quantum gravity.

---

### 116. **Ryu, S., & Takayanagi, T. (2006).** {#A.116}
**"Holographic Derivation of Entanglement Entropy from AdS/CFT"**
    * **Link:** [https://arxiv.org/abs/hep-th/0603001](https://arxiv.org/abs/hep-th/0603001)


**Overview:**
Ryu and Takayanagi propose a holographic formula to calculate the entanglement entropy of a boundary conformal field theory CFT using the area of a minimal surface in the dual AdS bulk spacetime. This formula, known as the Ryu-Takayanagi RT formula, establishes a direct geometric link between spatial area and quantum entanglement.

**Relevance to QBD:**
The Ryu-Takayanagi formula is the direct tool used to calculate bulk geometry from boundary entanglement in Chapter 16. In QBD, the spatial area of emergent regions is shown to match the boundary entanglement entropy calculated along minimal cuts of the graph. This reference validates the geometric entanglement area proofs.

---

### 117. **Sachs, H. (1962).** {#A.117}
**"Über selbstkomplementäre Graphen"**
- *Publicationes Mathematicae Debrecen*, 9, 270-288
    * **Link:** [https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf](https://scispace.com/pdf/uber-selbstkomplementare-graphen-2cpuwz9n.pdf)


**Overview:**
Sachs presents the foundational work on self-complementary graphs, which are graphs that are isomorphic to their own complement. He derives key algebraic properties and structural constraints that govern the distribution of edges in these graphs, establishing precise bounds on their cycle structure.

**Relevance to QBD:**
This reference is necessary for the tripartite braid audits conducted in Chapter 6. We model the stable particle braids using self-complementary topological configurations. Sachs's structural constraints confirm that these self-complementary configurations are protected from untying by local graph updates, supporting the stability of fermions.

---

### 118. **Sakharov, A. D. (1967).** {#A.118}
**"Vacuum Quantum Fluctuations in Curved Space and the Theory of Gravitation"**
- *Soviet Physics Doklady*, 12, 1040-1041
    * **Link:** [https://doi.org/10.1070/PU1991v034n05ABEH002498](https://doi.org/10.1070/PU1991v034n05ABEH002498)


**Overview:**
Sakharov introduces the concept of "induced gravity," proposing that the gravitational field and the Einstein-Hilbert action are not fundamental dynamical fields, but rather represent the macroscopic elastic response of spacetime metric geometry induced by the quantum fluctuations of microscopic matter and gauge fields. In this framework, Newton's constant $G$ measures the elasticity of the quantum vacuum.

**Relevance to QBD:**
Sakharov's induced metric elasticity directly underpins the derivation of Newton's constant in Chapter 14. In QBD, the metric tensor and its curvature action emerge from integrating out the microscopic combinatorial rewrite transitions on the causal network. Newton's constant is derived as $G = \frac{c^3 \ell_0^2}{4\hbar \rho_3^*}$, representing the induced elastic modulus of the vacuum resisting the deformation of its homeostatic 3-cycle equilibrium density $\rho_3^* \approx 0.037061$.

---

### 119. **Sati, H., & Schreiber, U. (2025).** {#A.119}
**"The quantum monadology"**
    * **Link:** [https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf](https://ncatlab.org/schreiber/files/QuantumMonadology-250718.pdf)


**Overview:**
Sati and Schreiber formulate the quantum monadology, a categorical language that interprets quantum states and observers within a relational, category-theoretic context. Drawing inspiration from Leibnizian philosophy, they model the universe as a network of quantum monads that observe each other relationally. This categorical formalism establishes a precise language for describing how global quantum states can emerge from local, relational observations.

**Relevance to QBD:**
This categorical formulation is indispensable for the relational model defined in Chapter 1. We adopt Sati and Schreiber's quantum monadology to formalize the interactions between local graph vertices as relational observations. Sati and Schreiber's category-theoretic tools show that global spacetime arises naturally from these localized, relational updates on the causal graph.

---

### 120. **Schwichtenberg, J. (2019).** {#A.120}
**"Gauge coupling unification without supersymmetry"**
- *European Physical Journal C, 79, 351*
    * **Link:** [https://doi.org/10.1140/epjc/s10052-019-6878-1](https://doi.org/10.1140/epjc/s10052-019-6878-1)


**Overview:**
Studies gauge-coupling running and threshold effects in nonsupersymmetric unification models.

**Relevance to QBD:**
Chapter 8 uses the one-loop Standard Model coefficients in Eq. (4) for an external comparison.

---

### 121. **Serre, J.-P. (1973).** {#A.121}
**"A Course in Arithmetic"**
- *Springer, Graduate Texts in Mathematics, 7.*
    * **Link:** [https://doi.org/10.1007/978-1-4684-9884-4](https://doi.org/10.1007/978-1-4684-9884-4)


**Overview:**
Develops the arithmetic of quadratic lattices and the associated modular forms and theta series.

**Relevance to QBD:**
Sections 18.4.4–17.4.6 apply the low-rank theta-series and modular weight results to the stated lattice comparison.

---

### 122. **Shum, M. C. (1994).** {#A.122}
**"Tortile tensor categories"**
- *Journal of Pure and Applied Algebra, 93, 57–110, doi:10.1016/0022-4049(92)00039-T*
    * **Link:** [https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf](https://www.sciencedirect.com/science/article/pii/002240499200039T/pdf)


**Overview:**
Describes free tortile tensor categories using equivalence classes of labeled double tangles.

**Relevance to QBD:**
Chapter 10 uses framed-tangle isotopy as background for its ribbon-category construction.

---

### 123. **Singer, A., & Wu, H.-T. (2013).** {#A.123}
**"Vector diffusion maps and the connection graph Laplacian"**
    * **Link:** [https://arxiv.org/abs/1102.0075](https://arxiv.org/abs/1102.0075)


**Overview:**
Singer and Wu introduce vector diffusion maps (VDM), a geometric approach that generalizes Laplacian eigenmaps to vector bundles on manifolds. They define the connection graph Laplacian, proving that its spectral properties recover both the underlying manifold's geometry and the gauge connection of the vector bundle, establishing a powerful tool for analyzing curved datasets.

**Relevance to QBD:**
This connection graph Laplacian is the direct tool used to analyze the emergent gauge fields in Chapter 12. To show that our discrete graph connectivity yields continuous gauge fields, we must construct a vector bundle over the graph. Singer and Wu's spectral convergence proofs show how the eigenvectors of the connection Laplacian recover both physical coordinates and gauge connections.

---

### 124. **Smolin, L. (2013).** {#A.124}
**"Temporal Naturalism"**
- *arXiv:1310.8539*
    * **Link:** [https://arxiv.org/abs/1310.8539](https://arxiv.org/abs/1310.8539)


**Overview:**
Smolin argues for an account of cosmology in which temporal succession is real and laws can evolve.

**Relevance to QBD:**
The account supplies philosophical context for treating succession as fundamental in the comparison with the Global Sequencer.

---

### 125. **Sorkin, R. D. (2005).** {#A.125}
**"Causal sets: Discrete gravity"**
- *In Lectures on Quantum Gravity (pp. 305-327). Springer*
    * **Link:** [https://arxiv.org/abs/gr-qc/0309009](https://arxiv.org/abs/gr-qc/0309009)


**Overview:**
Sorkin presents a comprehensive review of the causal set approach to quantum gravity, postulating that spacetime is fundamentally discrete and represented by a partially ordered set (poset) of events. He demonstrates that discrete causal relations are sufficient to recover the causal structure, topology, and volume of a continuous Lorentzian spacetime manifold.

**Relevance to QBD:**
Sorkin's causal set model is a core physical pillar for the discrete causal substrate defined in Chapter 1. We adopt his insight that causality is fundamental and volume is discrete. However, we expand his poset setting by adding relational graph connectivity, which is necessary to support quantum states. Sorkin's work underpins the physical basis for our discrete spacetime model.

---

### 126. **Steane, A. M. (1996).** {#A.126}
**"Error correcting codes in quantum theory"**
- *Physical Review Letters, 77(5), 793–797.*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.77.793](https://doi.org/10.1103/PhysRevLett.77.793)


**Overview:**
Steane uses classical linear codes to construct quantum codes that protect quantum information against errors.

**Relevance to QBD:**
Chapter 3 uses the seven-qubit Steane code as a worked example of a Pauli error syndrome table.

---

### 127. **Steane, A. M. (1996).** {#A.127}
**"Multiple-particle interference and quantum error correction"**
- *Proceedings of the Royal Society A, 452, 2551–2577*
    * **Link:** [https://doi.org/10.1098/rspa.1996.0136](https://doi.org/10.1098/rspa.1996.0136)


**Overview:**
Develops quantum error correction from classical coding constructions, including the seven-qubit example.

**Relevance to QBD:**
Chapter 10 uses the seven-qubit code as the comparison for its explicit distance-three fixture.

---

### 128. **Steinberg, M. et al. (2025).** {#A.128}
**"Universal Fault-Tolerant Logic with Heterogeneous Holographic Codes"**
    * **Link:** [https://arxiv.org/abs/2504.10386](https://arxiv.org/abs/2504.10386)


**Overview:**
Steinberg and his collaborators construct heterogeneous holographic codes, a class of tensor network error-correcting codes that support universal fault-tolerant logical gates. They prove that these codes provide robust bulk topological protection while maintaining universal logical operations, solving a major bottleneck in holographic quantum error correction.

**Relevance to QBD:**
This holographic code model is indispensable for the logical gate simulations conducted in Chapter 10. In QBD, the tripartite braid configurations behave as bulk topological qubits that must support fault-tolerant logical operations under local graph updates. Steinberg's construction provides the theoretical setting used to model these operations as holographic gates, demonstrating that our particles are universal qubits.

---

### 129. **Sturm, K.-T. (2006).** {#A.129}
**"On the geometry of metric measure spaces. I"**
- *Acta Mathematica, 196(1), 65–131*
    * **Link:** [https://doi.org/10.1007/s11511-006-0002-8](https://doi.org/10.1007/s11511-006-0002-8)


**Overview:**
Sturm independently formulates the curvature-dimension condition CD(K, infinity) for metric measure spaces using optimal transport and L2-Wasserstein geometry, establishing stability under measured convergence.

**Relevance to QBD:**
Chapter 5 cites Sturm alongside Lott and Villani in Section 5.5.6.3 to distinguish unrescaled O(1) discrete graph curvature bounds from synthetic continuum Ricci curvature lower bounds.

---

### 130. **Takenaka, A., et al. (2020).** {#A.130}
**"Search for proton decay via p → e⁺π⁰ and p → μ⁺π⁰ with an enlarged fiducial volume in Super-Kamiokande I-IV"**
- *Physical Review D, 102, 112011*
    * **Link:** [https://doi.org/10.1103/PhysRevD.102.112011](https://doi.org/10.1103/PhysRevD.102.112011)


**Overview:**
Reports lower limits on two proton-decay partial lifetimes at 90% confidence.

**Relevance to QBD:**
Chapter 9 uses the measured lower limit for the positron channel to benchmark its model.

---

### 131. **'t Hooft, G. (2014).** {#A.131}
**"The Cellular Automaton Interpretation of Quantum Mechanics"**
- *arXiv:1405.1548*
    * **Link:** [https://arxiv.org/abs/1405.1548](https://arxiv.org/abs/1405.1548)


**Overview:**
The author develops an interpretation of quantum mechanics using deterministic cellular automata and a Hilbert-space description.

**Relevance to QBD:**
The update index in the automaton provides a comparison for the logical tick in a discrete evolution.

---

### 132. **Uustalu, T., & Vene, V. (2008).** {#A.132}
**"Comonadic notions of computation"**
    * **Link:** [https://www.sciencedirect.com/science/article/pii/S1571066108003435](https://www.sciencedirect.com/science/article/pii/S1571066108003435)


**Overview:**
Uustalu and Vene formulate a comonadic approach to describe context-dependent computations in computer science. They demonstrate that while monads are effective at modeling computations that produce effects, comonads are the natural category-theoretic tool to model computations that rely on surrounding context or historical execution states.

**Relevance to QBD:**
This comonadic structure is the direct tool used to formalize the local update rules in Chapter 2. Because our rewrite rules rely on the surrounding context of neighboring vertices and edges, they are modeled comonadically. This construction provides the category-theoretic foundations required to define these context-dependent updates, ensuring algebraic consistency.

---

### 133. **Vaccaro, J. A., & Barnett, S. M. (2011).** {#A.133}
**"Information Erasure Without an Energy Cost"**
- *Proceedings of the Royal Society A*, 467(2130), 1770-1778
    * **Link:** [https://doi.org/10.1098/rspa.2010.0577](https://doi.org/10.1098/rspa.2010.0577)


**Overview:**
Vaccaro and Barnett analyze the physical limits of Landauer's principle, demonstrating that the erasure of information does not fundamentally require an energy dissipation cost ($k_B T \ln 2$) if the system utilizes an alternative conserved resource, such as spin angular momentum or structural history. They establish that information retention and processing can occur losslessly without continuous thermal dissipation.

**Relevance to QBD:**
Vaccaro and Barnett's discovery provides the thermodynamic underpinning for the append-only Category of Histories ($\mathbf{Hist}$) in Chapter 4. By retaining all past causal relations as an immutable structural ledger, the causal graph updates its topology with zero Landauer bit erasure ($\Delta S_{\text{erase}} = 0$). This guarantees that microscopic rewrite kinetics operate reversibly on the category level without heating the vacuum.

---

### 134. **van der Hoorn, P., & Stegehuis, C. (2020).** {#A.134}
**"Mean-field bounds for the k-core in random graphs"**
- *Electronic Journal of Probability*, 25
    * **Link:** [https://arxiv.org/abs/2008.01209](https://arxiv.org/abs/2008.01209)


**Overview:**
van der Hoorn and Stegehuis derive mean-field bounds for the size and structure of the k-core in random graphs, analyzing how these dense subgraphs emerge under random edge configurations. They prove that the k-core exhibits sharp threshold behavior, establishing precise bounds on graph connectivity and local dense clusters.

**Relevance to QBD:**
This probabilistic analysis is necessary for the vacuum stability audits conducted in Chapter 5. To prove that the vacuum graph does not collapse into densely connected local clusters, we must bound the density of its k-cores. Van der Hoorn's bounds show that the k-cores of our vacuum graph remain sparse, ensuring the stability of flat spacetime.

---

### 135. **van Kampen, N. G. (1992).** {#A.135}
**"Stochastic Processes in Physics and Chemistry (2nd ed.)"**
- *North-Holland*
    * **Link:** [https://books.google.com/books?id=N6II-6HlPxEC](https://books.google.com/books?id=N6II-6HlPxEC)


**Overview:**
van Kampen presents a classic and thorough textbook on stochastic processes in physical and chemical systems. He covers the master equation, Fokker-Planck equations, expansion methods, and the properties of stochastic transitions in systems operating near or far from thermodynamic equilibrium.

**Relevance to QBD:**
This textbook is the direct reference for the stochastic master equations formulated in Chapter 4. In QBD, the local update rules are modeled as stochastic transitions whose probabilities are governed by a master equation. Van Kampen's analytical tools show that this master equation converges to a stable macroscopic vacuum, supporting our model.

---

### 136. **van Luxburg, U., Belkin, M., & Bousquet, O. (2008).** {#A.136}
**"Consistency of spectral clustering"**
    * **Link:** [http://misha.belkin-wang.org/papers/CLEM_08.pdf](http://misha.belkin-wang.org/papers/CLEM_08.pdf)


**Overview:**
van Luxburg, Belkin, and Bousquet prove the consistency of spectral clustering, demonstrating that the eigenvectors of the graph Laplacian converge systematically to the eigenfunctions of the continuous Laplace-Beltrami operator as the graph size approaches infinity. They establish explicit convergence bounds for different graph normalization schemes.

**Relevance to QBD:**
This convergence proof is a main cornerstone for the dimensional reconstruction proofs in Chapter 12. To show that a discrete causal network converges to a continuous manifold, we rely on spectral clustering consistency. This paper provides the bounds needed to verify that the discrete eigenvectors recover continuous coordinates in the infinite-volume limit.

---

### 137. **Verlinde, E. (2011).** {#A.137}
**"On the Origin of Gravity and the Laws of Newton"**
    * **Link:** [https://arxiv.org/abs/1001.0785](https://arxiv.org/abs/1001.0785)


**Overview:**
Verlinde proposes that gravity is not a fundamental interaction but rather an entropic force arising from information changes on holographic screens. By combining Bekenstein's horizon thermodynamics with holographic principles, he derives Newton's laws and the Einstein field equations as emergent thermodynamic equations of state.

**Relevance to QBD:**
Verlinde's entropic gravity is a central conceptual foundation for the discrete field equations formulated in Chapter 13. In QBD, the spatial curvature of the causal graph is shown to emerge from the entropic forces generated by local graph update fluxes. Verlinde's treatment supports our interpretation of gravity as an entropic force, showing that geometry is an emergent information phenomenon.

---

### 138. **Wang, W. (2024).** {#A.138}
**"Building holographic code from the boundary"**
    * **Link:** [https://arxiv.org/abs/2407.10271](https://arxiv.org/abs/2407.10271)


**Overview:**
Wang constructs a holographic error-correcting code directly from boundary representations, analyzing how bulk geometric structures are encoded in boundary entanglement states. He proves that the bulk/boundary mapping is robust under boundary perturbations, establishing a systematic template for reconstruction in quantum gravity.

**Relevance to QBD:**
This boundary code construction provides vital validation for the holographic screen mechanisms developed in Chapter 16. In QBD, the bulk causal graph is mapped to a discrete boundary screen through code mappings. Wang's construction anchors the algebraic structure used to prove that bulk coordinates are unitarily reconstructed from boundary updates, confirming bulk stability.

---

### 139. **Watanabe, S. (1960).** {#A.139}
**"Information Theoretical Analysis of Multivariate Correlation"**
- *IBM Journal of Research and Development, 4(1), 66–82*
    * **Link:** [https://doi.org/10.1147/rd.41.0066](https://doi.org/10.1147/rd.41.0066)


**Overview:**
Watanabe introduces total correlation as the multivariate generalization of mutual information, defined as the difference between the sum of marginal entropies and the joint entropy of a partitioned system.

**Relevance to QBD:**
Chapter 5 uses Watanabe's total correlation identity TC(P) = sum_i H(P_i) - H(P) in Section 5.1.2 and Theorem 5.1.1 to formulate the conditional interface for extensive graph entropy.

---

### 140. **Wester, T., et al. (2024).** {#A.140}
**"Atmospheric neutrino oscillation analysis with neutron tagging and an expanded fiducial volume in Super-Kamiokande I-V"**
- *Physical Review D, 109, 072014*
    * **Link:** [https://doi.org/10.1103/PhysRevD.109.072014](https://doi.org/10.1103/PhysRevD.109.072014)


**Overview:**
Reports fits to atmospheric neutrino oscillation data collected by Super-Kamiokande.

**Relevance to QBD:**
Chapter 9 uses the atmospheric mass-squared splitting in Table V for its oscillation comparison.

---

### 141. **Wheeler, J. A. (1990).** {#A.141}
**"Information, physics, quantum: The search for links"**
    * **Link:** [https://philpapers.org/archive/WHEIPQ.pdf](https://philpapers.org/archive/WHEIPQ.pdf)


**Overview:**
Wheeler introduces the classic concept of 'it from bit', postulating that every physical entity, such as space, time, or particles, derives its existence from binary information exchanges. He argues that the physical world is fundamentally informational, meaning that physical laws are the logical rules governing how observers acquire and process bits.

**Relevance to QBD:**
Wheeler's informational paradigm is the philosophical foundation for the entire QBD monograph. We adopt his 'it from bit' perspective by modeling the universe as a discrete network of relational information updates on a causal graph. This reference grounds our fundamental premise that physical space, time, and matter emerge solely from discrete, relational bits.

---

### 142. **Wilczek, F., & Zee, A. (1984).** {#A.142}
**"Appearance of Gauge Structure in Simple Dynamical Systems"**
- *Physical Review Letters, 52, 2111–2114*
    * **Link:** [https://doi.org/10.1103/PhysRevLett.52.2111](https://doi.org/10.1103/PhysRevLett.52.2111)


**Overview:**
Shows how non-Abelian gauge structure arises in adiabatic quantum evolution.

**Relevance to QBD:**
Chapter 10 uses matrix-valued holonomy as context for its color-phase construction.

---

### 143. **Wilson, K. G. (1974).** {#A.143}
**"Confinement of quarks"**
- *Physical Review D, 10(8), 2445–2459.*
    * **Link:** [https://doi.org/10.1103/PhysRevD.10.2445](https://doi.org/10.1103/PhysRevD.10.2445)


**Overview:**
Wilson formulates gauge theory on a lattice and uses observables formed from gauge transport around closed paths to study confinement.

**Relevance to QBD:**
Chapter 2 draws an analogy between a closed graph perimeter and the closed path underlying a Wilson loop. The gauge transport is additional structure.

---

### 144. **Wilson, K. G. (1975).** {#A.144}
**"The renormalization group: Critical phenomena and the Kondo problem"**
    * **Link:** [https://journals.aps.org/rmp/abstract/10.1103/RevModPhys.47.773](https://journals.aps.org/rmp/abstract/10.1103/RevModPhys.47.773)


**Overview:**
Wilson presents the definitive formulation of the renormalization group, describing how the effective physical parameters of a quantum field theory shift as the system is viewed at different length scales. This work provides the tools required to analyze critical phase transitions and calculate continuous limits in quantum field theories.

**Relevance to QBD:**
The renormalization group is the main tool used to calculate the continuum limit of the discrete field equations in Chapter 12. By grouping local graph updates into larger coarse-grained blocks, we show that the discrete Laplacian converges to a continuous operator. Wilson's scaling theory underpins this convergence.

---

### 145. **Witten, E. (1989).** {#A.145}
**"Quantum Field Theory and the Jones Polynomial"**
    * **Link:** [https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full](https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-121/issue-3/Quantum-field-theory-and-the-Jones-polynomial/cmp/1104178138.full)


**Overview:**
Witten constructs topological quantum field theory (TQFT) by showing that the Jones polynomial of a knot can be calculated as the partition function of a Chern-Simons gauge theory. This work bridges the gap between low-dimensional topology and quantum field theory, proving that topological invariants correspond to observable physical amplitudes.

**Relevance to QBD:**
This seminal TQFT construction is the direct algebraic precursor to the particle braid formulations developed in Chapter 6. In QBD, the stable particle states are represented by braids whose physical amplitudes are governed by Chern-Simons topological invariants. Witten's results connect low-dimensional topology to our emergent quantum particles.

---

### 146. **Woess, W. (2000).** {#A.146}
**"Random Walks on Infinite Graphs and Groups"**
    * **Link:** [http://math.bme.hu/~gabor/oktatas/SztoM/Woess.RWonInfinGrGp.pdf](http://math.bme.hu/~gabor/oktatas/SztoM/Woess.RWonInfinGrGp.pdf)


**Overview:**
Woess presents a comprehensive and exacting study of random walks on infinite graphs, focusing on how the graph's algebraic and geometric structure governs diffusion processes. He covers transient and recurrent walks, spectral radii, and boundary behavior, establishing the standard tools for discrete diffusion.

**Relevance to QBD:**
This reference is necessary for the discrete diffusion analyses conducted in Chapter 11. To prove that the causal graph converges to a continuous manifold, we analyze how localized random walks diffuse across the network. Woess's bounds confirm that this diffusion is stable and recovers the metric of continuous spacetime.

---

### 147. **Wolfram, S. (2002).** {#A.147}
**"A New Kind of Science"**
    * **Link:** [https://www.wolframscience.com/nks/](https://www.wolframscience.com/nks/)


**Overview:**
Wolfram presents an extensive study of cellular automata and other simple computational systems, arguing that complex structures in nature can emerge from simple, deterministic update rules. He proposes that the universe itself operates as a discrete cellular automaton, suggesting that computational rules are more fundamental than continuous physical equations.

**Relevance to QBD:**
Wolfram's computational paradigm is a key conceptual precursor to the graph rewrite dynamics developed in Chapter 2. We adopt his core insight that discrete, localized update rules can generate complex, emergent physical structures. Citing this book frames our work within the history of discrete physical models, highlighting our use of network-based rewriting.

---

### 148. **Wolfram, S. (2020).** {#A.148}
**"A Project to Find the Fundamental Theory of Physics"**
    * **Link:** [https://writings.stephenwolfram.com/2020/04/finally-we-may-have-a-path-to-the-fundamental-theory-of-physics-and-its-beautiful/](https://writings.stephenwolfram.com/2020/04/finally-we-may-have-a-path-to-the-fundamental-theory-of-physics-and-its-beautiful/)


**Overview:**
Wolfram introduces the Wolfram Physics Project, proposing a formal computational framework where spacetime is represented by a discrete, hypergraph-like network that evolves under simple rewrite rules. He shows how general relativity, quantum mechanics, and special relativity can emerge as mathematical consequences of these discrete updates.

**Relevance to QBD:**
This project is a direct conceptual and computational precursor to QBD. We build upon Wolfram's hypergraph framework by adding structured topological braids and quantum error correction to resolve the vacuum stability problem. Citing this proposal establishes the contemporary context of discrete network models, highlighting our integration of topological stability.

---

### 149. **Wootters, W. K., & Zurek, W. H. (1982).** {#A.149}
**"A single quantum cannot be cloned"**
- *Nature, 299, 802–803.*
    * **Link:** [https://doi.org/10.1038/299802a0](https://doi.org/10.1038/299802a0)


**Overview:**
Wootters and Zurek show that linear quantum evolution precludes universal copying of arbitrary unknown quantum states.

**Relevance to QBD:**
Chapter 2 uses no-cloning as an analogy for the Principle of Unique Causality, which checks whether a proposed return chord has a unique supporting path in the frozen graph.

---

### 150. **Zurek, W. H. (2003).** {#A.150}
**"Decoherence, Einselection, and the Quantum Origins of the Classical"**
    * **Link:** [https://arxiv.org/abs/quant-ph/0105127](https://arxiv.org/abs/quant-ph/0105127)


**Overview:**
Zurek reviews the quantum decoherence program, explaining how interactions between a quantum system and its environment select a preferred set of stable classical states, a process known as einselection. He proves that decoherence naturally explains how classical objectivity emerges from the underlying quantum superposition states.

**Relevance to QBD:**
Decoherence and einselection are the key physical mechanisms used to explain the emergence of classical causal history in Chapter 4. In QBD, the environment of the causal graph decoheres relational quantum states into stable, objective classical edges. Zurek's analysis provides the physical motivation for this emergence, bridging the quantum substrate and classical space.

---

### 151. **Zwiebach, B. (2018).** {#A.151}
**"Quantum Physics III lecture notes"**
- *MIT OpenCourseWare, 8.06, Chapters 3–4*
    * **Link:** [https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/](https://ocw.mit.edu/courses/8-06-quantum-physics-iii-spring-2018/)


**Overview:**
Chapter 3 develops the WKB approximation and tunneling. Chapter 4 develops time-dependent perturbation theory and Fermi’s golden rule.

**Relevance to QBD:**
Chapters 8 and 9 use these continuum approximations as comparisons for their graph models.

---

:::tip[**Full simulation code is available, under a strict license, at:**]
:::

### GitHub Repository: https://github.com/braiddynamics/qbd-portal


Return to [Table of Contents](/monograph)

---

# Nomenclature & Symbol Table

This table defines the standard notation used throughout the Quantum Braid Dynamics (QBD) monograph.

| Symbol | Description | Context / First Used |
| :--- | :--- | :--- |
| $\mathfrak{S}$ | A finite formal system | [§1.1.1](/monograph/rules/ontology/1.1/#1.1.1) |
| $\mathcal{A}_{\mathrm{ax}}$ | The Axiomatic Basis (set of foundational postulates) | [§1.1.1](/monograph/rules/ontology/1.1/#1.1.1) |
| $\mathfrak{D}$ | A Formal Deductive System tuple $(\mathcal{L}, \mathcal{A}_{\mathrm{ax}}, \mathcal{I})$ | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathcal{L}$ | The Formal Language (alphabet and grammar) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathcal{I}$ | The set of Rules of Inference | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\vdash$ | Syntactic derivability (provability) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\models$ | Semantic entailment (truth) | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\Gamma$ | A set of premises | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\theta$ | A derived theorem | [§1.1.2](/monograph/rules/ontology/1.1/#1.1.2) |
| $\mathfrak{F}$ | A consistent, effectively axiomatized first-order theory extending Robinson arithmetic | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $\mathcal{G}_{\mathrm{G\ddot{o}del}}$ | The Gödel sentence (true in the standard model of arithmetic, yet unprovable in $\mathfrak{F}$) | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $Con(\mathfrak{F})$ | The consistency statement of system $\mathfrak{F}$ | [§1.1.3](/monograph/rules/ontology/1.1/#1.1.3) |
| $\perp$ | Logical contradiction | [§1.1.6](/monograph/rules/ontology/1.1/#1.1.6) |
| $\text{DAG}$ | Directed Acyclic Graph (relational foundation of causal order) | [§1.2.1](/monograph/rules/ontology/1.2/#1.2.1) |
| $V_A, V_B$ | Disjoint vertex partitions (Bipartite definition) | [§1.2.2](/monograph/rules/ontology/1.2/#1.2.2) |
| $(v_0, v_1, \dots, v_n)$ | Directed path vertex sequence in graph $G$ | [§1.2.3](/monograph/rules/ontology/1.2/#1.2.3) |
| $v_i \neq v_j$ | Vertex distinctness condition defining a simple path | [§1.2.4](/monograph/rules/ontology/1.2/#1.2.4) |
| $(v, w, u)$ | 2-Path vertex triple ($v \to w \to u$) | [§1.2.5](/monograph/rules/ontology/1.2/#1.2.5) |
| $v_0 = v_k$ | Cycle boundary closure condition for sequence length $k \ge 1$ | [§1.2.6](/monograph/rules/ontology/1.2/#1.2.6) |
| $(u,v),(v,u)$ | 2-Cycle (minimal unit of reciprocal causality and feedback) | [§1.2.7](/monograph/rules/ontology/1.2/#1.2.7) |
| $(A,B,C)$ | 3-Cycle (minimal closed loop enclosing elementary spatial area) | [§1.2.8](/monograph/rules/ontology/1.2/#1.2.8) |
| $(t_{phys}, t_L)$ | Dual Time Architecture (emergent duration and logical clock) | [§1.3.1](/monograph/rules/ontology/1.3/#1.3.1) |
| $t_{phys}$ | Physical Time (emergent metric time) | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $\pi_{\mathrm{path}}$ | Directed causal path $(v_0, v_1, \dots, v_k)$ | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $\tau(\pi_{\mathrm{path}})$ | Emergent physical proper duration functional along path $\pi_{\mathrm{path}}$ | [§1.3.2](/monograph/rules/ontology/1.3/#1.3.2) |
| $t_L$ | Global Logical Time (discrete iteration counter / coordinate clock) | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $\mathbb{N}_0$ | Set of non-negative integers (Domain of $t_L$ and causal heights) | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $U_0$ | Specified initial state indexed by $t_L = 0$ on a trajectory | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $U_{t_L}$ | Global state of the universe at step $t_L$ | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $\mathcal{U}$ | Universal Evolution Operator | [§1.3.3](/monograph/rules/ontology/1.3/#1.3.3) |
| $M_{\mathrm{st}}$ | Number of available present states in the history encoding | [§1.3.4](/monograph/rules/ontology/1.3/#1.3.4) |
| $A_t$ | Number of binary addition trials at tick $t$ | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $C_t$ | Number of old triangles with deletion trials at tick $t$ | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $T$ | Discrete tick horizon in asymptotic entropy bounds | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $O(\cdot)$ | Big O notation (asymptotic growth) | [§1.3.5](/monograph/rules/ontology/1.3/#1.3.5) |
| $\Xi_t$ | Realized list of local update choices at tick $t$ | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $H_S$ | Shannon entropy in bits | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $P_2(G_t)$ | Count of supporting directed 2-paths in snapshot $G_t$ | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $\Delta$ | Maximum vertex degree bound in snapshot entropy estimates | [§1.3.5.1](/monograph/rules/ontology/1.3/#1.3.5.1) |
| $\mathcal E_t$ | Cumulative set of creation occurrences through tick $t$ | [§1.3.6](/monograph/rules/ontology/1.3/#1.3.6) |
| $B_t$ | Fresh occurrence increment $\mathcal E_{t+1} \setminus \mathcal E_t$ on tick $t$ | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $A_t^{\mathrm{ret}}, D_t$ | Retained additions and actual deletions on tick $t \to t+1$ | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $M_{\mathrm{act}}$ | Number of active ticks with at least one update event | [§1.3.6.1](/monograph/rules/ontology/1.3/#1.3.6.1) |
| $N$ | Fixed number of vertices $\|V\|$ in finite recurrence bounds | [§1.3.7](/monograph/rules/ontology/1.3/#1.3.7) |
| $E_t$ | Directed edge set at logical tick $t$ | [§1.3.7](/monograph/rules/ontology/1.3/#1.3.7) |
| $\tau_0$ | Minimum step duration in the conditional sequential bound | [§1.3.8](/monograph/rules/ontology/1.3/#1.3.8) |
| $T_{\mathrm{phys}}$ | Finite physical time interval length | [§1.3.8](/monograph/rules/ontology/1.3/#1.3.8) |
| $\mathcal{H}_{\mathrm{hist}}$ | Family of distinguishable occurrence histories | [§1.3.9](/monograph/rules/ontology/1.3/#1.3.9) |
| $R_n$ | The $n$-th Grim Reaper entity | [§1.3.11.1](/monograph/rules/ontology/1.3/#1.3.11.1) |
| $G_t, G$ | Causal Graph snapshot $(V, E_t, H_t)$ and static form $(V, E, H)$ | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $H_t$ | Snapshot History Function assigning causal height $E_t \to \mathbb{N}_0$ | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $\omega=(u,v,b,h)$ | Historical creation occurrence record (endpoints, birth tick, height) | [§1.4.1](/monograph/rules/ontology/1.4/#1.4.1) |
| $V$ | Set of Vertices (Abstract Events) | [§1.4.2](/monograph/rules/ontology/1.4/#1.4.2) |
| $v, u, w$ | Individual vertices | [§1.4.2](/monograph/rules/ontology/1.4/#1.4.2) |
| $E$ | Set of Directed Edges (Causal Relations) | [§1.4.3](/monograph/rules/ontology/1.4/#1.4.3) |
| $e$ | Individual edge $(u, v)$ | [§1.4.3](/monograph/rules/ontology/1.4/#1.4.3) |
| $H$ | History Function (Causal height mapping $E \to \mathbb{N}_0$) | [§1.4.4](/monograph/rules/ontology/1.4/#1.4.4) |
| $b(e)$ | Scheduler birth tick assigned upon edge creation | [§1.4.4](/monograph/rules/ontology/1.4/#1.4.4) |
| $D, D^+$ | Direct causal dependence relation and transitive closure | [§1.4.5](/monograph/rules/ontology/1.4/#1.4.5) |
| $\text{In}(u)$ | Set of incoming edges to vertex $u$ | [§1.4.6](/monograph/rules/ontology/1.4/#1.4.6) |
| $\mathfrak{T}$ | Elementary Task Space | [§1.5.1](/monograph/rules/ontology/1.5/#1.5.1) |
| $\Delta F$ | Change in Free Energy | [§1.5.1.1](/monograph/rules/ontology/1.5/#1.5.1.1) |
| $\mathfrak{T}_{add}$ | Primitive Task: Edge Addition | [§1.5.2](/monograph/rules/ontology/1.5/#1.5.2) |
| $\mathfrak{T}_{del}$ | Primitive Task: Edge Deletion | [§1.5.3](/monograph/rules/ontology/1.5/#1.5.3) |
| $V_{act}$ | Active vertex set (vertices with non-zero incidence degree) | [§1.5.5](/monograph/rules/ontology/1.5/#1.5.5) |
| $\mathfrak{T}_{vac}$ | Vacuum Repertoire of admissible primitive operations | [§1.5.5](/monograph/rules/ontology/1.5/#1.5.5) |
| $(u, v)$ | The Directed Causal Link (Atomic relation $u \to v$) | [§2.1.1](/monograph/rules/axioms/2.1/#2.1.1) |
| $\implies$ | Logical implication | [§2.2.1](/monograph/rules/axioms/2.2/#2.2.1) |
| $\forall$ | Universal quantifier ("for all") | [§2.2.1](/monograph/rules/axioms/2.2/#2.2.1) |
| $\Omega(G)$ | Cardinality of the set of Simple Paths | [§2.2.3](/monograph/rules/axioms/2.2/#2.2.3) |
| $S(G)$ | Logarithmic path entropy $k_B \log \Omega(G)$ | [§2.2.3.1](/monograph/rules/axioms/2.2/#2.2.3.1) |
| $k_B$ | Boltzmann Constant | [§2.2.3.1](/monograph/rules/axioms/2.2/#2.2.3.1) |
| $\operatorname{PUC}(G; v, w, u)$ | Candidate-relative Principle of Unique Causality predicate | [§2.3.1](/monograph/rules/axioms/2.3/#2.3.1) |
| $\gamma$ | Geometric Quantum (Directed 3-Cycle) | [§2.3.3](/monograph/rules/axioms/2.3/#2.3.3) |
| $L_{min}$ | Minimum length of a simple directed cycle ($=3$) | [§2.3.3.1](/monograph/rules/axioms/2.3/#2.3.3.1) |
| $\Pi_{\ell \le 2}(v, u)$ | Set of Simple Directed Paths from $v$ to $u$ with length $\le 2$ | [§2.3.4](/monograph/rules/axioms/2.3/#2.3.4) |
| $\Phi(G)$ | Lexicographic Potential $(L_{\max}, N_{L_{\max}})$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $L_{\max}$ | Length of the longest simple cycle in $G$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $N_{L_{\max}}$ | Count of distinct cycles of length $L_{\max}$ | [§2.3.5](/monograph/rules/axioms/2.3/#2.3.5) |
| $C, C_k$ | A Simple Directed Cycle (of length $k$) | [§2.4.1](/monograph/rules/axioms/2.4/#2.4.1) |
| $uRv$ | Mediated influence from $u$ to $v$ via a strictly increasing simple directed path | [§2.6.2](/monograph/rules/axioms/2.6/#2.6.2) |
| $R_\le$ | Mediated influence under nondecreasing path timestamps | [§2.6.3](/monograph/rules/axioms/2.6/#2.6.3) |
| $G_{\mathrm{space}}, G_{\mathrm{event}}$ | Oriented spatial state graph and chronological event order graph | [§2.6.6](/monograph/rules/axioms/2.6/#2.6.6) |
| $\prec$ | Strict event-precedence relation on $G_{\mathrm{event}}$ | [§2.6.6](/monograph/rules/axioms/2.6/#2.6.6) |
| $\neg$ | Logical negation | [§2.7.1](/monograph/rules/axioms/2.7/#2.7.1) |
| $R^+$ | Strict partial order transitive closure of $R$ | [§2.7.1](/monograph/rules/axioms/2.7/#2.7.1) |
| $D_G(C)$ | Ambient graph diameter of the perimeter's vertices | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $W_{\mathrm{repair}}$ | Thermodynamic lower-bound work cost for distributed cycle repair | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $\epsilon_{\mathrm{hop}}$ | Minimum energy cost per coordination hop | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $b$ | Minimum number of irreversibly erased bits in cycle repair | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $T_{\mathrm{bath}}$ | Landauer thermal bath temperature | [§2.7.12](/monograph/rules/axioms/2.7/#2.7.12) |
| $r_{\mathrm{obs}}$ | Local observation radius of rooted graph neighborhoods | [§2.7.3](/monograph/rules/axioms/2.7/#2.7.3) |
| $B_C(0, r_{\mathrm{obs}})$ | Rooted ball of radius $r_{\mathrm{obs}}$ around vertex $0$ in $C$ | [§2.7.3.1](/monograph/rules/axioms/2.7/#2.7.3.1) |
| $L_{\mathrm{cut}}$ | Logarithmic cutoff depth for bounded reverse-witness search | [§2.7.4](/monograph/rules/axioms/2.7/#2.7.4) |
| $p$ | Conditional edge timestamp-comparison bound ($0 < p < 1/4$) | [§2.7.4](/monograph/rules/axioms/2.7/#2.7.4) |
| $q$ | Conditional reverse-path branching factor ($q = 2p$) | [§2.7.4.1](/monograph/rules/axioms/2.7/#2.7.4.1) |
| $\Omega_{\mathrm{occ}}$ | Set of immutable edge creation occurrences | [§2.7.5](/monograph/rules/axioms/2.7/#2.7.5) |
| $r$ | The Root Vertex ($d_{\mathrm{in}}(r)=0$) | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $d(v)$ | Logical Depth of vertex $v$ from root | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $\pi(v)$ | Parity of vertex $v$ ($d(v) \pmod 2$) | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $V_{even}, V_{odd}$ | Vertex partitions based on depth parity | [§3.1.2](/monograph/rules/architecture/3.1/#3.1.2) |
| $G_0$ | The Initial State (Vacuum) at $t_L=0$ | [§3.1.3](/monograph/rules/architecture/3.1/#3.1.3) |
| $V_0, E_0$ | Vertex and Edge sets of the Initial State | [§3.1.3](/monograph/rules/architecture/3.1/#3.1.3) |
| $\operatorname{Aut}(G)$ | Automorphism group of graph $G$ | [§3.1.8.2](/monograph/rules/architecture/3.1/#3.1.8.2) |
| $k_{\mathrm{deg}}$ | Internal coordination number (Regular Bethe Fragment) | [§3.2.1](/monograph/rules/architecture/3.2/#3.2.1) |
| $\mathcal{O}(G; \lambda)$ | Structural Optimality Score | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $\lambda$ | Weighting parameter for optimality score | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $H_S(G)$ | Shannon entropy of the orbit size distribution | [§3.2.10](/monograph/rules/architecture/3.2/#3.2.10) |
| $\mathcal{A}$ | Annotation structure $(a_V, a_E)$ | [§3.3.1](/monograph/rules/architecture/3.3/#3.3.1) |
| $\varphi$ | An automorphism mapping | [§3.3.1](/monograph/rules/architecture/3.3/#3.3.1) |
| $\mathcal{S}(G)$ | Set of eligible candidate rewrite sites | [§3.3.2](/monograph/rules/architecture/3.3/#3.3.2) |
| $\mathcal{S}_{\text{sites}}(G)$ | Equivariant candidate rewrite site set | [§3.3.4](/monograph/rules/architecture/3.3/#3.3.4) |
| $s_{\mathrm{add}}$ | Addition stress score of a candidate 2-path site | [§3.4.7.1](/monograph/rules/architecture/3.4/#3.4.7.1) |
| $\mathcal{H}$ | Configuration Hilbert Space $(\mathbb{C}^2)^{\otimes K}$ | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $F$ | Fixed forbidden-pair locality mask | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\mathcal{C}_F$ | QECC codespace for forbidden-pair mask $F$ (abbreviated $\mathcal{C}$ when $F$ is fixed) | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Pi_{\mathrm{cycle}}(u,v)$ | Hard Constraint Projector excluding reciprocal 2-cycles | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Pi_{\mathrm{local}}(u,v)$ | Hard Constraint Projector enforcing locality mask $F$ | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $Z_{uv}$ | Pauli-Z operator on edge qubit (Check) | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $K_{uv}$ | Individual edge occupancy readout | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $S_1, S_2, S_3$ | Triplet pair-product diagnostic checks | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $V = Z_{uv}Z_{vw}Z_{wu}$ | Three-qubit triplet volume readout resolving pair-check degeneracy | [§3.5.1](/monograph/rules/architecture/3.5/#3.5.1) |
| $\Omega_F$ | Set of labeled adjacency configurations satisfying hard projections | [§3.5.2](/monograph/rules/architecture/3.5/#3.5.2) |
| $X_{uv}$ | Pauli-X operator on edge qubit (Action) | [§3.5.3.4](/monograph/rules/architecture/3.5/#3.5.3.4) |
| $\Pi_{\mathrm{order}}$ | Non-linear triad order projector annihilating closed 3-cycles | [§3.5.5.3](/monograph/rules/architecture/3.5/#3.5.5.3) |
| $\mathbf{Caus}_t$ | Internal Causal Category (Path Category) | [§4.1.1](/monograph/rules/dynamics/4.1/#4.1.1) |
| $\mathbf{Hist}$ | Global Historical Category (Embeddings) | [§4.1.2](/monograph/rules/dynamics/4.1/#4.1.2) |
| $\mathbf{AnnCG}$ | Category of Annotated Causal Graphs | [§4.3.1](/monograph/rules/dynamics/4.3/#4.3.1) |
| $s_X$ | Freshly computed syndrome map ($\sigma_{G_X}$) | [§4.3.1](/monograph/rules/dynamics/4.3/#4.3.1) |
| $R_T$ | Awareness Endofunctor | [§4.3.2](/monograph/rules/dynamics/4.3/#4.3.2) |
| $\epsilon$ | Counit (Context Extraction) | [§4.3.3](/monograph/rules/dynamics/4.3/#4.3.3) |
| $\delta$ | Comultiplication (Meta-Check) | [§4.3.4](/monograph/rules/dynamics/4.3/#4.3.4) |
| $\beta_c$ | Base-Conversion Modulus ($\ln 2$, relating bits to nats) | [§4.4.2](/monograph/rules/dynamics/4.4/#4.4.2) |
| $\Delta S_{\mathrm{close}}$ | Entropy of Closure ($\ln 2$) | [§4.4.3](/monograph/rules/dynamics/4.4/#4.4.3) |
| $\varepsilon_0$ | Microscopic Channel Self-Energy ($\frac{\ln 2}{3} \approx 0.231049$) | [§4.4.4](/monograph/rules/dynamics/4.4/#4.4.4) |
| $\Lambda_0$ | Simplicial Permittivity / Cosmological Vacuum Drive ($2^{-6} = 0.015625$) | [§4.4.5](/monograph/rules/dynamics/4.4/#4.4.5) |
| $\lambda_0$ | Catalytic Defect Relaxation Generator ($e-1 \approx 1.718282$) | [§4.4.6.1](/monograph/rules/dynamics/4.4/#4.4.6.1) |
| $\mu_0$ | Modular S-Duality Friction Coefficient ($1/\sqrt{2\pi} \approx 0.398942$) | [§4.4.7](/monograph/rules/dynamics/4.4/#4.4.7) |
| $\mathcal{R}$ | Universal Constructor (Rewrite Rule) | [§4.5.1](/monograph/rules/dynamics/4.5/#4.5.1) |
| $\tau_{\mathrm{homeo}}$ | Operational Homeostatic Stopping Time | [§4.5.1.1](/monograph/rules/dynamics/4.5/#4.5.1.1) |
| $\chi_{\mathrm{add}}(s_a), \chi_{\mathrm{del}}(s_c)$ | Mode-separated Catalytic Tension Factors | [§4.5.2](/monograph/rules/dynamics/4.5/#4.5.2) |
| $P_{\mathrm{acc}}$ | Addition Proposal Probability | [§4.5.3](/monograph/rules/dynamics/4.5/#4.5.3) |
| $P_{\mathrm{del}}$ | Deletion Proposal Probability | [§4.5.4](/monograph/rules/dynamics/4.5/#4.5.4) |
| $\mathbb{P}_{\text{acc,thermo}}$ | Base Thermodynamic Acceptance Probability (Addition) | [§4.5.6](/monograph/rules/dynamics/4.5/#4.5.6) |
| $T_c$ | Auxiliary energy-scale normalization ($\ln 2$) | [§4.5.6.1](/monograph/rules/dynamics/4.5/#4.5.6.1) |
| $\mathbb{P}_{\text{del,thermo}}$ | Base Thermodynamic Deletion Probability | [§4.5.7](/monograph/rules/dynamics/4.5/#4.5.7) |
| $\mathcal{U}(G, \xi)$ | Four-stage Evolution Operator on snapshot $G$ and realization $\xi$ | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $\mathcal{A}(G)$ | Enumerated legal 2-path addition sites | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $s_G(v)$ | Directed 3-cycle incidence count at vertex $v$ | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $p_a, q_c$ | Mode-separated addition and triangle-deletion trial probabilities | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $B_{\mathrm{filt}}$ | Reciprocal-filtered accepted addition edge set | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $D$ | Aggregated deleted edge set excised after merge | [§4.6.1](/monograph/rules/dynamics/4.6/#4.6.1) |
| $\Pr(\xi \mid G), K(G, G')$ | Realization probability law and Markov graph transition kernel | [§4.6.3](/monograph/rules/dynamics/4.6/#4.6.3) |
| $D_{\mathrm{KL}}(p \parallel q)$ | Finite Kullback-Leibler relative entropy | [§4.6.4](/monograph/rules/dynamics/4.6/#4.6.4) |
| $H_{\max}(t)$ | Maximum active edge causal height at logical tick $t$ | [§4.6.7.1](/monograph/rules/dynamics/4.6/#4.6.7.1) |
| $\nu$ | Unique quasi-stationary distribution (normalized left Perron eigenvector) | [§4.7.2](/monograph/rules/dynamics/4.7/#4.7.2) |
| $\Omega_N$ | Cardinality of configuration space on $N$ vertices | [§5.1.1](/monograph/rules/equilibrium/5.1/#5.1.1) |
| $c$ | Limiting specific entropy per vertex | [§5.1.5](/monograph/rules/equilibrium/5.1/#5.1.5) |
| $\operatorname{TC}(P)$ | Total correlation of the block law | [§5.1.2](/monograph/rules/equilibrium/5.1/#5.1.2) |
| $I(X;Y)$ | Mutual information between disjoint blocks | [§5.1.4.1](/monograph/rules/equilibrium/5.1/#5.1.4.1) |
| $N_3$ | Population of 3-cycles (Geometric Quanta) | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $\rho$ | Normalized 3-cycle density ($N_3/N$) | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $C(\rho)$ | Mean-field 3-cycle creation rate | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $D_0(\rho)$ | Undamped mean-field 3-cycle deletion rate | [§5.2.1](/monograph/rules/equilibrium/5.2/#5.2.1) |
| $\mu$ | Geometric friction coefficient ($1/\sqrt{2\pi}$) | [§5.2.5.1](/monograph/rules/equilibrium/5.2/#5.2.5.1) |
| $D(\rho)$ | Steric-damped mean-field 3-cycle deletion rate | [§5.2.6](/monograph/rules/equilibrium/5.2/#5.2.6) |
| $\lambda_{\text{cat}}$ | Effective catalytic parameter in the viability protocol | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $p_{\mathrm{surv}}$ | Ensemble survival probability (to horizon $T$ or stopping rule $\tau_{\mathrm{homeo}}$) | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $\tau_K$ | Generalized $K$-tick persistence stopping time ($\tau_1 \equiv \tau_{\mathrm{homeo}}$) | [§5.3.4.3](/monograph/rules/equilibrium/5.3/#5.3.4.3) |
| $F_{\mathrm{QSD}}$ | Normalized quasi-stationary flux imbalance | [§5.3.1](/monograph/rules/equilibrium/5.3/#5.3.1) |
| $\delta_\mu$ | Perturbation half-width in friction sweeps | [§5.3.2](/monograph/rules/equilibrium/5.3/#5.3.2) |
| $\rho_c$ | Critical viability threshold density | [§5.3.4](/monograph/rules/equilibrium/5.3/#5.3.4) |
| $\rho^*$ | Driven steady-state 3-cycle density ($\approx 0.037061$) | [§5.4.1](/monograph/rules/equilibrium/5.4/#5.4.1) |
| $F(\rho)$ | Net 3-cycle flux ($C(\rho) - D_0(\rho)$) | [§5.4.3.1](/monograph/rules/equilibrium/5.4/#5.4.3.1) |
| $J$ | Jacobian eigenvalue ($F'(\rho^*) < 0$) | [§5.4.3.1](/monograph/rules/equilibrium/5.4/#5.4.3.1) |
| $\bar{d}_{G_t}(u,v)$ | Undirected shortest-path metric | [§5.5.2](/monograph/rules/equilibrium/5.5/#5.5.2) |
| $M_v$ | Local vertex degree count | [§5.5.3](/monograph/rules/equilibrium/5.5/#5.5.3) |
| $C_1$ | Uniform Ollivier-Ricci curvature magnitude bound ($\lvert K(u,v)\rvert \le C_1$) | [§5.5.6](/monograph/rules/equilibrium/5.5/#5.5.6) |
| $W_1(\mu_u,\mu_v)$ | Wasserstein-1 distance between local neighborhoods | [§5.5.6.1](/monograph/rules/equilibrium/5.5/#5.5.6.1) |
| $A$ | Exponential covariance decay prefactor | [§5.5.7](/monograph/rules/equilibrium/5.5/#5.5.7) |
| $L$ | Minimum simple cycle length scale | [§5.5.8](/monograph/rules/equilibrium/5.5/#5.5.8) |
| $B_m(x)$ | Volume of geodesic ball of radius $m$ centered at $x$ | [§5.5.9](/monograph/rules/equilibrium/5.5/#5.5.9) |
| $d_c$ | Upper critical dimension ($d_c=4$) | [§5.5.9.3](/monograph/rules/equilibrium/5.5/#5.5.9.3) |
| $\xi$ | Localized excitation (subgraph of $G_t^*$) | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $\mathcal{S}_{\mathrm{rew}}$ | Sequence of rewrite operations | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $V_\xi(t)$ | Jones Polynomial of subgraph $\xi$ | [§6.1.1](/monograph/players/fermions/6.1/#6.1.1) |
| $G_t^*$ | Geometric vacuum at homeostatic fixed point | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\rho(\xi)$ | Local 3-cycle density of excitation | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\mathcal{C}$ | QECC Codespace (Protected subspace) | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $w(\xi)$ | Writhe of the configuration | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $L_{ij}$ | Pairwise Linking Number | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $\sigma$ | Syndrome value ($\pm 1$) | [§6.1.2](/monograph/players/fermions/6.1/#6.1.2) |
| $J_{in}, J_{out}$ | Topological Fluxes (Creation/Deletion) | [§6.1.4.1](/monograph/players/fermions/6.1/#6.1.4.1) |
| $\rho_{\mathrm{core}}$ | Knot core threshold density ($= 0.082000$) | [§6.1.4.2](/monograph/players/fermions/6.1/#6.1.4.2) |
| $\mathcal{I}_{\mathrm{top}}$ | Generic topological invariant | [§6.1.5](/monograph/players/fermions/6.1/#6.1.5) |
| $\beta_3$ | Tripartite braid on $3$ ribbons | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $B_3$ | Braid Group on $3$ strands | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $b_1, b_2$ | Braid group generators ($B_3$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $\mathfrak{su}(3)$ | Special Unitary Lie Algebra ($SU(3)$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $K_{\text{geom}}$ | Geometric stabilizer operator ($ZZZ$) | [§6.2.1](/monograph/players/fermions/6.2/#6.2.1) |
| $B_n$ | Artin braid group on $n$ strands | [§6.2.5.1](/monograph/players/fermions/6.2/#6.2.5.1) |
| $C[\beta]$ | Minimal Crossing Number | [§6.3.1](/monograph/players/fermions/6.3/#6.3.1) |
| $C_C$ | Crossing Complexity | [§6.3.1](/monograph/players/fermions/6.3/#6.3.1) |
| $C_T$ | Torsional Complexity | [§6.3.2](/monograph/players/fermions/6.3/#6.3.2) |
| $k_{writhe}$ | Mass-Writhe coupling constant | [§6.3.3](/monograph/players/fermions/6.3/#6.3.3) |
| $k_c$ | Crossing proportionality constant | [§6.3.4](/monograph/players/fermions/6.3/#6.3.4) |
| $k_t$ | Torsional proportionality constant | [§6.3.7](/monograph/players/fermions/6.3/#6.3.7) |
| $\mathcal{K}$ | Prime knot configuration | [§6.4.1](/monograph/players/fermions/6.4/#6.4.1) |
| $\Xi$ | Set of all localized excitations | [§6.4.5](/monograph/players/fermions/6.4/#6.4.5) |
| $L_S$ | Rung parity product (spin diagnostic) | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $Z_{e_i}$ | Pauli-Z operator on rung edge $e_i$ | [§7.1.1](/monograph/players/topology/7.1/#7.1.1) |
| $\hat{P}_{12}$ | Particle Exchange Operator | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $s$ | Spin quantum number ($1/2$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\phi$ | Topological phase factor ($-1$) | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\Pi_{joint}$ | Joint spin projector | [§7.1.2](/monograph/players/topology/7.1/#7.1.2) |
| $\hat{\mathcal{T}}$ | Unitary Twist Operator | [§7.1.3](/monograph/players/topology/7.1/#7.1.3) |
| $P_\lambda$ | Single-ribbon parity projector ($\lambda \in \{\pm 1\}$) | [§7.1.3.1](/monograph/players/topology/7.1/#7.1.3.1) |
| $P_{\lambda_1\lambda_2}$ | Two-particle joint parity projector | [§7.1.5](/monograph/players/topology/7.1/#7.1.5) |
| $\Pi_{\text{cycle}}$ | Hard Constraint Projector (2-Cycle) | [§7.2.1](/monograph/players/topology/7.2/#7.2.1) |
| $\lvert\psi_{\mathrm{violation}}\rangle$ | State of dual fermion occupancy (Forbidden) | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q_{uv}, P_{uv}$ | Forbidden reciprocal-pair projector and orthogonal complement | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $\Pi_{\mathcal C}$ | Orthogonal projector onto physical codespace $\mathcal C$ | [§7.2.4](/monograph/players/topology/7.2/#7.2.4) |
| $Q$ | Electric Charge Operator | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\boldsymbol w$ | Integer ribbon-writhe label vector in $\mathbb Z^3$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $\widehat W_i$ | Signed integer writhe operator on ribbon $i$ | [§7.3.1](/monograph/players/topology/7.3/#7.3.1) |
| $P_i(\boldsymbol w)$ | Integer-label ribbon parity diagnostic | [§7.3.2](/monograph/players/topology/7.3/#7.3.2) |
| $W(\boldsymbol w)$ | Total integer writhe functional ($w_1+w_2+w_3$) | [§7.3.4.1](/monograph/players/topology/7.3/#7.3.4.1) |
| $Q(\boldsymbol w)$ | Normalized charge evaluation on writhe label $\boldsymbol w$ | [§7.3.6.1](/monograph/players/topology/7.3/#7.3.6.1) |
| $C(\boldsymbol{w})$ | Topological Complexity (Sum of absolute writhes) | [§7.3.8.1](/monograph/players/topology/7.3/#7.3.8.1) |
| $Q_d, Q_u$ | Charge of down quark ($-1/3$), up quark ($+2/3$) | [§7.3.9.1](/monograph/players/topology/7.3/#7.3.9.1) |
| $k$ | Charge normalization constant ($1/3$) | [§7.3.10](/monograph/players/topology/7.3/#7.3.10) |
| $Y$ | Hypercharge | [§7.3.10.3](/monograph/players/topology/7.3/#7.3.10.3) |
| $m$ | Topological Mass (Informational Inertia) | [§7.4.1](/monograph/players/topology/7.4/#7.4.1) |
| $\kappa_m$ | Modeled mass per quantum ($\approx 0.170$ MeV) | [§7.4.2](/monograph/players/topology/7.4/#7.4.2) |
| $U(\beta)$ | Internal Energy of fixed braid configuration $\beta$ | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $S(\beta)$ | Configurational Entropy of restricted braid sector ($0$) | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $\epsilon_{geo}$ | Geometric Self-Energy | [§7.4.3.1](/monograph/players/topology/7.4/#7.4.3.1) |
| $k_{\text{share}}$ | Geometric Sharing Integer ($1$) | [§7.4.5](/monograph/players/topology/7.4/#7.4.5) |
| $U(t)$ | Admitted one-parameter unitary evolution | [§8.1.1](/monograph/players/braids/8.1/#8.1.1) |
| $\mathcal{R}_i$ | Invertible encoded braid-exchange rewrite | [§8.1.2](/monograph/players/braids/8.1/#8.1.2) |
| $\sigma_i$ | Braid Group Generator (swap ribbons $i, i+1$) | [§8.1.2](/monograph/players/braids/8.1/#8.1.2) |
| $H_a$ | Hermitian generators of admitted unitary controls | [§8.1.5](/monograph/players/braids/8.1/#8.1.5) |
| $X_k, Z_k, F_{pq}, S_{pq}$ | Adjacent matrix generators and off-diagonal directions | [§8.2.1](/monograph/players/braids/8.2/#8.2.1) |
| $H_p$ | Normalized independent diagonal basis direction ($i(E_{pp}-E_{nn})$) | [§8.2.5.1](/monograph/players/braids/8.2/#8.2.5.1) |
| $X_1, X_2, Z_1, Z_2$ | Adjacent tripartite generator seed on three-state basis | [§8.3.1](/monograph/players/braids/8.3/#8.3.1) |
| $\mathcal{R}_W$ | Flavor-Changing Rewrite Process (Weak) | [§8.4.1](/monograph/players/braids/8.4/#8.4.1) |
| $\chi$ | Chiral Invariant (Sign of timestamp difference) | [§8.4.1](/monograph/players/braids/8.4/#8.4.1) |
| $P_L$ | Left-Handed Chiral Projector | [§8.4.6](/monograph/players/braids/8.4/#8.4.6) |
| $\gamma^5$ | Chirality Operator | [§8.4.6](/monograph/players/braids/8.4/#8.4.6) |
| $J_L^{\mu a}$ | Left-handed weak current | [§8.4.8](/monograph/players/braids/8.4/#8.4.8) |
| $\theta_W$ | Electroweak mixing angle (Weinberg angle) | [§8.5.1](/monograph/players/braids/8.5/#8.5.1) |
| $p_3, p_4$ | Probabilities of 3-cycle and 4-cycle rewrites | [§8.5.1](/monograph/players/braids/8.5/#8.5.1) |
| $\sin^2\theta_W^{(0)}$ | Isolated doublet rewrite baseline ($=0.25$) | [§8.5.5](/monograph/players/braids/8.5/#8.5.5) |
| $g$ | SU(2) Gauge Coupling Constant | [§8.6.1](/monograph/players/braids/8.6/#8.6.1) |
| $\alpha_{\text{topo}}$ | Assigned dimensionless channel weight ($\ln 2 / 4$) | [§8.6.1](/monograph/players/braids/8.6/#8.6.1) |
| $\lambda^a$ | Traceless Hermitian fundamental matrix basis ($\operatorname{Tr}(\lambda^a\lambda^b)=2\delta^{ab}$) | [§8.6.3](/monograph/players/braids/8.6/#8.6.3) |
| $M$ | Assigned channel count ($M=3$ or $7$) | [§8.6.6](/monograph/players/braids/8.6/#8.6.6) |
| $v$ | Higgs Vacuum Expectation Value (VEV) | [§8.7.1](/monograph/players/braids/8.7/#8.7.1) |
| $m_W, m_Z$ | Masses of W and Z Bosons | [§8.7.3](/monograph/players/braids/8.7/#8.7.3) |
| $y_f$ | Yukawa Coupling for fermion $f$ | [§8.7.5](/monograph/players/braids/8.7/#8.7.5) |
| $N_{\text{scale}}$ | Vacuum Characteristic Quantum Supply | [§8.7.5](/monograph/players/braids/8.7/#8.7.5) |
| $G_{GUT}$ | Candidate Grand Unified Theory group | [§9.1.2](/monograph/players/unification/9.1/#9.1.2) |
| $\operatorname{rank} G_{GUT}$ | Rank of the candidate unified Lie group | [§9.1.2.1](/monograph/players/unification/9.1/#9.1.2.1) |
| $\mathcal{A}(X)$ | Combined cubic anomaly trace on $\mathbf{\bar{5}}\oplus\mathbf{10}$ | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\mathbf{\bar{5}}, \mathbf{10}$ | SU(5) Representations | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $\sin^2\theta_W$ | Grand Unified $SU(5)$ boundary value ($=3/8$) | [§9.1.5](/monograph/players/unification/9.1/#9.1.5) |
| $R_1, R_2, R_3, R_4, R_5$ | Five constituent ribbons of the Penta-Ribbon | [§9.2.1](/monograph/players/unification/9.2/#9.2.1) |
| $W, P_5$ | Candidate graph encoding and selected-sector projector | [§9.2.2](/monograph/players/unification/9.2/#9.2.2) |
| $\widehat X_k, \widehat Z_k$ | Admitted encoded exchange and imbalance controls | [§9.2.3](/monograph/players/unification/9.2/#9.2.3) |
| $V(C)$ | Topological complexity potential landscape | [§9.3.1](/monograph/players/unification/9.3/#9.3.1) |
| $\Delta C$ | Complexity gap (Barrier height) | [§9.3.4.1](/monograph/players/unification/9.3/#9.3.4.1) |
| $\mathcal{R}_{LQ}$ | Rewrite process for leptoquarks | [§9.4.1](/monograph/players/unification/9.4/#9.4.1) |
| $\lambda_{\mathrm{LQ}}$ | Leptoquark off-diagonal block generator | [§9.4.3.1](/monograph/players/unification/9.4/#9.4.3.1) |
| $\beta_5$ | Penta-ribbon braid (Unified State) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $C_{\text{total}}$ | Total topological complexity | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $L_{CW}$ | Registered cross-sector ribbon pair count ($\binom{5}{2}-\binom{3}{2}-\binom{2}{2}=6$) | [§9.4.4.1](/monograph/players/unification/9.4/#9.4.4.1) |
| $\tau_p$ | Partial lifetime for the stated proton decay channel | [§9.5.2.2](/monograph/players/unification/9.5/#9.5.2.2) |
| $S_{inst}$ | Dimensionless instanton rate action | [§9.5.4](/monograph/players/unification/9.5/#9.5.4) |
| $\beta_+, \beta_-$ | Braid and anti-braid segments (Folded) | [§9.6.1](/monograph/players/unification/9.6/#9.6.1) |
| $m_D$ | Dirac mass term | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $M_R$ | Heavy right-handed neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $m_\nu$ | Light neutrino mass | [§9.6.2](/monograph/players/unification/9.6/#9.6.2) |
| $N_{3,\max}$ | Upper root of the dimensionless balance benchmark | [§9.6.7](/monograph/players/unification/9.6/#9.6.7) |
| $M_{\text{Pl}}$ | Planck mass | [§9.6.8](/monograph/players/unification/9.6/#9.6.8) |
| $\lvert 0_L\rangle,\lvert 1_L\rangle$ | Logical qubit basis states (Ground/Excited) | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\beta_e, \beta_{e*}$ | Selected symmetric and asymmetric logical braid labels | [§10.1.1](/monograph/players/computation/10.1/#10.1.1) |
| $\hat{T}_{ij}$ | Writhe Exchange Operator (Twist transfer) | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{H}_X$ | Hamiltonian for the Logical X transition | [§10.1.5.1](/monograph/players/computation/10.1/#10.1.5.1) |
| $\hat{C}^2_{SU(3)}$ | Quadratic Casimir Operator (Color measurement) | [§10.1.6.1](/monograph/players/computation/10.1/#10.1.6.1) |
| $S_{\text{geom}}^{(\gamma)}$ | Geometric check operator (Z-type on cycles) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{ribbon}}^{(k,p)}$ | Ribbon integrity operator (Z-type on plaquettes) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $S_{\text{vert}}^{(v)}$ | Vertex stabilizer (X-type flow check) | [§10.2.1](/monograph/players/computation/10.2/#10.2.1) |
| $\mathcal{S}$ | The Stabilizer Group | [§10.2.2](/monograph/players/computation/10.2/#10.2.2) |
| $\mathcal{C}_L$ | Logical Codespace (Protected subspace) | [§10.3.1](/monograph/players/computation/10.3/#10.3.1) |
| $d$ | Pauli code distance | [§10.3.4](/monograph/players/computation/10.3/#10.3.4) |
| $\mathcal{R}_X$ | Logical X gate rewrite process (Writhe Shuffle) | [§10.4.1](/monograph/players/computation/10.4/#10.4.1) |
| $\mathcal{R}_Z$ | Logical Z gate rewrite process (coherent color holonomy) | [§10.5.1](/monograph/players/computation/10.5/#10.5.1) |
| $\mathcal{R}_H$ | Hadamard gate rewrite process (admitted coherent drive) | [§10.6.1](/monograph/players/computation/10.6/#10.6.1) |
| $T_{local}$ | Local temperature of a graph region | [§10.6.2.1](/monograph/players/computation/10.6/#10.6.2.1) |
| $\mathcal{R}_{CZ}$ | Controlled-Z gate rewrite process (matched projector interaction) | [§10.7.1](/monograph/players/computation/10.7/#10.7.1) |
| $\sigma_{eff}$ | Effective stress syndrome | [§10.7.2.3](/monograph/players/computation/10.7/#10.7.2.3) |
| $\mathcal{R}_T$ | T-gate rewrite process (Self-Braiding) | [§10.8.1](/monograph/players/computation/10.8/#10.8.1) |
| $\mathcal{C}_{QBD}$ | Ribbon category of collared framed tangles | [§10.8.3](/monograph/players/computation/10.8/#10.8.3) |
| $\theta_X$ | Ribbon twist isomorphism (positive full framing rotation) | [§10.8.7](/monograph/players/computation/10.8/#10.8.7) |
| $\mathcal{G}_{phys}$ | Candidate physical gate set with conditional logical universality | [§10.8.8](/monograph/players/computation/10.8/#10.8.8) |
| $\hat{D}_L, B_L$ | Encoded full-twist and half-twist logical operators ($B_L^2 = \hat{D}_L$) | [§10.8.9](/monograph/players/computation/10.8/#10.8.9) |
| $d_{GH}(X,Y)$ | Gromov-Hausdorff distance | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $d_H(A,B)$ | Hausdorff distance | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $W_1(\mu_X, \mu_Y)$ | Wasserstein-1 transport metric | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $\pi$ | Transport coupling (joint measure) | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $d_{GHW}$ | Gromov-Hausdorff-Wasserstein metric | [§11.1.1](/monograph/stage/discrete/11.1/#11.1.1) |
| $\bar{d}(u,v)$ | Undirected shortest-path metric | [§11.1.2](/monograph/stage/discrete/11.1/#11.1.2) |
| $N^+(u), N^-(u)$ | Future/Past causal neighborhoods | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\alpha$ | Laziness parameter (self-mass) | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\beta$ | Neighborhood mass parameter ($(1-\alpha)/2$) | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $\mu_u$ | Lazy causal probability measure for vertex $u$ | [§11.2.1](/monograph/stage/discrete/11.2/#11.2.1) |
| $K(u,v)$ | Causal Ollivier-Ricci curvature | [§11.2.2](/monograph/stage/discrete/11.2/#11.2.2) |
| $\mathbb{I}[\cdot]$ | Indicator function | [§11.2.4.1](/monograph/stage/discrete/11.2/#11.2.4.1) |
| $H_{\text{temporal}}(\alpha, \beta)$ | Macroscopic three-sector temporal entropy | [§11.2.5.1](/monograph/stage/discrete/11.2/#11.2.5.1) |
| $h(\alpha)$ | Allocation entropy function | [§11.2.5.1](/monograph/stage/discrete/11.2/#11.2.5.1) |
| $d_{\text{dir}}$ | Directed distance function (shown insufficient) | [§11.2.6.1](/monograph/stage/discrete/11.2/#11.2.6.1) |
| $\mathcal{S}[G]$ | Discrete Einstein-Hilbert action | [§11.3.1](/monograph/stage/discrete/11.3/#11.3.1) |
| $K_0(u,v), K_1(u,v)$ | Pre- and post-nucleation causal curvatures | [§11.3.2](/monograph/stage/discrete/11.3/#11.3.2) |
| $m_w$ | Zero-cost shared mass at vertex $w$ | [§11.3.3.1](/monograph/stage/discrete/11.3/#11.3.3.1) |
| $\Delta \mathcal{S}$ | Variation in total action | [§11.3.6](/monograph/stage/discrete/11.3/#11.3.6) |
| $c_\pi$ | Mean action increment per 3-cycle | [§11.3.6](/monograph/stage/discrete/11.3/#11.3.6) |
| $\tilde{\mathcal{L}}_t$ | Consistently weighted graph Laplacian | [§12.1.1](/monograph/stage/reconstruction/12.1/#12.1.1) |
| $-\Delta_g$ | Laplace-Beltrami operator | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $\widetilde{\lambda}_{t,k}$ | Eigenvalues of $\tilde{\mathcal{L}}_t$ | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $\psi_{t,k}$ | Eigenfunctions of $\tilde{\mathcal{L}}_t$ | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $f_k$ | Continuum eigenfunctions | [§12.1.3.1](/monograph/stage/reconstruction/12.1/#12.1.3.1) |
| $p_t(x,y)$ | Heat kernel on graph/manifold | [§12.1.4](/monograph/stage/reconstruction/12.1/#12.1.4) |
| $\rho_E(x)$ | Limiting spatial edge density | [§12.1.6](/monograph/stage/reconstruction/12.1/#12.1.6) |
| $\omega_h$ | Rescaled edge measure on unit tangent bundle | [§12.1.6.1](/monograph/stage/reconstruction/12.1/#12.1.6.1) |
| $\mathcal{A}_R$ | Tensorial averaging map on edge scalars | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $\hat{n}_e$ | Unit direction vector of edge $e$ | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $B(x,R)$ | Mesoscopic ball of radius $R$ | [§12.2.1](/monograph/stage/reconstruction/12.2/#12.2.1) |
| $\widetilde{\mathcal{G}}_{ij}^{(t)}$ | Coarse-grained (averaged) Einstein tensor | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\widetilde{\mathcal{T}}_{ij}^{(t)}$ | Coarse-grained (averaged) stress-energy tensor | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\nu_t$ | Embedded common comparison measure | [§12.2.5.1](/monograph/stage/reconstruction/12.2/#12.2.5.1) |
| $\mathcal{C}_x$ | Emergent causal light cone in tangent space $T_x M$ | [§12.3.1](/monograph/stage/reconstruction/12.3/#12.3.1) |
| $D^\mu$ | Non-vanishing causal drift vector field | [§12.3.3.3](/monograph/stage/reconstruction/12.3/#12.3.3.3) |
| $\Theta_c$ | Causal aperture half-angle ($\arctan K_{\max}$) | [§12.3.4](/monograph/stage/reconstruction/12.3/#12.3.4) |
| $P^{\mu\nu}$ | Second-moment causal propagator tensor | [§12.3.5](/monograph/stage/reconstruction/12.3/#12.3.5) |
| $T_{ab}$ | Discrete stress-energy tensor | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $P_{\text{add}}(a,b)$ | Probability of edge addition | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $P_{\text{del}}(a,b)$ | Probability of edge deletion | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $J_{ab}$ | Antisymmetric discrete skew current ($T_{ab}-T_{ba}$) | [§13.1.1](/monograph/stage/dynamics/13.1/#13.1.1) |
| $\mathbb{E}[\Delta \deg(a)]$ | Expected degree change | [§13.1.3.1](/monograph/stage/dynamics/13.1/#13.1.3.1) |
| $\ell_0$ | Microscopic discreteness / Planck area element | [§13.1.5.1](/monograph/stage/dynamics/13.1/#13.1.5.1) |
| $\mathcal{G}_{ab}$ | Discrete Einstein tensor quantifying local curvature response | [§13.2.1](/monograph/stage/dynamics/13.2/#13.2.1) |
| $R_{\text{disc}}$ | Discrete scalar curvature | [§13.2.1](/monograph/stage/dynamics/13.2/#13.2.1) |
| $\kappa$ | Discrete gravitational coupling | [§13.2.5](/monograph/stage/dynamics/13.2/#13.2.5) |
| $\nabla \cdot \mathcal{G}$ | Discrete Bianchi divergence operator | [§13.3.1](/monograph/stage/dynamics/13.3/#13.3.1) |
| $N(x)$ | Lapse function (coordinate update rate) | [§14.1.1](/monograph/stage/time/14.1/#14.1.1) |
| $g_{\mu\nu}$ | Lorentzian spacetime metric tensor | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $g_{ij}$ | Spatial Riemannian metric on hypersurfaces | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $\beta^i$ | Shift vector (coordinate spatial offset) | [§14.2.1](/monograph/stage/time/14.2/#14.2.1) |
| $\phi(x)$ | Quantum field operator (operator-valued distribution) | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $U(\Lambda, a)$ | Unitary Poincaré group representation | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $P^\mu$ | Energy-momentum 4-vector generator | [§14.3.1](/monograph/stage/time/14.3/#14.3.1) |
| $G_{\mu\nu}$ | Continuum Einstein tensor | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $\Lambda$ | Cosmological constant | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $T_{\mu\nu}$ | Continuous stress-energy tensor | [§14.4.1](/monograph/stage/time/14.4/#14.4.1) |
| $S_{\text{ent}}$ | Vacuum entanglement entropy | [§14.4.2](/monograph/stage/time/14.4/#14.4.2) |
| $\delta\langle K\rangle$ | Modular Hamiltonian expectation variation | [§14.4.2](/monograph/stage/time/14.4/#14.4.2) |
| $G$ | Emergent gravitational constant | [§14.4.3](/monograph/stage/time/14.4/#14.4.3) |
| $A,B$ | Disjoint vertex sets | [§15.1.1](/monograph/stage/epr/15.1/#15.1.1) |
| $d_{\mathrm{topo}}$ | Full graph hop metric | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $d_g$ | Reconstructed bulk distance | [§15.1.2](/monograph/stage/epr/15.1/#15.1.2) |
| $S$ | CHSH expectation | [§15.2.1](/monograph/stage/epr/15.2/#15.2.1) |
| $W_1$ | Transport metric | [§15.3.4](/monograph/stage/epr/15.3/#15.3.4) |
| $N_{\mathrm{Bell}}$ | Independent cross-cut Bell-pair count | [§15.3.5](/monograph/stage/epr/15.3/#15.3.5) |
| $L(M_C)$ | Represented translation length | [§15.4.4](/monograph/stage/epr/15.4/#15.4.4) |
| $\rho_{AB}$ | Input to the boundary projection | [§15.5.1](/monograph/stage/epr/15.5/#15.5.1) |
| $\rho_{A\mid m}$ | Conditional signal state | [§15.5.4](/monograph/stage/epr/15.5/#15.5.4) |
| $z_k$ | Poincaré depth of dyadic layer | [§16.1.1](/monograph/stage/holography/16.1/#16.1.1) |
| $\chi_{\mathrm{bond}}$ | Bond dimension, written $\chi$ in tensor-network formulas | [§16.1.4](/monograph/stage/holography/16.1/#16.1.4) |
| $\rho_{\max}$ | Critical bulk density | [§16.2.1](/monograph/stage/holography/16.2/#16.2.1) |
| $N_f$ | Calibrated horizon face count | [§16.2.2](/monograph/stage/holography/16.2/#16.2.2) |
| $D[A]$ | Boundary domain of dependence | [§16.3.1](/monograph/stage/holography/16.3/#16.3.1) |
| $B$ | Boundary sampling matrix | [§16.3.4](/monograph/stage/holography/16.3/#16.3.4) |
| $\mathcal W_E(A)$ | Entanglement wedge | [§16.4.1](/monograph/stage/holography/16.4/#16.4.1) |
| $\Delta_\Phi$ | Boundary scaling dimension for the scalar $\Phi$ | [§16.5.1](/monograph/stage/holography/16.5/#16.5.1) |
| $\delta E_{ab}$ | Linearized Einstein tensor | [§16.5.5](/monograph/stage/holography/16.5/#16.5.5) |
| $E_{ab}$ | Sourced gravitational residual $F_{ab} - 8\pi G T_{ab}$ | [§16.6.1](/monograph/stage/holography/16.6-sourced/#16.6.1) |
| $B_b(U)$ | Oriented weighted slice integral $\int_{\Sigma_b}\xi_b^i u^j U_{ij}\,\mathrm{d}\mathrm{vol}_{\Sigma_b}$ | [§16.6.1](/monograph/stage/holography/16.6-sourced/#16.6.1) |
| $\alpha_{\mathrm{cut}}$ | Cut-specific sector index, written $\alpha$ in recorded-sector formulas | [§16.7.1](/monograph/stage/holography/16.7/#16.7.1) |
| $P_\alpha$ | Logical sector projection onto summand $L_\alpha \otimes R_\alpha$ | [§16.7.1](/monograph/stage/holography/16.7/#16.7.1) |
| $\mu_\alpha$ | Fixed ancillary Schmidt probability spectrum in sector $\alpha$ | [§16.7.1](/monograph/stage/holography/16.7/#16.7.1) |
| $K_A$ | Logical entropy offset operator $\sum_\alpha H(\mu_\alpha) P_\alpha$ | [§16.7.1](/monograph/stage/holography/16.7/#16.7.1) |
| $\mathcal M_A$ | Accessible logical algebra $\bigoplus_\alpha \mathcal B(L_\alpha)\otimes I_{R_\alpha}$ on side $A$ | [§16.8.1](/monograph/stage/holography/16.8/#16.8.1) |
| $\mathcal D_A$ | Sectorwise complementary recovery channel on physical system $A$ | [§16.8.1](/monograph/stage/holography/16.8/#16.8.1) |
| $\rho_{F,\alpha\alpha}$ | Diagonal sector block with finite reference $F$ | [§16.8.1](/monograph/stage/holography/16.8/#16.8.1) |
| $\Xi_g$ | Accepted event set for legal input snapshot $g$ | [§17.1.1](/monograph/stage/decoding/17.1/#17.1.1) |
| $B_{yg}$ | Branch operator mapping protected data to data-plus-history for input $g$ and successor $y$ | [§17.1.1](/monograph/stage/decoding/17.1/#17.1.1) |
| $S_{ij}$ | Shared positive-probability output support $S_i \cap S_j$ of distinct fine inputs $i, j$ | [§17.2.1](/monograph/stage/decoding/17.2/#17.2.1) |
| $\bar P$ | Grouped stochastic transition table satisfying $P\Pi = \Pi\bar P$ | [§17.3.1](/monograph/stage/decoding/17.3/#17.3.1) |
| $\mathcal M$ | Unital finite-dimensional complex matrix $\ast$-subalgebra of accessible logical observables | [§17.4.1](/monograph/stage/decoding/17.4/#17.4.1) |
| $K_b$ | Central entropy offset operator $\sum_s H(\mu_{bs}) P_{bs}$ for cut $b \in \{0, 1\}$ | [§17.5.1](/monograph/stage/decoding/17.5/#17.5.1) |
| $h_2(p)$ | Binary Shannon entropy $H(p, 1-p)$ in nats | [§17.5.1](/monograph/stage/decoding/17.5/#17.5.1) |
| $q_{\mathrm{del}}$ | Total triangle deletion probability, written $q$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $c_{\mathrm{closed}}$ | Binary triangle closure indicator, written $c$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $k_{XY}$ | Separation indicator for boundary sites $X$ and $Y$, written $k$ locally | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $N_T$ | Minimum enabled geometric lane count $k + 1 + c$ for boundary region $T$ | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $\gamma_{\mathrm{lane}}$ | Proposed geometric area per enabled lane | [§17.6.1](/monograph/stage/decoding/17.6/#17.6.1) |
| $Q_U$ | Protected relay qubit routed to $Y_3$ or $W_2$, written $Q$ locally | [§17.7.1](/monograph/stage/decoding/17.7/#17.7.1) |
| $P_{\mathrm{code}}$ | Output code image projector $VV^\dagger$ extended by reference identity | [§17.8.1](/monograph/stage/decoding/17.8/#17.8.1) |
| $e_{\mathrm{dec}}$ | Full trace-norm decoded error $\lVert \mathcal D(\sigma) - \mathcal D(\sigma_0)\rVert_1$ | [§17.8.1](/monograph/stage/decoding/17.8/#17.8.1) |
| $S_Q$ | von Neumann entropy $S(\rho_{Q_U})$ of the relay qubit after tracing the reference | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $L_{\mathrm{bit}}$ | One-bit entropy scale $\ln 2$ in nats, written $L$ locally | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $J_{\mathrm{tag}}$ | Fine graph-tag entropy $h_2(q) + q\ln 3$ at tick one, written $J$ locally | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $\eta_T$ | Region side sign ($-1$ on the $Y$ side, $+1$ on the $W$ side) | [§17.9.1](/monograph/stage/decoding/17.9/#17.9.1) |
| $\mathcal T$ | Causal-tube worldsheet mesh | [§18.1.1](/monograph/stage/worldsheets/18.1/#18.1.1) |
| $T_0$ | Worldsheet tension | [§18.1.2](/monograph/stage/worldsheets/18.1/#18.1.2) |
| $w_{\mathrm{wind}}$ | Winding number, written $w$ in compact-circle formulas | [§18.2.1](/monograph/stage/worldsheets/18.2/#18.2.1) |
| $\beta_H$ | Thermal instability threshold | [§18.2.5](/monograph/stage/worldsheets/18.2/#18.2.5) |
| $\Gamma_{\mathrm{int}}$ | Internal momentum lattice | [§18.4.1](/monograph/stage/worldsheets/18.4/#18.4.1) |
| $Y_{\mathrm{SM}}$ | Hypercharge generator | [§18.5.3.1](/monograph/stage/worldsheets/18.5/#18.5.3.1) |
| $k, b$ | Root coordination number ($k=3$) and internal branching factor ($b=2$) | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $\rho_3$ | Directed 3-cycle intensive density in pre-geometric vacuum ($=0$) | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $d_S, d_H$ | Spectral and Hausdorff dimensions of emergent spatial slice ($1 \to 4$) | [§19.1.1](/monograph/output/inflation/19.1/#19.1.1) |
| $P_{\text{alignment}}$ | Directed out-degree slot alignment probability ($=2^{-6}=0.015625$) | [§19.1.3](/monograph/output/inflation/19.1/#19.1.3) |
| $N_{\text{active-precursors}}$ | Active directed 2-path precursor abundance ($=2N$) | [§19.1.4](/monograph/output/inflation/19.1/#19.1.4) |
| $\mathcal{P}$ | Topological parity projection operator breaking bipartite stasis | [§19.1.5](/monograph/output/inflation/19.1/#19.1.5) |
| $J_{\text{in}}$ | Spontaneous loop nucleation current ($=N/32$) | [§19.1.7](/monograph/output/inflation/19.1/#19.1.7) |
| $N_3(t)$ | Directed 3-cycle count (emergent macroscopic spatial 3-volume) | [§19.2.1](/monograph/output/inflation/19.2/#19.2.1) |
| $a(t)$ | Emergent cosmic scale factor ($a(t) \propto N_3(t)^{1/3}$) | [§19.2.1](/monograph/output/inflation/19.2/#19.2.1) |
| $H(t)$ | Emergent Hubble expansion parameter ($H(t) \equiv \dot{a}(t)/a(t)$) | [§19.2.2](/monograph/output/inflation/19.2/#19.2.2) |
| $d(u,v)$ | Reconstructed physical distance between graph vertices | [§19.2.3](/monograph/output/inflation/19.2/#19.2.3) |
| $L(t)$ | Macroscopic hypersurface geodesic separation | [§19.2.4](/monograph/output/inflation/19.2/#19.2.4) |
| $\rho(t)$ | Intensive 3-cycle density ($N_3(t)/\lvert V(t) \rvert$) | [§19.3.1](/monograph/output/inflation/19.3/#19.3.1) |
| $\rho_0$ | Frictionless cycle growth threshold density ($> 1/18 \approx 0.0556$) | [§19.3.2](/monograph/output/inflation/19.3/#19.3.2) |
| $B(v, R)$ | Topological ball of radius $R$ at vertex $v$ | [§19.3.4](/monograph/output/inflation/19.3/#19.3.4) |
| $\Delta_{G_n}$ | Discrete graph Laplacian converging to manifold Laplacian $\Delta_g$ | [§19.3.6](/monograph/output/inflation/19.3/#19.3.6) |
| $\varepsilon$ | First inflationary slow-roll parameter ($-\dot{H}/H^2 \approx 0.0125$) | [§19.4.1](/monograph/output/inflation/19.4/#19.4.1) |
| $\eta(\rho)$ | Second inflationary slow-roll parameter ($-\alpha_{\mathrm{sr}} F'(\rho)/H(\rho) \approx 0.0050$) | [§19.4.4](/monograph/output/inflation/19.4/#19.4.4) |
| $n_s$ | Primordial scalar spectral index ($= 1 - 2\varepsilon - 2\eta \approx 0.965$) | [§19.4.1](/monograph/output/inflation/19.4/#19.4.1) |
| $P_{\mathcal{R}}(k)$ | Primordial curvature perturbation power spectrum amplitude at horizon exit | [§19.4.1](/monograph/output/inflation/19.4/#19.4.1) |
| $D_{\text{noise}}(\rho)$ | Steric-damped stochastic update noise diffusion coefficient | [§19.4.3.1](/monograph/output/inflation/19.4/#19.4.3.1) |
| $\sigma_0^2$ | Bare quantum rewrite fluctuation amplitude | [§19.4.3.1](/monograph/output/inflation/19.4/#19.4.3.1) |
| $\Omega_k(t)$ | Macroscopic spatial curvature density parameter ($\Omega_k(t) = \Omega_{k,0} e^{Jt}$) | [§19.5.1](/monograph/output/inflation/19.5/#19.5.1) |
| $G_{uv}(s)$ | Relational causal propagator resolvent ($\propto 2^{-d(u,v)}$) | [§19.5.5](/monograph/output/inflation/19.5/#19.5.5) |
| $T_{\text{rh}}$ | Primordial reheating temperature generated by topological defect annihilation ($\approx 1.2 \times 10^{15}\text{ GeV}$) | [§20.1.1](/monograph/output/nucleosynthesis/20.1/#20.1.1) |
| $\eta_{fr}$ | Golden-ratio reheating energy conversion efficiency ($\phi^{-1} \approx 0.618034$) | [§20.1.1](/monograph/output/nucleosynthesis/20.1/#20.1.1) |
| $C_{relax}$ | Steric density relaxation rate constant ($9\mu e^{-6\mu\rho^*} \approx 8.2706\text{ s}^{-1}$) | [§20.1.2.1](/monograph/output/nucleosynthesis/20.1/#20.1.2.1) |
| $R_N(t)$ | Volumetric topological defect nucleation rate ($\Gamma_{RH}(\rho(t)-\rho^*)^2$) | [§20.1.3](/monograph/output/nucleosynthesis/20.1/#20.1.3) |
| $\Gamma_{RH}$ | Topological defect nucleation rate coefficient ($\approx 8.2706 \times 10^{16}\text{ s}^{-1}$) | [§20.1.3](/monograph/output/nucleosynthesis/20.1/#20.1.3) |
| $P(C)$ | Boltzmann creation probability for braid defect of crossing complexity $C$ | [§20.1.4](/monograph/output/nucleosynthesis/20.1/#20.1.4) |
| $Y_{B-L}$ | Primordial lepton-minus-baryon asymmetry yield prior to sphaleron redistribution | [§20.2.1](/monograph/output/nucleosynthesis/20.2/#20.2.1) |
| $w_{top}$ | Signed topological braid writhe winding integer ($w_{top} \in \mathbb{Z}$) | [§20.2.2](/monograph/output/nucleosynthesis/20.2/#20.2.2) |
| $\epsilon_{CP}$ | Majorana defect decay CP-violation asymmetry parameter ($\approx 2.429 \times 10^{-6}$) | [§20.2.3](/monograph/output/nucleosynthesis/20.2/#20.2.3) |
| $C_{sph}$ | Electroweak sphaleron $B/(B-L)$ chemical conversion factor ($=28/79 \approx 0.3544$) | [§20.2.4](/monograph/output/nucleosynthesis/20.2/#20.2.4) |
| $W_{twist}(u)$ | Total crossing writhe invariant of valence quark braid ($W_{twist}(u)=+2, W_{twist}(d)=-1$) | [§20.3.1](/monograph/output/nucleosynthesis/20.3/#20.3.1) |
| $N_{shared}$ | Constructive shared boundary cycle count between parallel quark twists | [§20.3.1](/monograph/output/nucleosynthesis/20.3/#20.3.1) |
| $\Delta m_{np}$ | Neutron-proton rest mass difference ($= 1.2930\text{ MeV}$) | [§20.3.2](/monograph/output/nucleosynthesis/20.3/#20.3.2) |
| $\kappa_{\text{top}}$ | Topological mass splitting energy scale ($= 0.6843\text{ MeV}$) | [§20.3.2](/monograph/output/nucleosynthesis/20.3/#20.3.2) |
| $\Delta m_{\text{top}}$ | Topological mass defect contribution ($=+2.0530\text{ MeV}$) | [§20.3.2](/monograph/output/nucleosynthesis/20.3/#20.3.2) |
| $\Delta m_{\text{EM}}$ | Hadronic electromagnetic Coulomb self-energy contribution ($-0.7600\text{ MeV}$) | [§20.3.2](/monograph/output/nucleosynthesis/20.3/#20.3.2) |
| $C_{uud}$ | Effective composite crossing complexity of the proton ($=1$) | [§20.3.3](/monograph/output/nucleosynthesis/20.3/#20.3.3) |
| $Y_p$ | Primordial Helium-4 mass fraction abundance ($\approx 0.248$) | [§20.4.1](/monograph/output/nucleosynthesis/20.4/#20.4.1) |
| $\tau_n$ | Free neutron decay lifetime ($= 879.4\text{ s}$) | [§20.4.1](/monograph/output/nucleosynthesis/20.4/#20.4.1) |
| $T_f$ | Weak interaction freeze-out temperature ($\approx 0.8135\text{ MeV}$) | [§20.4.2](/monograph/output/nucleosynthesis/20.4/#20.4.2) |
| $(n_n/n_p)_0$ | Primordial neutron-to-proton freeze-out ratio ($\approx 0.2040$) | [§20.4.3](/monograph/output/nucleosynthesis/20.4/#20.4.3) |
| $X_n(0)$ | Initial freeze-out free neutron fractional abundance ($\approx 0.1695$) | [§20.4.3.1](/monograph/output/nucleosynthesis/20.4/#20.4.3.1) |
| $B_d$ | Deuteron nuclear binding energy ($= 2.2246\text{ MeV}$) | [§20.4.4](/monograph/output/nucleosynthesis/20.4/#20.4.4) |
| $T_{BBN}$ | Deuterium bottleneck breakthrough temperature ($\approx 0.0767\text{ MeV}$) | [§20.4.4](/monograph/output/nucleosynthesis/20.4/#20.4.4) |
| $f_{survival}$ | Free neutron survival fraction across weak freeze-out to BBN ($\approx 0.6461$) | [§20.4.5.1](/monograph/output/nucleosynthesis/20.4/#20.4.5.1) |
| $z_*$ | Last Scattering Surface photon decoupling redshift ($\approx 1090$) | [§21.1.1](/monograph/output/web/21.1/#21.1.1) |
| $\Gamma_{\mathcal{R}}$ | Microscopic photon-plasma local rewrite scattering frequency | [§21.1.2](/monograph/output/web/21.1/#21.1.2) |
| $\mu_\gamma$ | Relativistic photon ensemble chemical potential ($\equiv 0$) | [§21.1.2](/monograph/output/web/21.1/#21.1.2) |
| $T_{\text{rec}}$ | Hydrogen recombination temperature threshold ($\approx 0.30\text{ eV}$) | [§21.1.3](/monograph/output/web/21.1/#21.1.3) |
| $x_e$ | Fractional free electron ionization abundance ($n_e / n_H$) | [§21.1.3](/monograph/output/web/21.1/#21.1.3) |
| $\alpha_B$ | Case-B hydrogen recombination rate coefficient | [§21.1.3.1](/monograph/output/web/21.1/#21.1.3.1) |
| $z_{\text{rec}}$ | Peak hydrogen recombination redshift ($= 1275.45$) | [§21.1.3.1](/monograph/output/web/21.1/#21.1.3.1) |
| $\Phi_c(x)$ | Discrete gravitational potential sourced by 3-cycle overdensity | [§21.1.4](/monograph/output/web/21.1/#21.1.4) |
| $\frac{\delta T}{T}$ | Sachs-Wolfe gravitational potential temperature anisotropy ($\frac{1}{3}\Phi_c/c^2$) | [§21.1.4](/monograph/output/web/21.1/#21.1.4) |
| $g(z)$ | Photon decoupling visibility function ($\frac{d\tau}{dz}e^{-\tau(z)}$) | [§21.1.5](/monograph/output/web/21.1/#21.1.5) |
| $\tau(z)$ | Thomson scattering optical depth from observer to redshift $z$ | [§21.1.5](/monograph/output/web/21.1/#21.1.5) |
| $C_\ell$ | CMB angular power spectrum multipole expansion coefficients | [§21.2.1](/monograph/output/web/21.2/#21.2.1) |
| $\ell_*$ | Fundamental acoustic multipole spacing ($= 302.28$) | [§21.2.1](/monograph/output/web/21.2/#21.2.1) |
| $c_s(\eta)$ | Relativistic baryon-photon plasma adiabatic sound speed | [§21.2.2](/monograph/output/web/21.2/#21.2.2) |
| $r_s(z_*)$ | Comoving sound horizon scale at photon decoupling ($= 144.42 \pm 0.26\text{ Mpc}$) | [§21.2.3](/monograph/output/web/21.2/#21.2.3) |
| $\Omega_\Lambda$ | Dark energy cosmological constant density parameter | [§21.2.3.1](/monograph/output/web/21.2/#21.2.3.1) |
| $\Omega_m$ | Total non-relativistic matter cosmic density parameter | [§21.2.3.1](/monograph/output/web/21.2/#21.2.3.1) |
| $\theta_*$ | Angular scale subtended by sound horizon at decoupling ($\approx 0.5955^\circ$) | [§21.2.4](/monograph/output/web/21.2/#21.2.4) |
| $k_D$ | Silk photon diffusion damping wavenumber ($\approx 0.1007\text{ Mpc}^{-1}$) | [§21.2.5](/monograph/output/web/21.2/#21.2.5) |
| $T(k)$ | Linear matter density transfer function | [§21.3.1](/monograph/output/web/21.3/#21.3.1) |
| $M_J$ | Baryonic Jeans gravitational collapse mass threshold | [§21.3.4](/monograph/output/web/21.3/#21.3.4) |
| $\mathcal{D}_{ij}(\mathbf{q})$ | Discrete Zel'dovich tidal deformation tensor ($\partial^2\Phi_0/\partial q_i\partial q_j$) | [§21.4.1](/monograph/output/web/21.4/#21.4.1) |
| $\lambda_1 > \lambda_2 > \lambda_3$ | Ordered tidal deformation tensor principal eigenvalues | [§21.4.4](/monograph/output/web/21.4/#21.4.4) |
| $\mathcal{Q}_{\mathcal{D}}$ | Buchert cosmic void-wall kinematic backreaction invariant | [§21.5.1](/monograph/output/web/21.5/#21.5.1) |
| $P(k, z)$ | Evolved linear matter power spectrum at redshift $z$ | [§21.6.1](/monograph/output/web/21.6/#21.6.1) |
| $r_{\text{BAO}}$ | Baryon Acoustic Oscillation standard ruler scale ($101.72 \pm 0.30 h^{-1}\text{ Mpc}$) | [§21.6.3](/monograph/output/web/21.6/#21.6.3) |
| $\sigma_8$ | Linear matter fluctuation amplitude within $8 h^{-1}\text{ Mpc}$ spheres ($= 0.811$) | [§21.6.3.1](/monograph/output/web/21.6/#21.6.3.1) |
| $\Omega_{DM}/\Omega_B$ | Dark-to-baryonic cosmic mass density ratio ($\approx 5.36$) | [§22.1](/monograph/output/relics/22.1/#22.1) |
| $n_{B_4}/n_B$ | Primordial freeze-out 4-strand defect-to-baryon number ratio ($1.000$) | [§22.1.1](/monograph/output/relics/22.1/#22.1.1) |
| $\Omega_{\text{DM}}$ | Cold dark matter cosmic density parameter | [§22.1.1](/monograph/output/relics/22.1/#22.1.1) |
| $B_4$ | Four-strand braid group topological dark relic sector | [§22.1.2](/monograph/output/relics/22.1/#22.1.2) |
| $\beta_4$ | Gauge-sterile 4-strand topological dark matter braid defect | [§22.1.2](/monograph/output/relics/22.1/#22.1.2) |
| $H_1(G \setminus K, \mathbb{Z})$ | First graph complement homology group protecting 4-strand relic stability | [§22.1.2.1](/monograph/output/relics/22.1/#22.1.2.1) |
| $\hat{T}^a$ | Standard Model gauge generator annihilating sterile 4-strand relic states | [§22.1.3](/monograph/output/relics/22.1/#22.1.3) |
| $m_{B_4}$ | Ground-state rest mass of 4-strand dark relic ($= 5.0265\text{ GeV}$) | [§22.1.4](/monograph/output/relics/22.1/#22.1.4) |
| $\kappa_H$ | Hadronic / crystallization scale mass quantum ($\approx 314.159\text{ MeV}$) | [§22.1.4](/monograph/output/relics/22.1/#22.1.4) |
| $C[\beta_4]$ | Crossing complexity of minimal 4-strand defect ($=16$) | [§22.1.4](/monograph/output/relics/22.1/#22.1.4) |
| $n_{B_4}$ | Volumetric number density of 4-strand dark relics | [§22.1.5](/monograph/output/relics/22.1/#22.1.5) |
| $\xi(t_{\text{cryst}})$ | Kibble-Zurek topological correlation length at crystallization freeze-out | [§22.1.5](/monograph/output/relics/22.1/#22.1.5) |
| $\rho_{vac}$ | Holographic vacuum energy density ($\approx 10^{-122} \rho_{Pl}$) | [§22.2.1](/monograph/output/relics/22.2/#22.2.1) |
| $P_{vac}$ | Master Equation vacuum negative isotropic pressure ($-\rho_{vac} c^2$) | [§22.2.1](/monograph/output/relics/22.2/#22.2.1) |
| $w$ | Dark energy equation of state parameter ($= -1.000$) | [§22.2.1](/monograph/output/relics/22.2/#22.2.1) |
| $L_{IR}$ | Cosmological holographic infrared horizon radius ($c H_0^{-1}$) | [§22.2.1](/monograph/output/relics/22.2/#22.2.1) |
| $J_+$ | Equilibrium unpinned 3-cycle creation current density ($\approx 0.0256\text{ cycles/tick/node}$) | [§22.2.2](/monograph/output/relics/22.2/#22.2.2) |
| $\sigma_{\text{geom}}$ | Atmospheric hadronic-scale geometric contact cross section ($\approx 30\text{ mb}$) | [§22.3.1](/monograph/output/relics/22.3/#22.3.1) |
| $\lambda_{\text{CMB}}$ | Relic mean free path through CMB photon bath ($\to \infty$) | [§22.3.1](/monograph/output/relics/22.3/#22.3.1) |
| $\sigma_{\text{SI}}$ | Spin-independent dark matter-nucleon scattering cross section | [§22.3.6.2](/monograph/output/relics/22.3/#22.3.6.2) |
| $t_{\text{sat}}$ | Master Equation attractor saturation timescale ($\approx 13.8\text{ Gyr}$) | [§22.4.3](/monograph/output/relics/22.4/#22.4.3) |
| $\Delta \ln a$ | Cosmic coincidence window expansion duration ($= 1.535$ $e$-folds) | [§22.4.4](/monograph/output/relics/22.4/#22.4.4) |
| $\mathcal{C}_{\text{core}}$ | Saturated graph core induced subgraph at extreme compression | [§23.1.1](/monograph/output/extremes/23.1/#23.1.1) |
| $\rho_{\text{crit}}$ | Critical incompressible 3-cycle packing density ($1/(6\mu_0) \approx 0.4178$) | [§23.1.1](/monograph/output/extremes/23.1/#23.1.1) |
| $V_{\text{core}}$ | Asymptotic saturated core spatial volume lower bound | [§23.1.2](/monograph/output/extremes/23.1/#23.1.2) |
| $P_{\text{acc}}(v)$ | Steric exponentially suppressed rewrite acceptance probability | [§23.1.3](/monograph/output/extremes/23.1/#23.1.3) |
| $R(v)$ | Bounded discrete scalar curvature ($R(v) \le 6/\ell_0^2$) | [§23.1.6](/monograph/output/extremes/23.1/#23.1.6) |
| $N(r)$ | Emergent gravitational lapse function in regular black hole core | [§23.1.7](/monograph/output/extremes/23.1/#23.1.7) |
| $R_{\text{core}}$ | Minimum quantum core radius of non-singular regular black holes | [§23.1.8.1](/monograph/output/extremes/23.1/#23.1.8.1) |
| $\mathcal{H}_{\text{desync}}$ | Causal desynchronization horizon boundary ($N(x)=0$) | [§23.2.1](/monograph/output/extremes/23.2/#23.2.1) |
| $S(\mathcal{H})$ | Horizon boundary entropy ($S/k_B=A(\mathcal H)/(4\ell_P^2)$) | [§23.2.2](/monograph/output/extremes/23.2/#23.2.2) |
| $\Delta\tau_{\text{cycle}}(r)$ | Proper-time error-correction syndrome extraction latency | [§23.2.4](/monograph/output/extremes/23.2/#23.2.4) |
| $\hat{\mathcal{E}}_{\text{Hawking}}$ | Boundary swap Hawking evaporation unitary transition operator | [§23.3.1](/monograph/output/extremes/23.3/#23.3.1) |
| $t_{\text{Page}}$ | Unitary quantum island entanglement turnover Page time ($\approx 0.5679 t_{\text{evap}}$) | [§23.3.2](/monograph/output/extremes/23.3/#23.3.2) |
| $\Gamma_{\text{emit}}(\omega)$ | Discrete path-sum Hawking instanton emission rate | [§23.3.3](/monograph/output/extremes/23.3/#23.3.3) |
| $\mathcal{M}_{\text{deg}}$ | Degenerate tripartite braid media codespace lattice | [§23.4.1](/monograph/output/extremes/23.4/#23.4.1) |
| $M_{\text{TOV}}$ | Relativistic tripartite maximum neutron star mass threshold ($\approx 2.14 M_\odot$) | [§23.4.2](/monograph/output/extremes/23.4/#23.4.2) |
| $P_{\text{deg}}$ | Relativistic fermionic braid degeneracy pressure | [§23.4.3](/monograph/output/extremes/23.4/#23.4.3) |
| $\Psi_{\text{cond}}$ | Macroscopic Cooper braid stabilizer condensate state | [§23.5.1](/monograph/output/extremes/23.5/#23.5.1) |
| $\rho_{\text{DC}}$ | Macroscopic DC electrical resistivity ($= 0$) | [§23.5.2](/monograph/output/extremes/23.5/#23.5.2) |
| $p_{\text{th}}$ | 3D stabilizer percolation fault-tolerance threshold ($\approx 0.104$) | [§23.5.5](/monograph/output/extremes/23.5/#23.5.5) |
| $\mathcal{G}_{\text{SC}}$ | Superconducting graph discrete $U(1)$ gauge invariance group | [§23.6.1](/monograph/output/extremes/23.6/#23.6.1) |
| $\lambda_L$ | London magnetic screening penetration depth ($\approx 21.69\text{ nm}$) | [§23.6.2](/monograph/output/extremes/23.6/#23.6.2) |
| $\Phi_0$ | Fundamental homological magnetic fluxoid quantum ($h/(2e)$) | [§23.6.5](/monograph/output/extremes/23.6/#23.6.5) |
| $\hat{H}_{\text{Ryd}}$ | Driven-dissipative Rydberg blockade Hamiltonian | [§24.1.1](/monograph/conclusion/universality/24.1/#24.1.1) |
| $R_b$ | Rydberg blockade exclusion radius | [§24.1.1](/monograph/conclusion/universality/24.1/#24.1.1) |
| $R_{\text{fac}}$ | Rydberg facilitation resonance radius | [§24.1.1](/monograph/conclusion/universality/24.1/#24.1.1) |
| $\rho_{\text{Ryd}}^*$ | Synthetic quasi-stationary vacuum density ($\approx 0.037061$) | [§24.1.2](/monograph/conclusion/universality/24.1/#24.1.2) |
| $S_v, S_p$ | Trivalent stabilizer vertex divergence and plaquette flux checks | [§24.2.1](/monograph/conclusion/universality/24.2/#24.2.1) |
| $\hat{U}_{\text{synd}}$ | Transpiled trivalent stabilizer syndrome extraction operator | [§24.2.1](/monograph/conclusion/universality/24.2/#24.2.1) |
| $\Delta t_{\text{circ}}$ | Minimal trivalent syndrome extraction circuit depth ($4\tau_{\text{gate}}$) | [§24.2.1](/monograph/conclusion/universality/24.2/#24.2.1) |
| $\epsilon_L$ | Logical qubit error rate per syndrome extraction cycle | [§24.2.2](/monograph/conclusion/universality/24.2/#24.2.2) |
| $\hat{\Phi}(L, t)$ | Discrete metric optical phase shift operator | [§24.3.1](/monograph/conclusion/universality/24.3/#24.3.1) |
| $S_h(f)$ | Holographic strain cross-power spectral density | [§24.3.1](/monograph/conclusion/universality/24.3/#24.3.1) |
| $\Diamond_x$ | Spacetime causal diamond of cavity optical path | [§24.3.3](/monograph/conclusion/universality/24.3/#24.3.3) |
| $\lvert \Psi_{\text{bif}} \rangle$ | Geodesically bifurcated center-of-mass spatial superposition | [§24.4.1](/monograph/conclusion/universality/24.4/#24.4.1) |
| $\mathcal{F}_{\text{graph}}$ | Inner product overlap of disjointly deformed graph states | [§24.4.1](/monograph/conclusion/universality/24.4/#24.4.1) |
| $\Gamma_{\text{dec}}$ | Discrete lapse desynchronization decoherence rate | [§24.4.2](/monograph/conclusion/universality/24.4/#24.4.2) |
| $E_\Delta$ | Relational gravitational self-energy difference | [§24.4.3](/monograph/conclusion/universality/24.4/#24.4.3) |
| $\mathcal{H}_{\text{phys}}$ | Gauge-invariant physical state space of ribbon networks | [§25.1.1](/monograph/conclusion/derivations/25.1/#25.1.1) |
| $\hat{P}_v$ | Local Haar compact Lie group averaging projector | [§25.1.2](/monograph/conclusion/derivations/25.1/#25.1.2) |
| $\mathcal{P}_{\text{gauge}}$ | Global compact Lie group averaging projector | [§25.1.3](/monograph/conclusion/derivations/25.1/#25.1.3) |
| $\hat{\mathbf{E}}_e^2$ | Non-Abelian electric Casimir operator | [§25.1.4](/monograph/conclusion/derivations/25.1/#25.1.4) |
| $\lvert \Omega \rangle$ | Non-degenerate gauge-invariant vacuum state | [§25.1.5](/monograph/conclusion/derivations/25.1/#25.1.5) |
| $\Delta_{\text{YM}}$ | Non-perturbative Yang-Mills topological mass gap | [§25.2.1](/monograph/conclusion/derivations/25.2/#25.2.1) |
| $C(K)$ | Knot minimal crossing number invariant | [§25.2.2](/monograph/conclusion/derivations/25.2/#25.2.2) |
| $\mathcal{E}(c)$ | Minimal elastic Casimir deformation energy bound ($\ge \kappa\hbar c/\ell_0$) | [§25.2.3](/monograph/conclusion/derivations/25.2/#25.2.3) |
| $\kappa_{\text{eff}}$ | Effective multi-crossing ribbon Casimir modulus | [§25.2.4](/monograph/conclusion/derivations/25.2/#25.2.4) |
| $\Delta_{\text{pl}}$ | Planar plaquette flux spectral gap | [§25.2.5](/monograph/conclusion/derivations/25.2/#25.2.5) |
| $\Lambda_{\text{YM}}$ | Dynamically transmuted non-perturbative hadronic scale | [§25.3.1](/monograph/conclusion/derivations/25.3/#25.3.1) |
| $\mathcal{D}_b$ | Real-space causal poset block-decimation operator | [§25.3.2](/monograph/conclusion/derivations/25.3/#25.3.2) |
| $a_r(\beta)$ | Normalized character expansion ratio | [§25.3.3](/monograph/conclusion/derivations/25.3/#25.3.3) |
| $\beta_0$ | One-loop non-Abelian Callan-Symanzik beta function coefficient | [§25.3.4](/monograph/conclusion/derivations/25.3/#25.3.4) |
| $\mathcal{W}(R, T)$ | Rectangular non-Abelian Wilson loop operator | [§25.4.1](/monograph/conclusion/derivations/25.4/#25.4.1) |
| $\sigma_0$ | Bare lattice quark confinement string tension | [§25.4.2](/monograph/conclusion/derivations/25.4/#25.4.2) |
| $\sigma_{\text{phys}}$ | Renormalized physical quark confinement string tension | [§25.4.4](/monograph/conclusion/derivations/25.4/#25.4.4) |
| $\hat{R}_{\text{snap}}$ | Dynamical ribbon bisection string-breaking rewrite operator | [§25.4.5](/monograph/conclusion/derivations/25.4/#25.4.5) |
| $R_c$ | Meson pair crossover saturation distance ($\approx 1.2\text{ fm}$) | [§25.4.6](/monograph/conclusion/derivations/25.4/#25.4.6) |
| $\mathcal{A}(\Sigma_+)$ | Causal poset antichain observable algebra | [§25.5.2](/monograph/conclusion/derivations/25.5/#25.5.2) |
| $\Theta$ | Causal poset wedge reflection time-involution operator | [§25.5.3](/monograph/conclusion/derivations/25.5/#25.5.3) |
| $\hat{T}$ | Discrete causal poset transfer matrix operator | [§25.5.4](/monograph/conclusion/derivations/25.5/#25.5.4) |
| $R_{\text{gap}}$ | Dimensionless gap-to-string tension scaling ratio ($3\sqrt{\kappa}$) | [§25.6.1](/monograph/conclusion/derivations/25.6/#25.6.1) |
| $\mathcal{G}$ | Universal relational causal graph substrate | [§26.1.1](/monograph/conclusion/synthesis/26.1/#26.1.1) |
| $\operatorname{Aut}(\mathcal{G})$ | Automorphism group of the relational causal network | [§26.1.2](/monograph/conclusion/synthesis/26.1/#26.1.2) |
| $\hat{P}_{\mathcal{S}}$ | Comonadic stabilizer projection operator | [§26.1.3](/monograph/conclusion/synthesis/26.1/#26.1.3) |
| $\mathcal{H}_{\text{univ}}$ | Universal state space of the causal network | [§26.1.3](/monograph/conclusion/synthesis/26.1/#26.1.3) |
| $\Delta S_{\text{rel}}$ | Relational entropy generated by discrete lapse desynchronization | [§26.1.4](/monograph/conclusion/synthesis/26.1/#26.1.4) |
| $b_1(\mathcal{G})$ | First Betti number of causal graph cycle homology | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $\hat{\mathcal{I}}$ | Global cycle-inversion duality operator | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $R_{\min}$ | Minimum spatial scale under cycle-basis inversion ($\approx \ell_0$) | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $\Sigma_{\text{QES}}$ | Cosmological quantum extremal surface | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $S_{\text{vac}}$ | Ground-state vacuum code entropy per erased link ($=\ln 2$) | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $C_{\mu\nu\rho\sigma}$ | Conformal Weyl curvature tensor | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $T^\mu_\mu$ | Trace of the energy-momentum tensor in conformal epoch | [§26.1.5](/monograph/conclusion/synthesis/26.1/#26.1.5) |
| $p_{\text{eff}}$ | Effective error rate per graph rewrite step | [§26.2.2](/monograph/conclusion/synthesis/26.2/#26.2.2) |
| $\mathcal{O}$ | Embedded localized braided observer subsystem | [§26.3](/monograph/conclusion/synthesis/26.3/#26.3) |
| $\hat{\mathcal{W}}_{\text{loop}}$ | Self-observing participatory cosmic closure operator | [§26.3](/monograph/conclusion/synthesis/26.3/#26.3) |