# Theorem Benchmark 04 — Hypergeometric Motives & Rational-to-Hypergeometric Series

> **Navigation:** [← Domain 3](03_Proof_Collision_Szpiro_and_CRT_Sieve_Comparison.md) &nbsp;|&nbsp; [Repository Home](../README.md) &nbsp;|&nbsp; [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) &nbsp;|&nbsp; **Domain 4** &nbsp;|&nbsp; [Domain 5 →](05_Argand_Clocks_Harmonics_and_Applied_Models_Comparison.md)

Domain 4 bridges **both SVH repositories directly** — connecting the arithmetic-geometry **hypergeometric motives** of `svh-beal-conjecture` (`ProofC`, `ProofE`, `ProofF`) with the analytic **rational-to-hypergeometric series construction & Planck ${}_3F_2$ bounds** of `svh-fractions-to-complexplane-step-by-step-unified-textbook` (`Ch03` + High-School Companion):
- **Pair 4A:** SVH **77 Zero-Wall Eisenstein Hypergeometric Motives** ($\gamma = \sum \beta_j - \sum \alpha_j \in \mathbb{Z}$, Rank-3 `(3, 4, p)` and Rank-4 `(3, 5, p)` motives with $\gamma = 0$, mod-13 trace sparsity `56.8%`, Picard $A_2$ Wall & Darmon $C_5/C_7$ Node-Thickness Wall) vs. **Beukers–Cohen–Mellit (2015)**, **Roberts–Rodriguez Villegas / LMFDB Hypergeometric Motives**, **Pacetti–Villagra Torcomian (`arXiv:2512.17845`)**, and **Jaswal (2026 `(3, 3, p)` preprint)**.
- **Pair 4B:** SVH **Chapter 3 Universal Rational-to-Hypergeometric Algorithm** (Theorem 3.1 Single-Term Dichotomy, Twin-Disk Duality, Stage-4 Single-Pole Collapse, Reverse Index-Ratio Bridge & Sharp Planck Bounds for SVH ${}_3F_2$) vs. **Petkovšek–Wilf–Zeilberger (*A=B*, 1996)** and **Gauss (1812) / NIST DLMF Chapter 16**.

![Domain 4 Hypergeometric Motives and Rational-to-Hypergeometric Series Comparison](../figures/fig_05_hypergeometric_motives_and_rational_series_bridge.svg)

---

## Pair 4A — SVH Zero-Wall Eisenstein Motives vs. BCM (2015), LMFDB & PVT (2025)

### What Each Side Actually Proves

- **SVH (`P4A-SVH`):** First, in `ProofC_DarmonC5.lean` and `ProofE_A03_EisensteinPicard.lean`, SVH proves **two exact algebraic wall theorems** explaining why classical curve families stall on Gate 2 and Gate 3:
  1. **Gate 3 Node-Thickness Wall (`c7_global_divisibility_vs_node_thickness_wall`):** On Darmon's genus-3 Chebyshev curve $C_7$, all global discriminant exponents $(9, 15, 42)$ are divisible by $3$, yet the special-fiber $A_1$-node thicknesses $(3, 5, 7)$ remain pairwise coprime, preventing simultaneous radical stripping; similarly, `h357_single_node_taylor_at_2B2_over_A` proves $H_{3,5,7}: y^2 = x^5 + 20Bx^2 + 48A$ carries exact node thickness $7v_q(C)$.
  2. **Gate 2 Eisenstein Picard $A_2$ Cusp Wall (`picard_3411_a2_cusp_monodromy_wall`):** The genus-3 Picard curve $\mathcal{P}_{3,4,11}: y^3 = x^4 + 4Bx - 3A$ hits tame $C_6$ inertia at $q \mid C$ whenever $6 \nmid v_q(C)$ (since $6 \mid 11m \iff 6 \mid m$).
  To **bypass that $A_2$ cusp wall**, SVH's `ProofF.hypergeometric_zero_wall_monodromy_criterion` and discovery sieve catalog **77 zero-wall hypergeometric motives** obeying the unipotent pseudoreflection cancellation law $\gamma = \sum \beta_j - \sum \alpha_j \in \mathbb{Z}$, led by:
  - **SVH Rank-3 Eisenstein `(3, 4, p)` Motive:** $H\left(0, \frac{1}{4}, \frac{3}{4};\thinspace \frac{1}{3}, \frac{1}{3}, \frac{1}{3} \enspace\middle|\enspace -\frac{A^3}{B^4}\right)$ over $\mathbb{Q}(\sqrt{-3})$ ($\gamma = 0$), verified to `1.14e-12` $\mathbb{Z}[\omega]$-integrality via BCM Gauss sums, achieving **`96/169` (`56.8%`)** mod-13 trace coverage at $q = 157$ and Lean-certified Pigeonhole non-saturation $\le 35/169$ (`20.7%`) at $q = 37$ — shattering the 100% Kraus elliptic saturation wall.
  - **SVH Rank-4 Eisenstein `(3, 5, p)` Motive:** $H\left(\frac{1}{5}, \frac{2}{5}, \frac{3}{5}, \frac{4}{5};\thinspace 0, \frac{2}{3}, \frac{2}{3}, \frac{2}{3} \enspace\middle|\enspace -\frac{A^3}{B^5}\right)$ ($\gamma = 0$).
