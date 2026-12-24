# Reader's Guide — Mathematical Methodology & Scoring Derivations

> **Navigation:** [Repository Home](README.md) &nbsp;|&nbsp; [Domain 1](theorem-benchmark-comparisons/01_Polynomial_Beal_and_Formal_Verification_Comparison.md) &nbsp;|&nbsp; [Domain 2](theorem-benchmark-comparisons/02_Frey_Symplectic_and_Modular_Twist_Comparison.md) &nbsp;|&nbsp; [Domain 3](theorem-benchmark-comparisons/03_Proof_Collision_Szpiro_and_CRT_Sieve_Comparison.md) &nbsp;|&nbsp; [Domain 4](theorem-benchmark-comparisons/04_Hypergeometric_Motives_and_Rational_Series_Comparison.md) &nbsp;|&nbsp; [Domain 5](theorem-benchmark-comparisons/05_Argand_Clocks_Harmonics_and_Applied_Models_Comparison.md) &nbsp;|&nbsp; [Domain 6 Synthesis](theorem-benchmark-comparisons/06_Overall_Usefulness_Pareto_Frontier_and_Synthesis.md)

Comparing theorems across different eras, proof assistants, and subfields becomes subjective the moment evaluators rely on intuition alone. To eliminate hand-waving and prevent self-serving bias, every score in [`data/SVH_vs_Literature_Theorem_Comparison_Matrix.csv`](data/SVH_vs_Literature_Theorem_Comparison_Matrix.csv) is computed deterministically by [`scripts/build_comparative_atlas.rb`](scripts/build_comparative_atlas.rb) from explicit, bounded, open-formula equations.

---

## 1. Three Orthogonal Evaluation Pillars

Every theorem or framework $X$ is mapped to an observable feature vector in the unit hypercube and evaluated along three mathematically distinct axes normalized to $[0, 100]$:

1. **Parsability ($\mathcal{P}$)** — How rapidly, transparently, and unambiguously a human reader or formal proof kernel can read, verify, and trace $X$ from assumptions to conclusions.
2. **Practicality ($\mathcal{R}$)** — How directly $X$ can be computed, executed, taught, audited, or deployed in working software, classrooms, or engineering workflows today.
3. **Theoretical Scope & Unconditional Depth ($\mathcal{T}$)** — How much unconditional mathematical closure power, structural universality, and peer-reviewed foundational reach $X$ delivers.

Separating $\mathcal{T}$ from $\mathcal{P}$ and $\mathcal{R}$ is essential for mathematical honesty. Without $\mathcal{T}$, a simple high-school identity would appear superior to an *Annals of Mathematics* breakthrough. Without $\mathcal{P}$ and $\mathcal{R}$, a 140-page ineffective asymptotic bound would appear superior to a machine-checked Lean 4 inversion theorem or an interactive textbook workflow.

---

## 2. Exact Derivation of the Parsability Index ($\mathcal{P}$)

Let a theorem or framework $X$ have prerequisite stack tier $D_{\text{prereq}} \in \lbrace1, 2, 3, 4, 5\rbrace$ and effective self-contained proof length $L_{\text{eff}} \gt 0$ (measured in normalized core proof pages or self-contained formal steps):

| Tier $D_{\text{prereq}}$ | Minimum Mathematical Stack Required to Parse Full Proof | Normalized Score $p_1$ |
| :---: | :--- | :---: |
| **1** | High-school algebra, limits, Calculus 1, partial fractions | `1.00` |
| **2** | Undergraduate algebra, complex plane $\Phi$, modular arithmetic, basic probability | `0.80` |
| **3** | First-year graduate: elliptic curves, algebraic number fields, hypergeometric recurrences | `0.60` |
| **4** | Specialized arithmetic geometry: modular curves, Ribet level lowering, Chabauty–Coleman, BCM motives | `0.40` |
| **5** | Frontier machinery: Quadratic Chabauty–Kim, Shimura curve Arakelov heights, automorphy lifting, jet spaces | `0.20` |

Define the four sub-indices $p_1, p_2, p_3, p_4 \in [0, 1]$:

