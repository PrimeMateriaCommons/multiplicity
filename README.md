<!-- s5-tensor: lambda=0.0896 irreducible=true transmission=local -->
# **Ontological Multiplicity Across Categorical, Physical, and Philosophical Domains: An Integrated Structural Analysis**

The conceptualization of multiplicity—the mathematical and philosophical characterization of the many without primary recourse to a foundational One—serves as an underlying structural motif across category theory, quantum mechanics, statistical physics, theoretical computer science, and post-structural ontology [\[1, 2, 3, 4, 5\]](#sources). Multiplicity operates across distinct epistemic tiers, ranging from exact monadic and algebraic constructions to statistical spectral heuristics and meta-ontological debates concerning the structure of being [\[1, 6, 7, 8\]](#sources).

By synthesizing finite-support multiplicity functions, semimodule monads, provenance semirings, quantum spectral trace formulas, and the philosophical divergence between set-theoretic axiomatics and differential immanence, a comprehensive framework emerges [\[1, 4, 8, 9, 10\]](#sources). This framework clarifies how quantitative frequency distributions reflect deeper structural rules governing physical states, computational lineages, and ontological presentations [\[1, 4, 10\]](#sources).

# **1\. Categorical Foundations: Monads, Semimodules, and Measure Extensions**

At its algebraic core, a multiset over an underlying set X is represented by a finite-support multiplicity function M : X \-\> N, where N denotes the natural numbers including zero [\[4, 11\]](#sources). The set of all such finite-support functions on X forms the object assignment of the free commutative monoid monad CM on the category of sets (Set) [\[4, 11\]](#sources):

CM(X) \= { f : X \-\> N \| support of f is finite }

The monad structure (CM, mu, eta) is formally determined by its unit and multiplication transformations [\[11, 12\]](#sources):

* Unit (eta): The unit mapping eta\_X : X \-\> CM(X) embeds an element x into its corresponding indicator (Dirac) function delta\_x, where delta\_x(x) \= 1 and delta\_x(y) \= 0 for all y not equal to x [\[11, 12\]](#sources).  
* Multiplication (mu): The multiplication mapping mu\_X : CM(CM(X)) \-\> CM(X) flattens a multiset of multisets into a singular multiset via weighted summation, given by mu\_X(F)(x) \= sum\_{g in CM(X)} F(g) \* g(x) [\[4, 11\]](#sources).

The category of Eilenberg-Moore algebras for CM, denoted Set^(CM), is structurally equivalent to the category CMon of commutative monoid objects and their homomorphisms [\[4\]](#sources). Equivalent to N-semimodules, this setup establishes that the CM monad provides the universal free construction for discrete, finite multiplicity data [\[4, 13\]](#sources).

## **Generalization to Semimodule Monads and Semirings**

When generalized beyond N, the scalar structure can be replaced by any semiring S \= (S, \+, \*, 0, 1\) [\[12, 13, 14\]](#sources). The S-semimodule monad M\_S assigns to each set X the set of finite-support functions f : X \-\> S [\[12, 13, 15\]](#sources). The Eilenberg-Moore category Set^(M\_S) corresponds to the category of left S-semimodules [\[4, 13\]](#sources). Group completion of additive commutative monoids via the Grothendieck construction linearizes additive multiplicity data into abelian groups, laying the groundwork for representation rings and algebraic K-theory [\[4\]](#sources).

## **Arithmetic Multiplicity and Gödel Encoding**

Arithmetic prime factorization exhibits an exact bijection between finite-support prime-multiplicity functions e : P \-\> N (where P is the set of all prime numbers) and positive integers N^+:

n \= product\_{p in P} p^(e(p))

Under this bijection, arithmetic operations map directly onto pointwise functional operations:

* Integer multiplication corresponds to functional addition: e\_{a \* b}(p) \= e\_a(p) \+ e\_b(p).  
* Divisibility corresponds to pointwise order: a \| b if and only if e\_a(p) \<= e\_b(p) for all primes p.  
* Greatest common divisor (GCD) corresponds to pointwise minimum: e\_{gcd(a,b)}(p) \= min(e\_a(p), e\_b(p)).  
* Least common multiple (LCM) corresponds to pointwise maximum: e\_{lcm(a,b)}(p) \= max(e\_a(p), e\_b(p)).

This equivalence forms the mathematical bedrock of Gödel numbering, wherein syntactic expressions are mapped to integer products weighted by prime multiplicities. Group completion of (N^+, \*) yields positive rational numbers (Q\_{\>0}, \*), encoded by integer-valued exponent functions e : P \-\> Z. Extending this completion to all non-zero rationals Q^x requires introducing an explicit sign generator epsilon in {+1, \-1}, representing elements as paired structures (e, epsilon).

## **Extension to Continuous Measure Spaces: The Giry Monad Bridge**

A crucial transition occurs when moving from discrete multiset monads to continuous measure spaces [\[4, 7, 16\]](#sources). The discrete distribution monad (which normalizes multiset elements to sum to one) generalizes to the Giry monad G on the category of measurable spaces Meas [\[4, 7, 16\]](#sources). While the multiset monad M\_S tracks discrete counts over finite supports, the Giry monad assigns to a measurable space X the space of probability measures on X [\[7, 16, 17\]](#sources):

G(X) \= { P : MeasurableSets(X) \-\> \[0, 1\] \| P is a probability measure }

In standard Borel spaces, the Giry monad exhibits Dirac determinism, mapping single points to Dirac measures [\[7\]](#sources). Weak distributive laws between powerset monads and semimodule monads allow categorical computer science to seamlessly connect discrete multiset nondeterminism with continuous probabilistic behavior [\[13, 15, 18\]](#sources). This structural continuum proves that continuous measure theory is not a disparate framework, but an infinite-dimensional extension of finite multiplicity functions [\[4, 7, 16\]](#sources).

# **2\. Computational Multiplicity: Provenance Semirings and Bag Semantics**

In relational database theory and theoretical computer science, queries executed under bag semantics evaluate operations over multisets rather than standard sets [\[10, 19\]](#sources). The framework of provenance semirings formalizes this by attaching metadata annotations to tuples, recording how data is derived [\[10, 19\]](#sources).

Let (K, \+, \*, 0, 1\) be a commutative semiring [\[10, 19\]](#sources). A K-relation annotates every tuple t in a domain with a semiring element K(t) [\[10, 19\]](#sources). Within this algebraic structure:

* Addition (+) represents alternative computation paths, such as union operations or distinct query derivations, where K(t\_1 union t\_2) \= K(t\_1) \+ K(t\_2) [\[10, 19\]](#sources).  
* Multiplication (\*) represents joint computation steps, such as join operations or conjunctions across relational tables, where K(t\_1 join t\_2) \= K(t\_1) \* K(t\_2) [\[10, 19\]](#sources).

| Semiring Domain | Underlying Set K | Addition (+) | Multiplication (\*) | Operational Semantics / Implication |
| :---- | :---- | :---- | :---- | :---- |
| Boolean Semiring | {0, 1} | Logical OR | Logical AND | Standard set semantics (existence of data tuple) [\[10\]](#sources) |
| Natural Number Semiring | N | Standard Addition | Standard Multiplication | Bag semantics; tracks exact multiset output counts [\[10, 19\]](#sources) |
| Monomial Semiring | N\[X\] | Polynomial Addition | Polynomial Multiplication | How-provenance; records exact computation tree derivations [\[10, 19\]](#sources) |
| Security Semiring | Access Levels | Minimum Access Level | Maximum Access Level | Security clearance constraints for tuple derivation [\[10\]](#sources) |
| Tropical Semiring | R union {inf} | Min (Shortest Path) | Addition (Cost Sum) | Optimization costs and shortest-path analytics [\[10\]](#sources) |

Through provenance semirings, multiplicity transforms from a static count into a structural trace of computational lineage [\[10, 19\]](#sources). It demonstrates that bag semantics in relational algebra are concrete Eilenberg-Moore semimodule constructions, where data multiplicity tracks causal history and quantitative derivation [\[10, 13, 19\]](#sources).

# **3\. Physical Realizations: Quantum Degeneracy, Fock Spaces, and Spectral Chaos**

Multiplicity acts as an exact structural constraint in quantum mechanics and statistical physics, defining state densities, symmetry splitting, and occupation numbers [\[6, 8, 20\]](#sources).

## **Representation Theory and SU(2) Spin Degeneracy**

By the Peter-Weyl theorem, any finite-dimensional unitary representation V of a compact topological group G decomposes uniquely into a direct sum of irreducible unitary representations V\_lambda weighted by integer multiplicities m\_lambda, given by V \= DirectSum\_{lambda in Irr(G)} V\_lambda^{\\oplus m\_lambda} [\[2\]](#sources). The assignment m : Irr(G) \-\> N is a finite-support multiplicity function [\[2\]](#sources). Direct sums yield an additive commutative monoid, whose Grothendieck group completion yields the representation ring R(G) \= K\_0(Rep(G)) under the tensor product [\[2\]](#sources).

For the special unitary group SU(2), irreducible representations V\_j are indexed by spin quantum numbers j in {0, 1/2, 1, 3/2, ...} with dimension dim V\_j \= 2j \+ 1\. In a spherically symmetric Hamiltonian system, this algebraic dimension manifests physically as energy level degeneracy, where 2j \+ 1 distinct quantum states share identical energy eigenvalues.

The Zeeman effect provides a physical manifestation of this representation-theoretic structure. Applying an external magnetic field H\_z breaks the continuous spherical symmetry of the system down to an axial symmetry, splitting the degenerate level into 2j \+ 1 distinct energy sublevels:

Delta E \= g \* mu\_B \* m\_j \* H\_z, where m\_j in {-j, \-j+1, ..., j-1, j}

Because electric-dipole transitions are constrained by selection rules (Delta m\_j in {0, \+/-1}), observed spectral line splittings directly reflect the underlying dimensional multiplicities of SU(2) representations.

## **Bosonic Fock Spaces and Symmetric Tensor Products**

In quantum field theory and quantum statistical mechanics, identical bosons populate single-particle Hilbert spaces H. The state of an n-boson system resides in the symmetric tensor product Sym^n(H). The total bosonic Fock space F(H) is the Hilbert space completion of the direct sum across all particle sectors:

F(H) \= Completion( DirectSum\_{n \>= 0} Sym^n(H) )

In occupation-number basis notation, multi-particle states are expressed as \| n\_1, n\_2, n\_3, ... \>, where n\_i in N represents the occupation multiplicity of bosons residing in the single-particle basis state phi\_i. Here, the occupation state is an exact finite-support multiplicity function n : Basis(H) \-\> N, demonstrating that bosonic particle statistics are an exact physical realization of the free commutative monoid monad over basis state manifolds [\[4\]](#sources).

## **Semiclassical Quantum Chaos: The Gutzwiller Trace Formula**

In classical systems that exhibit chaotic dynamics, quantum energy levels cannot be resolved using standard torus quantization (such as Einstein-Brillouin-Keller rules) [\[20, 21\]](#sources). Instead, the density of quantum states d(E) \= sum\_n delta(E \- E\_n) is approximated semiclassically via the Gutzwiller trace formula [\[5, 8, 20\]](#sources). The trace formula connects the smooth classical phase-space density Gamma(E) to an oscillatory sum over classical periodic orbits p and their topological repetitions r [\[5, 8, 20\]](#sources):

d(E) \~ Gamma(E) \+ (1 / pi) \* sum\_p sum\_{r=1}^\\infty A\_{p,r} \* cos( r \* ( S\_p / hbar \- pi \* mu\_p / 2 ) )

Here, S\_p \= point\_integral p dq represents the classical action of the primitive periodic orbit, mu\_p is the Maslov index tracking caustic crossings, and A\_{p,r} \= T\_p / sqrt( \| det( M\_p^r \- I ) \| ) is a stability amplitude derived from the monodromy matrix M\_p [\[5, 8, 20\]](#sources).

In chaotic systems, the number of primitive periodic orbits proliferates exponentially with period T, governed by the classical topological entropy h\_T such that N\_orbits(T) \~ exp(h\_T \* T) / (h\_T \* T) [\[22, 23\]](#sources). The quantum energy level density d(E)—and its corresponding spectral multiplicity—emerges from the constructive and destructive interference of an infinite set of classical periodic orbits [\[5, 8, 21\]](#sources). The Gutzwiller trace formula demonstrates that quantum state multiplicities are semiclassically synthesized through the exponential proliferation of classical trajectory multiplicities [\[5, 8, 22\]](#sources).

# **4\. Spectral Theory and Conditional Multiplicity: The Riemann Zeta Function**

In analytic number theory, the non-trivial zeros of the Riemann zeta function zeta(s) present a high-dimensional case study in spectral multiplicity heuristics [\[5, 21\]](#sources). Let rho \= sigma \+ i \* t be a non-trivial zero such that zeta(rho) \= 0\. Its analytic multiplicity is defined by m(rho) \= order of zeta(s) at s \= rho.

The Hilbert-Pólya conjecture posits that the non-trivial zeros correspond to the eigenvalues of a self-adjoint operator H acting on a suitable Hilbert space:

rho \= 1/2 \+ i \* lambda\_n, where H \* psi\_n \= lambda\_n \* psi\_n (lambda\_n in R)

Under this conjectural framework, the analytic zero multiplicity m(rho) coincides with the geometric eigenvalue multiplicity of the underlying operator: m(rho) \= dim ker(H \- lambda\_n \* I).

Numerical computations by Odlyzko and theoretical formulations by Montgomery confirm that the pair-correlation statistics of high-lying non-trivial zeros of zeta(s) closely match the spacing statistics of the Gaussian Unitary Ensemble (GUE) from Random Matrix Theory [\[5, 21\]](#sources). The GUE pair-correlation density exhibits Dyson level repulsion, described by p(0, u) \~ (pi^2 / 3\) \* u^2 as u \-\> 0 [\[5, 21\]](#sources).

Because the probability density p(0, u) vanishes quadratically as the normalized spacing u approaches zero, eigenvalues within GUE-correlated spectra naturally repel one another [\[5, 21\]](#sources). This Dyson level repulsion suppresses local zero clustering [\[5, 21\]](#sources). In all computed ranges, this statistical behavior aligns with simple zeros, supporting the hypothesis that m(rho) \= 1 for evaluated non-trivial zeros [\[5, 21\]](#sources).

However, these empirical and statistical findings remain conditional evidence. They do not constitute a formal proof of global zero simplicity across the entire critical line, nor do they prove the Hilbert-Pólya conjecture. Thus, spectral zeta multiplicity remains categorized within Tier 3 conditional statistics, contrasting with Tier 1 algebraic monads and Tier 2 exact combinatorial counts.

# **5\. The Philosophical Meta-Ontology of Multiplicity: Badiou versus Deleuze**

The mathematical formalization of multiplicity directly informs contemporary meta-ontology, primarily through the philosophical divergence between Alain Badiou and Gilles Deleuze [\[1, 2, 6, 9\]](#sources). Both philosophers reject the classical metaphysical thesis that Being is fundamentally One, seeking instead to establish multiplicity as the ground of ontology without prior reference to unity [\[2, 3, 6\]](#sources). However, their formal mechanisms diverge significantly [\[1, 2, 9\]](#sources).

## **Alain Badiou: Axiomatic Set-Theoretic Ontology**

Badiou proposes the radical thesis that mathematics is ontology—specifically, Zermelo-Fraenkel set theory with the Axiom of Choice (ZFC) [\[1, 6, 24, 25\]](#sources). Within Badiou's framework, unpresented being is an inconsistent, unbound chaos—a multiple of multiples without unified order [\[1, 25, 26\]](#sources). Presentation occurs solely through the operation of the count-as-one, wherein a situation structure converts inconsistent multiplicity into consistent multiplicity by defining elements through membership (x in X) [\[1, 3, 25\]](#sources).

Badiou draws a strict structural distinction between presentation (membership in, representing elements in a set) and representation (inclusion subseteq, representing subsets in a power set) [\[1\]](#sources). The Power Set Theorem (Cantor's Theorem) demonstrates that the power set P(X) strictly exceeds X in cardinality, formally proving an inevitable excess of state representation over situational presentation [\[1\]](#sources). Badiou privileges axiomatic set theory because ZFC does not define what a set's underlying elements are; elements are undefined abstract terms defined purely through relational axioms [\[3, 25\]](#sources). This allows set theory to analyze pure multiplicity without presupposing a foundational One [\[3, 25\]](#sources).

## **Gilles Deleuze: Differential Multiplicity and Intensive Dynamics**

Deleuze presents an alternative ontology of multiplicity rooted in Riemannian geometry, differential calculus, and dynamical systems theory [\[2, 3, 9\]](#sources). Deleuze critiques set-theoretic ontology as static and typographic, arguing that set theory reduces multiplicity to countable, discrete collections defined by extensional boundaries [\[2, 3, 9\]](#sources).

For Deleuze, a true multiplicity (or multiplicité) is non-metric, intensive, and dynamic [\[2, 3, 9\]](#sources). Multiplicities are defined by vector fields, differential relations (dx/dy), singularities, and continuous transformations rather than static set-membership [\[2, 3, 9\]](#sources). The One is not an original origin or a situational operation; rather, unity is merely an effect of structural actualization [\[2, 3, 6, 9\]](#sources). Multiplicity operates across two realms: the Virtual (a continuous differential space of potentiality and phase spaces) and the Actual (discrete, localized states instantiated in physical time) [\[26, 27\]](#sources).

## **Critical Implicational Analysis: Axiomatic Closure versus Immanent Event**

Comparing these frameworks reveals a crucial structural tension regarding how each philosopher accounts for novel transformation and ontological change [\[6, 27\]](#sources).

Because Badiou restricts ontology strictly to the static axiomatics of ZFC set theory, his ontology accounts thoroughly for what is presented in a situation, but cannot derive radical change from within the ontological framework itself [\[1, 6, 27\]](#sources). Consequently, Badiou is forced to introduce the Event as an extra-ontological, supernumerary supplement—a rupture occurring at the edge of the void that cannot be predicted by the mathematical laws of being [\[6, 27\]](#sources).

Deleuze's critics, including Badiou, argue that by asserting a continuous virtual field of potentiality underlying all actualizations, Deleuze risks reintroducing a unified cosmic substance (a disguised One-All) [\[3, 6, 9\]](#sources). However, Deleuze's differential model integrates transformational change directly into ontology [\[9, 27\]](#sources). Because differential multiplicities are inherently defined by vector flows and phase transitions, change is immanent to being itself, eliminating the need for an external transcendent event [\[27\]](#sources).

Category theory acts as an overarching framework that encompasses both perspectives [\[1, 4, 13\]](#sources). The multiset monad CM and its semimodule extensions M\_S model Badiouian discrete counts over axiomatic collections [\[4, 13\]](#sources), while continuous extensions (such as the Giry monad on topological measure spaces) formalize Deleuze's continuous, probabilistic spaces of potentiality [\[4, 7, 16\]](#sources). Categorical logic thereby demonstrates that discrete set-theoretic multiplicities and continuous differential multiplicities are complementary limit cases within a unified mathematical spectrum [\[4, 7, 13\]](#sources).

# **6\. Structural Synthesis of Multiplicity Tiers**

To clarify how multiplicity operates across disciplines, the following table synthesizes the primary domain models, their structural representations, and their corresponding epistemic tiers.

| Epistemic Tier / Domain | Base Set X | Multiplicity Mapping M(x) | Categorical / Mathematical Representation | Primary Epistemic / Ontological Status |
| :---- | :---- | :---- | :---- | :---- |
| Tier 1: Category Theory | Arbitrary Set X | f : X \-\> N (finite support) | Free Commutative Monoid Monad CM; Set^(CM) \= CMon | Exact mathematical construction [\[4, 11\]](#sources) |
| Tier 1: Algebra / Arithmetic | Prime Numbers P | Exponents e : P \-\> N | Bijection with N^+; Group completion to Q^x | Exact arithmetic prime factorization |
| Tier 1: Representation Theory | Irreducible Classes Irr(G) | Decomposition Multiplicities m\_lambda | Direct sum monoid; Grothendieck Ring R(G) \= K\_0(Rep(G)) | Exact algebraic structure theorem [\[2\]](#sources) |
| Tier 1: Quantum Mechanics | Spin Projections m\_j | dim V\_j \= 2j \+ 1 | Degeneracy splitting via external field H\_z | Physical manifestation of SU(2) representation theory |
| Tier 1: Quantum Field Theory | Single-Particle States phi\_i | Occupation Numbers n\_i | Bosonic Fock space F(H) \= Completion(Sym^n(H)) | Exact quantum state space construction [\[4\]](#sources) |
| Tier 2: Provenance / Databases | Relational Tuples t | Semiring Annotations K(t) | Provenance semirings (K, \+, \*, 0, 1\) and bag semantics | Exact computational trace of path history [\[10, 19\]](#sources) |
| Tier 2: Statistical Mechanics | Microstate Configurations | State Count Omega(E, V, N) | Logarithmic conversion to additive entropy S \= k\_B \* ln(Omega) | Exact counting / statistical correspondence |
| Tier 2: Graph Theory | Graph Edges / Trees | Spanning Tree Count tau(G) | Kirchhoff Matrix-Tree theorem; R\_eff(e) \= tau(G/e) / tau(G) | Exact combinatorial counting theorem |
| Tier 2: Quantum Chaos | Classical Periodic Orbits p | Orbit Proliferation N(T) \~ exp(h\_T \* T) | Gutzwiller Trace Formula for density of states d(E) | Semiclassical approximation connecting chaos to quantum spectra [\[5, 8\]](#sources) |
| Tier 3: Spectral Theory | Non-trivial Zeta Zeros rho | Analytic Order m(rho) | Hilbert-Pólya operator spectrum rho \= 1/2 \+ i \* lambda\_n | Conditional hypothesis; requires RH verification |
| Tier 3: Random Matrix Theory | Matrix Eigenvalues | Dyson Repulsion p(0, u) \~ u^2 | GUE nearest-neighbor spacing statistics | Empirical / statistical evidence for local simple zeros [\[5, 21\]](#sources) |
| Meta-Ontology: Badiou | Undefined Elements | Count-as-One Membership | ZFC Set Theory; Membership (in) vs. Inclusion (subseteq) | Axiomatic ontology of static presented being [\[1, 6, 25\]](#sources) |
| Meta-Ontology: Deleuze | Differential Singularities | Intensive Vector Fields | Riemannian Manifolds; Virtual / Actual phase space | Dynamic ontology of immanent differential becoming [\[2, 3, 9\]](#sources) |

# **7\. Conclusions**

Multiplicity operates as a unifying mathematical motif and meta-ontological foundation, spanning formal category theory, computational database semantics, semiclassical quantum mechanics, and contemporary philosophy [\[1, 2, 4, 8, 10\]](#sources). Analyzing these domains leads to several key conclusions:

1. Categorical Universality: The free commutative monoid monad CM on Set provides the foundational algebraic architecture for discrete multiplicity data, establishing an equivalence between Eilenberg-Moore algebras and commutative monoids [\[4, 11\]](#sources). When generalized over arbitrary semirings S, this monad underpins bag-semantics relational algebra and database provenance tracking via semiring annotations [\[10, 13, 19\]](#sources).  
2. Measure-Theoretic Continuity: The structural progression from the discrete multiset monad M\_S to the continuous Giry monad G on measurable spaces demonstrates that continuous probability distributions represent infinite-dimensional extensions of finite multiplicity distributions [\[4, 7, 16\]](#sources).  
3. Physical and Semiclassical Realizations: Representation-theoretic multiplicities determine physical degeneracies in quantum systems, such as SU(2) spin state splitting under the Zeeman effect. In quantum chaotic systems, the Gutzwiller trace formula demonstrates that quantum state multiplicities are synthesized through the exponential, entropy-driven proliferation of classical periodic orbits [\[5, 8, 22\]](#sources).  
4. Epistemic Classification: Multiplicity structures must be understood according to their epistemic tiers. Exact monadic constructions (Tier 1\) and exact combinatorial counting formulas (Tier 2\) provide definitive structural identities [\[4\]](#sources). Conversely, spectral heuristics such as GUE spacing statistics and zeta zero multiplicities (Tier 3\) represent conditional statistical evidence rather than monad-algebra identities [\[5, 21\]](#sources).  
5. Meta-Ontological Resolution: The philosophical debate between Alain Badiou's axiomatic set-theoretic ontology and Gilles Deleuze's differential ontology reflects a structural divide between static, extensional presentation (counted via membership in) and dynamic, intensive transformation (driven by vector fields) [\[1, 2, 6, 9\]](#sources). Category theory reconciles these perspectives by subsuming both axiomatic set logic and continuous measure-theoretic spaces into a comprehensive categorical framework [\[1, 4, 7, 13\]](#sources).

# **Sources** {#sources}

1. [Articulating the Multiple: Set Theory in Badiou's Ontology \- MDPI](https://www.mdpi.com/2409-9287/11/6/222)  
2. [Multiplicity and Ontology in Deleuze and Badiou \- Becky Vartabedian \- Google Books](https://books.google.com/books/about/Multiplicity_and_Ontology_in_Deleuze_and.html?id=cq9SDwAAQBAJ&printsec=frontcover&pg=PP9&newbks=1&newbks_redir=0&source=gb_mobile_entity&hl=en&gl=US)  
3. [The one and the multiple in Badiou's ontology \- bat020.com](https://bat020.com/2011/05/25/the-one-and-the-multiple-in-badious-ontology/)  
4. [Dijkstra Monads in Monadic Computation \- HAL-Inria](https://inria.hal.science/hal-01408757v1/document)  
5. [Periodic-orbit theory of universality in quantum chaos \| Phys. Rev. E \- APS Journals](https://link.aps.org/doi/10.1103/PhysRevE.72.046207)  
6. [Deleuze Beyond Badiou: Ontology, Multiplicity, and Event \| PDF \- Scribd](https://www.scribd.com/doc/120632412/Deleuze-Beyond-Badiou-Ontology-Multiplicity-and-Event)  
7. [Statistical models over monads and semirings \- arXiv](https://arxiv.org/html/2612.13292v1)  
8. [Exact Quantum Trace Formula from Complex Periodic Orbits \- arXiv](https://arxiv.org/html/2411.10691v1)  
9. [Badiou vs. Deleuze \- Set Theory vs. Differential Calculus \- Limits vs. Infinitesimals](https://philosophy.stackexchange.com/questions/53731/badiou-vs-deleuze-set-theory-vs-differential-calculus-limits-vs-infinites)  
10. [Provenance of HAVING Queries in Semirings with Monus \- Pierre Senellart](https://pierre.senellart.com/publications/sen2026provenance.pdf)  
11. [T h èse d e d o cto rat \- Alexandre Goy](https://agoy.fr/publication/phd/phd.pdf)  
12. [Does the 2 category of Groupoids Admit the Vector Space Monad? \- MathOverflow](https://mathoverflow.net/questions/308641/does-the-2-category-of-groupoids-admit-the-vector-space-monad)  
13. [\[2012.14778\] Combining Semilattices and Semimodules \- arXiv](https://arxiv.org/abs/2012.14778)  
14. [(PDF) Extending Semimodules over Semirings \- ResearchGate](https://www.researchgate.net/publication/349904039_Extending_Semimodules_over_Semirings)  
15. [Composing classical and quantum relaxations of CSP and structure isomorphism \- Oxford University Research Archive](https://ora.ox.ac.uk/objects/uuid:76f5fc63-5972-4183-a8d8-8d2e4c023086/files/d2f75r883b)  
16. [Probabilities, Distribution Monads, and Convex Categories \| Request PDF \- ResearchGate](https://www.researchgate.net/publication/220154845_Probabilities_Distribution_Monads_and_Convex_Categories)  
17. [category-theoretic approaches to probability theory in nLab](https://ncatlab.org/nlab/show/category-theoretic+approaches+to+probability+theory)  
18. [Combining Semilattices and Semimodules \- PMC \- NIH](https://pmc.ncbi.nlm.nih.gov/articles/PMC7984135/)  
19. [Research Group ( CIS ) Department of Computer ... \- Semantic Scholar](https://www.semanticscholar.org/paper/Research-Group-\(-CIS-\)-Department-of-Computer-%26-Green/b9b7686b465e4c9a080781ed32d11e5112766f48)  
20. [arXiv:nlin/0104028v1 \[nlin.CD\] 10 Apr 2001](https://arxiv.org/pdf/nlin/0104028)  
21. [Semiclassical approach to spectral correlation functions \- University of Bristol](https://people.maths.bris.ac.uk/~mammas/Guenzburg.pdf)  
22. [Semiclassical approximations and periodic orbit expansions in chaotic and mixed systems](https://people.maths.bris.ac.uk/~mammas/habil.pdf)  
23. [Path integration over closed loops and Gutzwiller's trace formula \- ChaosBook.org](https://chaosbook.org/library/Muratore0210047.pdf)  
24. [Deleuze Beyond Badiou: Ontology, Multiplicity, and Event \| Reviews](https://ndpr.nd.edu/reviews/deleuze-beyond-badiou-ontology-multiplicity-and-event/)  
25. [\[Badiou and Science\] 1.1 Sets and Multiplicities \| by Glenn Gomes \- Medium](https://medium.com/badiou-and-science/badiou-and-science-1-1-sets-and-multiplicities-b25a7d470c8a)  
26. [The Parallax of Set and Relation \- Larval Subjects . \- WordPress.com](https://larvalsubjects.wordpress.com/2006/08/12/the-parallax-of-set-and-relation/)  
27. [Daniel W. Smith, Mathematics and the Theory of Multiplicities: Badiou and Deleuze Revisited \- Reddit](https://www.reddit.com/r/Deleuze/comments/1r3aj1g/daniel_w_smith_mathematics_and_the_theory_of/)

