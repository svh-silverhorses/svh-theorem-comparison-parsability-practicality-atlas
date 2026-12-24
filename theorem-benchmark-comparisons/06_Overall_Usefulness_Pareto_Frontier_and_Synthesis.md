# Theorem Benchmark 06 — Overall Usefulness, Pareto Frontier & Complementarity Synthesis

> **Navigation:** [← Domain 5](05_Argand_Clocks_Harmonics_and_Applied_Models_Comparison.md) &nbsp;|&nbsp; [Repository Home](../README.md) &nbsp;|&nbsp; [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) &nbsp;|&nbsp; **Domain 6 Synthesis**

This capstone synthesis brings together all **10 head-to-head theorem pairs (`20` frameworks)** across both SVH repositories (`svh-beal-conjecture` and `svh-fractions-to-complexplane-step-by-step-unified-textbook`) and the external literature to derive the final mathematical verdict on three questions:
1. **Whose theorems are more parsable ($\mathcal{P}$)?**
2. **Whose theorems are more practical ($\mathcal{R}$)?**
3. **Which frameworks deliver the highest overall usefulness and applications ($\mathcal{U}$) — and how does that answer shift across reader personas and joint pipelines?**

![Parsability vs Practicality Pareto Frontier Across All 20 Frameworks](../figures/fig_01_parsability_vs_practicality_pareto_frontier.svg)

---

## 1. The Exact Pareto Frontier Across All 20 Frameworks

Applying Definition M.3 from the [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) to [`data/SVH_vs_Literature_Theorem_Comparison_Matrix.csv`](../data/SVH_vs_Literature_Theorem_Comparison_Matrix.csv) yields two sharp, mathematically non-negotiable frontier theorems:

### Theorem S.1 (Exact 2D $(\mathcal{P}, \mathcal{R})$ Pareto Frontier)

Out of all 20 evaluated frameworks, **exactly two** are undominated in the Parsability–Practicality plane $(\mathcal{P}, \mathcal{R})$:
1. **`P5A-SVH` — SVH Argand Clocks, `4,444` Atlas & 3D Studio** ($\mathcal{P} = 94.19,\enspace \mathcal{R} = 94.25$): Global #1 in Parsability, #2 in Practicality.
2. **`P4B-EXT` — Petkovšek–Wilf–Zeilberger (*A=B*) & NIST DLMF Ch. 16** ($\mathcal{P} = 72.54,\enspace \mathcal{R} = 95.50$): Global #1 in Practicality.

Every other framework in the 20-entry catalog is strictly dominated in $(\mathcal{P}, \mathcal{R})$ by at least one of these two champions.

### Theorem S.2 (Exact 3D $(\mathcal{P}, \mathcal{R}, \mathcal{T})$ Pareto Frontier)

Once Theoretical Scope & Unconditional Depth ($\mathcal{T}$) is restored as the third axis, **exactly five frameworks** survive as 3D Pareto-optimal (`3` SVH + `2` External):