$$
p_1 = \frac{6 - D_{\text{prereq}}}{5}, \qquad p_2 = \frac{1}{1 + \alpha \ln\left(1 + \frac{L_{\text{eff}}}{L_0}\right)} \quad (\alpha = 0.65,\enspace L_0 = 25),
$$

where $p_3 \in [0, 1]$ measures **Verification & Axiom Transparency** (`1.00` = Lean 4 kernel-verified with zero `sorry` and standard axioms only; `0.85–0.94` = peer-reviewed proof or elementary identity with open reproducible code; `0.65–0.82` = peer-reviewed theorem relying on heavy CAS packages or deep unformalized machinery; `0.45–0.65` = GRH-conditional or unrefereed preprint), and $p_4 \in [0, 1]$ measures **Constructive Algorithmic Traceability** (`0.90–0.99` = explicit worked step-by-step recipe; `0.55–0.75` = semi-explicit CAS workflow; `0.25–0.45` = qualitative or ineffective existence proof).

The **Parsability Index** is then the convex combination:

$$
\mathcal{P}(X) = 100 \cdot \bigl(0.30\thinspace p_1 + 0.20\thinspace p_2 + 0.25\thinspace p_3 + 0.25\thinspace p_4\bigr).
$$

### Theorem M.1 (Parsability Gradient Law)

Holding $p_3$ and $p_4$ fixed, the exact partial derivatives of $\mathcal{P}$ with respect to prerequisite stack depth $D_{\text{prereq}}$ and effective length $L_{\text{eff}}$ are:

$$
\frac{\partial \mathcal{P}}{\partial D_{\text{prereq}}} = -6.0 \text{ points per tier}, \qquad
\frac{\partial \mathcal{P}}{\partial L_{\text{eff}}} = -\frac{20\alpha}{\left(1 + \alpha \ln\left(1 + \frac{L_{\text{eff}}}{L_0}\right)\right)^2 (L_0 + L_{\text{eff}})} \lt 0.
$$

**Proof:** Differentiating $30 \cdot \frac{6 - D_{\text{prereq}}}{5} = 36 - 6 D_{\text{prereq}}$ yields $-6.0$ identically. Applying the chain rule to $20 \cdot \bigl(1 + \alpha \ln(1 + L_{\text{eff}}/L_0)\bigr)^{-1}$ gives $-\frac{20\alpha}{(1 + \alpha \ln(1 + L_{\text{eff}}/L_0))^2} \cdot \frac{1/L_0}{1 + L_{\text{eff}}/L_0} = -\frac{20\alpha}{(1 + \alpha \ln(1 + L_{\text{eff}}/L_0))^2 (L_0 + L_{\text{eff}})} \lt 0$ for all $L_{\text{eff}} \gt 0$. Moreover, the magnitude decays as $O\bigl(L_{\text{eff}}^{-1} (\ln L_{\text{eff}})^{-2}\bigr)$, so lengthening a short 10-page proof costs far more parsability per page than extending an already 120-page treatise — matching real human reading friction. $\square$

---

## 3. Exact Derivation of the Practicality Index ($\mathcal{R}$)

The **Practicality Index** averages four equal-weight operational sub-indices $r_1, r_2, r_3, r_4 \in [0, 1]$:

$$
\mathcal{R}(X) = 100 \cdot \bigl(0.25\thinspace r_1 + 0.25\thinspace r_2 + 0.25\thinspace r_3 + 0.25\thinspace r_4\bigr),
$$

where:
- $r_1$ (**Explicit Constants & Zero $O(\cdot)$ Computability**): Explicit closed-form constants (`0.90–0.98`) vs. explicit but huge/subexponential bounds (`0.38–0.65`) vs. ineffective constants ("for sufficiently large $p$", `0.20–0.35`).
- $r_2$ (**Execution Efficiency & Scalability**): $O(1)$ SIMD register checks or closed-form formulas (`0.90–0.99`) vs. standard CAS / polynomial-time routines (`0.68–0.88`) vs. exponential class-group or high-genus $p$-adic height computations (`0.32–0.52`).
- $r_3$ (**Reproducible Tooling & Deployable Artifacts**): Open zero-dependency code, verified CSVs, Lean 4 CI, interactive 3D studio, or ubiquitous CAS libraries (`0.86–0.98`) vs. specialized Magma scripts (`0.65–0.78`) vs. prose-only research papers (`0.35–0.45`).
- $r_4$ (**Cross-Domain Transferability & Real-World Applications**): Applies across classrooms, operations research, optics, symbolic computation, or signal processing (`0.84–0.99`), transfers across infinite Diophantine congruence families (`0.68–0.82`), or targets a narrow isolated case (`0.50–0.62`).