- **External Peers (`P4A-EXT`):**
  - **Frits Beukers, Henri Cohen, and Anton Mellit (2015)** established the rigorous finite-field hypergeometric trace formulas and motivic integrality framework that SVH's own BCM verification scripts implement.
  - **David P. Roberts and Fernando Rodriguez Villegas** systematized **Hypergeometric Motives (HGMs)** and populated thousands of explicit motives, Hodge structures, and $L$-functions in the **LMFDB**.
  - **Ariel Pacetti and Lucas Villagra Torcomian (`arXiv:2512.17845`, Dec 2025)** used the Rank-4 motive $H\left(\frac{1}{5}, \frac{2}{5}, \frac{3}{5}, \frac{4}{5};\thinspace 0, 0, \frac{1}{3}, \frac{2}{3}\right)$ ($\gamma = -1$) to prove — conditional on a standard large-image conjecture — that $x^5 + y^p + z^3 = 0$ has no nontrivial primitive solutions with $3 \nmid c$ for sufficiently large primes $p$.
  - **Manvir Jaswal (Oct 2026 Hexagon preprint, high scrutiny pending review)** applied Rank-3 Eisenstein motives $H(0,0,0; \frac{1}{3}, \frac{1}{3}, \frac{1}{3})$ ($\gamma = 1$) paired with Calegari–Emerton–Gee automorphy lifting to attack $x^3 + y^3 = z^n$.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P4A-SVH`) | External (`P4A-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| **Parsability ($\mathcal{P}$)** | **65.9** | 49.9 | **`+16.0` (SVH)** | Explicit Lean-checked $\gamma \in \mathbb{Z}$ law + readable mod-13 trace sparsity tables vs. multi-paper motivic cohomology & automorphy lifting. |
| **Practicality ($\mathcal{R}$)** | **79.5** | 74.5 | **`+5.0` (SVH)** | Open Python BCM trace sieve + concrete finite-prime sparsity bounds vs. ineffective "sufficiently large $p$" in `arXiv:2512.17845` (though LMFDB provides superb database tooling `r3 = 0.86`). |
| **Theoretical Depth ($\mathcal{T}$)** | 65.5 | **91.4** | **`-25.8` (External)** | **Honest limit:** SVH constructs candidate motives, checks $\gamma = 0$, BCM integrality, and trace sparsity, but does **not** prove automorphy lifting or large-image Galois theorems for its Rank-3/Rank-4 Eisenstein motives. BCM, RRV, and PVT built the theoretical foundation. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **70.3** | 68.8 | **`+1.4` (SVH)** | Near-tie on Balanced (`+1.4` SVH); SVH leads Educator (`+8.1`) and Engineer (`+2.8`). |
| **Researcher Usefulness ($\mathcal{U}_{\text{geo}}$)** | 68.8 | **79.3** | **`-10.5` (External)** | External clearly leads Frontier Research utility. |

---

## Pair 4B — SVH Ch03 Rational to $`{}_pF_q`$ & Planck $`{}_3F_2`$ vs. Petkovšek–Wilf–Zeilberger (*A=B*) & NIST DLMF Ch. 16

### What Each Side Actually Proves