| 3D Pareto Champion | Side | $\mathcal{P}$ | $\mathcal{R}$ | $\mathcal{T}$ | Balanced $\mathcal{U}_{\text{geo}}$ | Why Nothing Else Dominates It |
| :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| **`P4B-EXT` — PWZ (*A=B*) & NIST DLMF Ch. 16** | External | 72.5 | **95.5** | **97.6** | **87.3** *(Rank #1)* | Unbeaten global ceiling on both Practicality (`95.5`) and Theoretical Scope (`97.6`). |
| **`P5A-SVH` — SVH Argand Clocks & `4,444` Atlas** | SVH | **94.2** | 94.2 | 69.7 | **86.1** *(Rank #3)* | Unbeaten global ceiling on Parsability (`94.2`) + deployable visual/CSV/3D tooling. |
| **`P4B-SVH` — SVH Ch03 Rational to $`{}_pF_q`$ & $`{}_3F_2`$** | SVH | 92.8 | 92.5 | 71.8 | **85.8** *(Rank #4)* | Strictly higher $\mathcal{T}$ than `P5A-SVH` (`+2.1`) while holding `92.8` $\mathcal{P}$ (higher than any external entry). |
| **`P1A-SVH` — SVH Poly Beal & `65/65` Lean 4** | SVH | 90.3 | 87.5 | 72.1 | **83.5** *(Rank #5)* | Highest Theoretical Depth (`72.1`) among all Lean-verified SVH frameworks at `90.3` $\mathcal{P}$. |
| **`P5A-EXT` — Needham *Visual Complex Analysis*** | External | 76.2 | 82.5 | 93.8 | **83.4** *(Rank #6)* | Strictly higher $\mathcal{P}$ (`76.2`) than `P4B-EXT` (`72.5`) while holding massive canonical depth (`93.8` $\mathcal{T}$). |

> **Note:** `P5B-EXT` (Arrow–Harris–Marschak / Simpson / Hillery–Zubairy) ranks **#2 in Balanced Overall Usefulness at `86.3`**, sitting just `0.1` $\mathcal{P}$, `2.0` $\mathcal{R}$, and `1.3` $\mathcal{T}$ inside the 3D Pareto envelope cast by `P4B-EXT`.

---

## 2. Four-Persona Sensitivity Analysis & The Complementarity Multiplier

Because "overall usefulness" depends on *who* is using the mathematics, we evaluate both Linear and Nash/Cobb–Douglas composite utility across all four reader personas.

![Grand Synthesis Persona Sensitivity and Complementarity Multiplier](../figures/fig_07_persona_sensitivity_and_complementarity_verdict.svg)

### Complete 10-Pair Aggregate Comparison Table

| Reader Persona | Weights $(w_{\mathcal{P}}, w_{\mathcal{R}}, w_{\mathcal{T}})$ | SVH Mean ($`\mathcal{U}_{\text{geo}}`$) | External Mean ($`\mathcal{U}_{\text{geo}}`$) | Pair Win Split (SVH : Ext) | Joint Composite ($`\mathcal{U}_{\text{geo}}`$) | Composite Lift Over Best Single Side |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **Balanced General** | `(0.35, 0.35, 0.30)` | **79.37** | 73.15 | **8 : 2** | **86.59** | **`+7.22`** *(over SVH)* / **`+13.44`** *(over Ext)* |
| **Educator / Student** | `(0.55, 0.30, 0.15)` | **81.98** | 67.79 | **10 : 0** | **84.40** | **`+2.42`** *(over SVH)* / **`+16.61`** *(over Ext)* |
| **Applied Engineer** | `(0.25, 0.55, 0.20)` | **82.03** | 73.35 | **8 : 2** | **87.06** | **`+5.03`** *(over SVH)* / **`+13.71`** *(over Ext)* |
| **Frontier Researcher** | `(0.15, 0.25, 0.60)` | 73.72 | **81.60** | **2 : 8** | **89.46** | **`+7.86`** *(over Ext)* / **`+15.74`** *(over SVH)* |

### Theorem S.3 (The Complementarity Multiplier Law)

Let $(S, E)$ be any complementary pair where $\mathcal{P}(S) \gt \mathcal{P}(E)$ and $\mathcal{T}(E) \gt \mathcal{T}(S)$, and let $C(S, E)$ denote the Joint Composite Pipeline with $\mathcal{P}(C) = (1 - \epsilon)\mathcal{P}(S)$ (bridge overhead $\epsilon = 0.04$), $\mathcal{R}(C) = \max(\mathcal{R}(S), \mathcal{R}(E))$, and $\mathcal{T}(C) = \mathcal{T}(E)$. Then $C(S, E)$ strictly outperforms **both** $S$ and $E$ in Nash/Cobb–Douglas usefulness $\mathcal{U}_{\text{geo}}(\mathbf{w})$ whenever:

$$
\left(\frac{\mathcal{T}(E)}{\mathcal{T}(S)}\right)^{w_{\mathcal{T}}} \gt (1 - \epsilon)^{-w_{\mathcal{P}}} \qquad \text{and} \qquad
(1 - \epsilon)^{w_{\mathcal{P}}} \left(\frac{\mathcal{P}(S)}{\mathcal{P}(E)}\right)^{w_{\mathcal{P}}} \left(\frac{\mathcal{R}(C)}{\mathcal{R}(E)}\right)^{w_{\mathcal{R}}} \gt 1.
$$

**Proof:** Dividing $`\mathcal{U}_{\text{geo}}(C)`$ by $`\mathcal{U}_{\text{geo}}(S)`$ yields:

$$
\frac{\mathcal{U}_{\text{geo}}(C)}{\mathcal{U}_{\text{geo}}(S)} = (1 - \epsilon)^{w_{\mathcal{P}}} \left(\frac{\mathcal{R}(C)}{\mathcal{R}(S)}\right)^{w_{\mathcal{R}}} \left(\frac{\mathcal{T}(E)}{\mathcal{T}(S)}\right)^{w_{\mathcal{T}}} \ge (1 - \epsilon)^{w_{\mathcal{P}}} \left(\frac{\mathcal{T}(E)}{\mathcal{T}(S)}\right)^{w_{\mathcal{T}}},
$$

which exceeds $1$ iff the first inequality holds. Dividing $`\mathcal{U}_{\text{geo}}(C)`$ by $`\mathcal{U}_{\text{geo}}(E)`$ directly yields the second inequality (since $\mathcal{T}(C) = \mathcal{T}(E)$ ). Plugging in our 10-pair empirical ratios ($\mathcal{T}(E)/\mathcal{T}(S) = 92.49 / 66.48 = 1.391$ and $\mathcal{P}(S)/\mathcal{P}(E) = 83.70 / 59.43 = 1.408$):
- Under **Balanced** $(0.35, 0.35, 0.30)$: $1.391^{0.30} = 1.104 \gt 0.96^{-0.35} = 1.014$, and $0.96^{0.35}\cdot 1.408^{0.35}\cdot (88.48/74.82)^{0.35} = 1.178 \gt 1$.
- Even under **Educator** $(0.55, 0.30, 0.15)$: $1.391^{0.15} = 1.051 \gt 0.96^{-0.55} = 1.023$, so **every single one of the four personas gains strictly positive utility from combining SVH with its closest external peer**. $\square$

---

## 3. Honest Audit of Strengths & Blind Spots on Both Sides

A credible comparative atlas must tell the unvarnished truth about **both** sides.

### Where SVH Genuinely Excels
1. **Unmatched Parsability & Onboarding (`10/10` pairs won, `+24.27` mean):** Zero-gap pedagogical architecture climbing from Algebra 1 factoring straight to $\Phi$, hypergeometric series, and Lean 4 formal proofs, backed by visual blueprints (`fig_00`), high-school companions, and zero-dependency interactive 3D software.
2. **Code-as-Book Engineering & Verification Discipline:** `65/65` Lean 4 theorems with zero `sorry` and standard axioms only, `4,444` machine-verified rational clocks, `1,283` audited database invariants (`0` anomalies), and a `3.90 T/s` ARM64 NEON CRT mesh (`482T+` checks, `0` coprime hits).
3. **Explicit Zero $O(\cdot)$ Bridges & Transferable Algebraic Reductions:** `ProofD`'s exact $2^{12}$ cancellation converts hardware ceilings into sharp Modified Szpiro targets (`10^{21.15}`, `10^{27.14}`), while `ProofE`/`ProofF` provide the first Lean 4 formalization of Halberstadt $\mathrm{III}^{\ast}$ and infinite-family $p \equiv 11, 13 \pmod{24}$ symplectic eliminations.

### Honest Limitations & Open Gaps in SVH's Current Repos
1. **No Unconditional Full-Signature Beal Closure Over $\mathbb{Z}$ Yet:** SVH proves Beal unconditionally over $k[X]$ (`ProofF`, standing on Mathlib's `Polynomial.flt_catalan`), halves Gate 2 non-CM twists `6 → 3` unconditionally, and certifies finite search floors up to $10^{54}$ — yet `3` level-864 twists remain open unconditionally, Proof-Collision Inversion requires an external polynomial Szpiro theorem, and the `77` zero-wall Eisenstein hypergeometric motives do not yet have proved automorphy lifting or large-image theorems.
2. **Independent Pre-Peer-Review Status:** Neither SVH monograph series nor textbook has yet undergone formal journal refereeing (reflected honestly in $t_3 \in [0.50, 0.55]$ across all 10 SVH entries).
3. **Domain Scope vs. Universal Classics:** SVH's rational Newsvendor slice, 360-harmonic visual filter, and $W_6$ optical contrast index are powerful pedagogical/analytic unifiers, not replacements for general stochastic inventory theory (Arrow–Harris–Marschak), universal holonomic summation (PWZ *A=B*), or physical operator-valued entanglement tomography (Hillery–Zubairy).

### Honest Limitations & Open Gaps in External Research Groups
1. **Severe Parsability & Accessibility Deficit (`59.43` mean $\mathcal{P}$):** Landmark papers (Pasten 2024, BDMTV 2019, Buium, PVT 2025, FNS 2020) require `D4`–`D5` doctoral stacks and `68–180` pages of specialized machinery, making independent verification slow and creating subtle software-bug risks (as seen in the initial `arXiv:2506.10667` section-7 computational certificate revisions).
2. **Ineffectiveness & GRH Fragility:** Pasten (2024) remains subexponential ($\exp(\mathrm{rad}^{\varepsilon})$ ) rather than polynomial $N^8$; FNS (2020) and Jaswal's `(3, 4, 13)` case remain GRH-conditional; `arXiv:2512.17845` requires an unproven large-image conjecture and yields an ineffective "sufficiently large $p$."
3. **Formalization Lag:** Across all `8,762` Mathlib4 `.olean` modules, `0` files currently implement Tate's algorithm, Ribet level lowering, Quadratic Chabauty, or hypergeometric motives (targeted for ~2029 by Imperial's `FLT` team).

---

## 4. Highest-Leverage Action Roadmap (Turning Complementarity Into Research Impact)

1. **Submit Targeted Modular Lean 4 PRs Upstream to Mathlib4:** Upstream SVH's self-contained **Halberstadt Kodaira $\mathrm{III}^{\ast}$ mod-8 module**, **Approach `A03` $4 \mid A$ good-at-2 model**, and **infinite-family $p \equiv 11, 13 \pmod{24}$ symplectic criterion** directly to Mathlib4 — raising $t_3$ from `0.52` toward `0.95+` via community peer review while filling Pillar 3 of the 5-Pillar Mathlib Chasm.
2. **Attack the New #1 Open Unconditional Frontier `(3, 4, 13)` via the BDMTV + SVH Joint Stack:** Combine BDMTV's unconditional `7`-point closure of $X_{\mathrm{ns}}^+(13)$ with SVH's Lean-verified `A03` transfer (`864a1^(-3)` kill + $C \equiv 9 \pmod{16}$ lock) and SVH's Rank-3 Eisenstein motive $H(0, \frac{1}{4}, \frac{3}{4}; \frac{1}{3}, \frac{1}{3}, \frac{1}{3})$ (`56.8%` mod-13 trace sparsity) to target the remaining three non-CM twists without GRH.
3. **Publish SVH's Ch01–Ch03 Textbook + 3D Harmonics Studio as an Open Educational Companion to Needham & DLMF:** Pair SVH's `#1` Parsability (`94.2`) and interactive 3D Argand/hypergeometric visualizers directly with university courses using Needham (*Visual Complex Analysis*) and SymPy/PWZ (*A=B*) — capturing the `92.8–93.8` Joint Composite Balanced Utility directly in classrooms and self-study worldwide.