---

## 4. Exact Derivation of Theoretical Scope & Unconditional Depth ($\mathcal{T}$)

To give full mathematical credit to unconditional frontier breakthroughs and universal canonical theories, we define:

$$
\mathcal{T}(X) = 100 \cdot \bigl(0.30\thinspace t_1 + 0.25\thinspace t_2 + 0.20\thinspace t_3 + 0.25\thinspace t_4\bigr),
$$

where $t_1$ measures **Unconditional Closure Power** over the target domain (e.g., closing an equation over $\mathbb{Z}$ unconditionally scores `0.95–0.98`, whereas a conditional bridge or computational floor scores `0.52–0.76`), $t_2$ measures **Mathematical Generality & Universality**, $t_3$ measures **Peer-Reviewed & Community Citation Validation** (`0.95–1.00` for *Annals* / *Inventiones* / Nobel-tier classics vs. `0.50–0.55` for newly published independent 2026 archives awaiting journal refereeing), and $t_4$ measures **Resolution of Deep Open Research Bottlenecks**.

Notice the built-in anti-bias safeguard: because SVH's 2026 archives are independent and newly released, every SVH framework receives an honest, conservative $t_3 \in [0.50, 0.55]$, preventing unrefereed independent work from ever being inflated above peer-reviewed *Annals* or *Inventiones* landmarks on $\mathcal{T}$.

---

## 5. Overall Usefulness ($\mathcal{U}$), Weighted AM–GM Balance Penalty & Pareto Dominance

For any reader priority vector $\mathbf{w} = (w_{\mathcal{P}}, w_{\mathcal{R}}, w_{\mathcal{T}})$ on the probability simplex ($w_{\mathcal{P}}, w_{\mathcal{R}}, w_{\mathcal{T}} \gt 0$, $w_{\mathcal{P}} + w_{\mathcal{R}} + w_{\mathcal{T}} = 1$), we compute **both** the Linear Weighted Utility and the **Nash / Cobb–Douglas Geometric Utility**:

$$
\mathcal{U}_{\text{lin}}(\mathbf{w}) = w_{\mathcal{P}}\mathcal{P} + w_{\mathcal{R}}\mathcal{R} + w_{\mathcal{T}}\mathcal{T}, \qquad
\mathcal{U}_{\text{geo}}(\mathbf{w}) = \mathcal{P}^{w_{\mathcal{P}}}\thinspace\mathcal{R}^{w_{\mathcal{R}}}\thinspace\mathcal{T}^{w_{\mathcal{T}}}.
$$

### Theorem M.2 (Weighted AM–GM Balance Penalty)

For every framework with strictly positive pillar scores $\mathcal{P}, \mathcal{R}, \mathcal{T} \gt 0$ and every interior simplex weight $\mathbf{w}$:

$$
0 \le \Delta_{\text{bal}}(\mathbf{w}) := \mathcal{U}_{\text{lin}}(\mathbf{w}) - \mathcal{U}_{\text{geo}}(\mathbf{w}),
$$

with equality if and only if $\mathcal{P} = \mathcal{R} = \mathcal{T}$.

**Proof:** Taking logarithms of $`\mathcal{U}_{\text{geo}}`$ and applying Jensen's inequality to the strictly concave function $\ln u$ yields:

$$
\ln \mathcal{U}_{\text{geo}} = w_{\mathcal{P}}\ln \mathcal{P} + w_{\mathcal{R}}\ln \mathcal{R} + w_{\mathcal{T}}\ln \mathcal{T} \le \ln\bigl(w_{\mathcal{P}}\mathcal{P} + w_{\mathcal{R}}\mathcal{R} + w_{\mathcal{T}}\mathcal{T}\bigr) = \ln \mathcal{U}_{\text{lin}},
$$