- **SVH (`P4B-SVH`):** Chapter 3 of `svh-fractions-to-complexplane-step-by-step-unified-textbook` (paired with its plain-English *High-School Step-by-Step Companion*) turns arbitrary single-variable rational expressions into exact hypergeometric series or finite linear combinations of hypergeometric blocks starting from **Algebra 2 factoring and partial fractions**:
  1. **Theorem 3.1 (Single-Term Dichotomy for Möbius Maps):** $g(x) = \frac{ax + b}{cx + d}$ collapses into a single unshifted $`{}_1F_0`$ iff $a = 0$ (Class 08), a single $x$-shifted $`{}_1F_0`$ iff $b = 0$ (Class 02 Newsvendor $\phi(x) = \frac{x}{x + 1}$ and Bose–Einstein/Planck $\mu(t) = \frac{t}{1 - t}$), and whenever $a, b \neq 0$ splits canonically into the Calculus-anchored expansion $`g(x) = g(0) + g'(0)x\cdot {}_1F_0(1;\thinspace -;\thinspace x/p)`$ inside the unrolling bubble $\lvert z \rvert \lt \lvert p \rvert$, paired with the outer infinity series $`A + \frac{K}{z}\thinspace{}_1F_0(1;\thinspace -;\thinspace p/z)`$ for $\lvert z \rvert \gt \lvert p \rvert$ (Twin-Disk Duality).
  2. **Stage-4 Single-Pole Collapse & 4-Stage Universal Recipe:** Expands arbitrary multi-pole higher-degree rational functions $R(x) \in \mathbb{C}(x)$ via polynomial division and partial fractions into finite linear combinations of $`{}_1F_0`$ / $`{}_2F_1`$ pole blocks inside $\lvert x \rvert \lt \min_j \lvert p_j \rvert$, collapses strictly single-pole expressions $P(u)/(1 - u)^m$ ($\deg P \lt m$, $P(0) \neq 0$, index-polynomial roots $\alpha_j \notin \mathbb{Z}_{\le 0}$) into one single $`{}_{d+1}F_d`$ (for example $`\frac{1 + x}{(1 - x)^2} = {}_2F_1(1, \frac{3}{2};\thinspace \frac{1}{2};\thinspace x)`$ ), and explains why smooth $\frac{1}{1 + x^2}$ and $`\arctan x = x\cdot {}_2F_1(\frac{1}{2}, 1;\thinspace \frac{3}{2};\thinspace -x^2)`$ pop at $\lvert x \rvert = 1$ due to complex conjugate poles at $\pm i$ on $\Phi$.
  3. **Reverse Index-Ratio Bridge & Exact Planck Thermal Bounds for SVH $`{}_3F_2`$:** Inverting the cubic term ratio $r(m) = \frac{(m - 1/3)(m - 1/12)(m + 5/12)}{m^3} = 1 - \frac{7}{48m^2} + \frac{5}{432m^3}$ recovers SVH's Rank-3 analytic factor $`G(t) = {}_3F_2(\frac{2}{3}, \frac{11}{12}, \frac{17}{12};\thinspace 1, 1;\thinspace t)`$, proves the exact Beta-weighted thermal photon identity $G(t) = 1 + \mathbb{E}[\mu(tU)] + \frac{12}{5}\mathbb{E}[V(tU)]$, and locks the ratio strictly inside the sharp corridor $0.7892164650 \lt \frac{G(t) - 1}{\mu(t)} \lt \frac{187}{216} \approx 0.86574$ for all $t \in (0, 1)$.
- **External Peers (`P4B-EXT`):** **Marko Petkovšek, Herbert S. Wilf, and Doron Zeilberger** (*A=B*, 1996) revolutionized symbolic summation with **Gosper's algorithm**, **Zeilberger's creative telescoping**, **Wilf–Zeilberger (WZ) one-line proof certificates**, and **Petkovšek's `Hyper` algorithm** — deciding closed-form hypergeometric summability across all holonomic sequences. Together with **Gauss (1812)** and **NIST DLMF Chapter 16**, they constitute the global mathematical and computer-algebra standard embedded inside Mathematica, Maple, and SymPy.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P4B-SVH`) | PWZ (*A=B*) & DLMF (`P4B-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D1` (`1.000`) | `D3` (`0.600`) | `+0.400` (`+12.0` $\mathcal{P}$) | High-school Algebra 2 + AP Calculus entry vs. recurrence operators & holonomic algebra. |
| **Parsability ($\mathcal{P}$)** | **92.8** | 72.5 | **`+20.3` (SVH)** | Second-highest Parsability in the entire 20-framework atlas (3-Box decoder, Domino trick, worked numbers). |
| **Practicality ($\mathcal{R}$)** | 92.5 | **95.5** | **`-3.0` (External)** | **PWZ (*A=B*) + DLMF holds the #1 highest Practicality (`95.5`) of all 20 frameworks** — deployed globally in every major CAS. |
| **Theoretical Depth ($\mathcal{T}$)** | 71.8 | **97.6** | **`-25.8` (External)** | **#1 highest Theoretical Depth (`97.6`) in the atlas** — solves arbitrary holonomic hypergeometric identities universally. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | 85.8 | **87.3** | **`-1.5` (External)** | **External wins Overall Balanced Usefulness (`87.3` = #1 of all 20 frameworks)**, Engineer (`89.6` vs `88.0`), and Researcher (`92.9` vs `79.5`). |
| **Educator Usefulness ($\mathcal{U}_{\text{geo}}$)** | **89.2** | 82.4 | **`+6.8` (SVH)** | SVH strictly wins Classroom & Self-Taught Pedagogy (`89.2`, #2 Educator score overall). |

**Honest Verdict on Pair 4B:** Both `P4B-SVH` and `P4B-EXT` sit on the **3D $(\mathcal{P}, \mathcal{R}, \mathcal{T})$ Pareto Frontier** — and `P4B-EXT` (PWZ *A=B* & NIST DLMF Ch. 16) is the **#1 single most universally useful framework across all 20 entries in this entire repository (`87.3` Balanced Nash)**. Yet for teaching a high-school or early-undergraduate student what ${}_pF_q$ actually means and how rational functions unroll into hypergeometric series on $\Phi$, SVH Chapter 3 outperforms DLMF/PWZ by **`+20.3` Parsability points**. Composing SVH Ch03 as the visual on-ramp into PWZ *A=B* / DLMF creates the **#1 highest Joint Composite Balanced Utility in the entire atlas: `93.8`**.