with strict inequality whenever the three pillar scores are not all equal. $\square$

**Why this matters:** $\mathcal{U}_{\text{geo}}$ naturally rewards *balanced* excellence and penalizes extreme lopsidedness. For instance, Pasten (2024) achieves $\mathcal{T} = 95.8$ alongside $\mathcal{P} = 44.2, \mathcal{R} = 45.2$: under the Balanced persona `(0.35, 0.35, 0.30)`, its linear score is `60.03`, whereas its Nash geometric score drops by `3.83` points to `56.20` because deep theory that is hard to parse and currently ineffective numerically suffers an operational bottleneck. Conversely, SVH's Gen-8 NEON mesh (`84.0 / 93.2 / 57.1`) pays a `2.18`-point Nash penalty (`79.77` linear down to `77.59` geometric) because raw hardware speed cannot substitute for an unconditional proof over $\mathbb{Z}$.

### Definition M.3 (Pareto Optimality & Joint Composite Pipeline)

A framework $X$ lies on the **3D $(\mathcal{P}, \mathcal{R}, \mathcal{T})$ Pareto Frontier** if no other framework $Y$ in the 20-entry catalog satisfies $\mathcal{P}(Y) \ge \mathcal{P}(X)$, $\mathcal{R}(Y) \ge \mathcal{R}(X)$, and $\mathcal{T}(Y) \ge \mathcal{T}(X)$ with at least one strict inequality (and analogously on the **2D $(\mathcal{P}, \mathcal{R})$ Pareto Frontier**). For any head-to-head pair $(S, E)$ combining an SVH framework $S$ and its closest external peer $E$, the **Joint Composite Pipeline** $C(S, E)$ models using both together:

$$
\mathcal{P}(C) = 0.96 \max\bigl(\mathcal{P}(S), \mathcal{P}(E)\bigr), \qquad
\mathcal{R}(C) = \max\bigl(\mathcal{R}(S), \mathcal{R}(E)\bigr), \qquad
\mathcal{T}(C) = \max\bigl(\mathcal{T}(S), \mathcal{T}(E)\bigr),
$$

where the explicit `0.96` factor charges a realistic `4%` dual-stack reading overhead for bridging two frameworks while capturing the best execution engine and deepest unconditional theorem from the combined workflow.

---

## 6. CSV Column Dictionary (`data/SVH_vs_Literature_Theorem_Comparison_Matrix.csv`)

| Column Group | Exact CSV Columns | Meaning |
| :--- | :--- | :--- |
| **Identity** | `ID`, `Pair`, `Domain`, `Side`, `Short_Name`, `Full_Name`, `Repo_or_Group`, `Verification_Status` | Unique code (`P1A-SVH` through `P5B-EXT`), pair index (`1A`–`5B`), side (`SVH` or `External`), and exact peer-review / formalization status. |
| **Parsability** | `D_Prereq`, `L_Eff`, `p1_Prereq`, `p2_Compact`, `p3_Verify`, `p4_Trace`, `Parsability_P` | Prerequisite tier `1..5`, effective proof length, four sub-indices, and exact derived $\mathcal{P} \in [0, 100]$. |
| **Practicality** | `r1_Explicit`, `r2_Speed`, `r3_Tooling`, `r4_Transfer`, `Practicality_R` | Explicitness, execution scalability, deployable artifacts, cross-domain transfer, and exact derived $\mathcal{R} \in [0, 100]$. |
| **Theory Depth** | `t1_Uncond`, `t2_General`, `t3_Validated`, `t4_Bottleneck`, `Theory_Depth_T` | Unconditional closure power, generality, peer-reviewed validation, bottleneck impact, and exact derived $\mathcal{T} \in [0, 100]$. |
| **Usefulness** | `U_Balanced_Lin/Geo`, `U_Educator_Lin/Geo`, `U_Engineer_Lin/Geo`, `U_Researcher_Lin/Geo` | Both Linear and Nash/Geometric Overall Usefulness scores across all four reader personas. |
| **Frontier & Citation** | `Pareto_2D_PR`, `Pareto_3D_PRT`, `Primary_Citation` | Exact Pareto membership flags (`YES`/`NO`) and verified primary bibliographic source. |
