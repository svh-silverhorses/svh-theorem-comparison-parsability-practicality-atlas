# Theorem Benchmark 01 — Polynomial Beal, Integer Wronskian Walls & Lean 4 Formal Verification

> **Navigation:** [Repository Home](../README.md) &nbsp;|&nbsp; [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) &nbsp;|&nbsp; **Domain 1** &nbsp;|&nbsp; [Domain 2 →](02_Frey_Symplectic_and_Modular_Twist_Comparison.md)

This analysis compares **Domain 1** of the SVH research program (`svh-beal-conjecture`) against its two closest external mathematical benchmarks:
- **Pair 1A:** SVH's unconditional function-field Beal theorem (`ProofF.beal_polynomial_unconditional`) and `65/65` Lean 4 kernel-verified proof suite vs. **Mason–Stothers (1981/1984)**, **Mathlib4 (`Polynomial.flt_catalan`)**, and **Kevin Buzzard's Imperial College London `FLT` Lean 4 Blueprint**.
- **Pair 1B:** SVH's **Integer Wronskian No-Free-Lunch Wall** (Monograph III) vs. **Alexandru Buium's Arithmetic Differential Algebra & $p$-Derivations (1995–2005)**.

![Domain 1 Prerequisite Stack Depth vs Formal Verification Transparency](../figures/fig_02_prerequisite_stack_and_formalization_depth.svg)

---

## Pair 1A — Unconditional Polynomial Beal & `65/65` Lean 4 Suite vs. Mason–Stothers, Mathlib4 & Imperial `FLT`

### What Each Side Actually Proves

- **SVH (`P1A-SVH`):** In `lean4-formal-proofs/SvhBeal/ProofF_MathlibFLT_Hypergeometric.lean`, SVH proves `beal_polynomial_unconditional` in **20 lines of Lean 4** with **zero external hypotheses and zero `sorry`**: for every characteristic-0 field $k$, all $x, y, z \ge 3$, and pairwise coprime nonzero polynomials $A, B, C \in k[X]$ satisfying $A^x + B^y = C^z$, we must have $\deg A = \deg B = \deg C = 0$. The proof couples the elementary inequality $yz + zx + xy \le xyz$ directly into Mathlib4's `Polynomial.flt_catalan`. Across all seven modules (`SeriesI_Eisenstein.lean` through `ProofF_MathlibFLT_Hypergeometric.lean`, totaling `1,314` lines audited by `AuditAxioms.lean`), SVH machine-checks **65 theorems** using only the three standard Lean 4 axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **External Peers (`P1A-EXT`):** W. W. Stothers (1981) and R. C. Mason (1984) proved the foundational polynomial $abc$ inequality using Wronskians $W(a,b) = ab' - a'b$, establishing the engine behind every function-field Fermat–Catalan proof. The **Mathlib4** community formalized both `Mathlib/NumberTheory/FLT/MasonStothers.lean` and `Polynomial.flt_catalan` (plus FLT for $n = 3, 4$ and Michael Stoll's 2026 elliptic height parallelogram law). Meanwhile, **Imperial College London's `FLT` project** (led by Kevin Buzzard, EPSRC-funded, targeting 2029) is constructing the full 21st-century modularity, Galois-representation, and Ribet level-lowering infrastructure inside Lean 4 / Mathlib.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P1A-SVH`) | External (`P1A-EXT`) | Exact Difference ($\text{SVH} - \text{Ext}$) | Why the Numbers Fall Here |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D2` (`0.800`) | `D4` (`0.400`) | `+0.400` (`+12.0` $\mathcal{P}$) | SVH isolates a 20-line algebraic wrapper; Imperial `FLT` spans modularity and $p$-adic Hodge theory. |
| Structural Compactness ($L_{\text{eff}}$ / $p_2$) | `6` (`0.878`) | `180` (`0.422`) | `+0.456` (`+9.1` $\mathcal{P}$) | One short Lean module vs. a multi-year multi-author formal blueprint. |
| Verification Clarity ($p_3$) | `1.00` | `0.95` | `+0.05` (`+1.25` $\mathcal{P}$) | Both are Lean-anchored; SVH currently compiles with `0 sorry`, while Imperial `FLT` is still in active construction. |
| Constructive Trace ($p_4$) | `0.95` | `0.72` | `+0.23` (`+5.75` $\mathcal{P}$) | Every SVH lemma runs immediately via `lake build` on a single laptop. |
| **Parsability ($\mathcal{P}$)** | **90.3** | 62.2 | **`+28.1` (SVH)** | SVH is dramatically easier to read, audit, and reproduce in one sitting. |
| **Practicality ($\mathcal{R}$)** | 87.5 | **88.8** | **`-1.2` (External)** | Mathlib4 + Imperial `FLT` win on ecosystem tooling (`0.98`) and universal reusability (`0.92`). |
| **Theoretical Depth ($\mathcal{T}$)** | 72.1 | **96.9** | **`-24.8` (External)** | **Crucial honesty:** SVH's 20-line proof *imports* Mathlib's `Polynomial.flt_catalan` (Mason–Stothers). External groups built the underlying engine and are tackling the 5 missing integer pillars. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **83.5** | 80.5 | **`+3.0` (SVH)** | SVH edges Balanced (`83.5`), Educator (`86.5` vs `74.0`), and Engineer (`84.8` vs `82.6`). |
| **Researcher Usefulness ($\mathcal{U}_{\text{geo}}$)** | 78.3 | **88.7** | **`-10.4` (External)** | External strictly dominates frontier research depth and long-term formalization impact. |

**Honest Verdict on Pair 1A:** SVH's `65/65` Lean 4 suite is an unusually clean, fast-auditing formalization exemplar (landing on the **3D Pareto Frontier** at `90.3 / 87.5 / 72.1`) AND contributes an honest diagnostic asset that benefits the entire community: its **5-Pillar Mathlib4 Chasm Audit** across all `8,762` `.olean` modules proves quantitatively why integer Beal proofs cannot yet be formalized end-to-end (0 files for Tate's algorithm, Ribet level lowering, Halberstadt/symplectic criteria, Quadratic Chabauty, or hypergeometric motives). At the same time, SVH's polynomial Beal proof stands directly on Mathlib4's shoulders — meaning **Mathlib4 + Imperial `FLT` hold the irreplaceable foundational crown**, while SVH excels as a self-contained, immediately runnable formalization layer.

---

## Pair 1B — SVH Integer Wronskian No-Free-Lunch Wall vs. Buium $p$-Derivations & Jet Spaces

### What Each Side Actually Proves

- **SVH (`P1B-SVH`):** Monograph III (*Integer Wronskians and the No-Free-Lunch Wall of the abc Conjecture*) formalizes the exact structural barrier preventing Mason–Stothers from porting to $\mathbb{Z}$: no operator $D : \mathbb{Z} \to \mathbb{Z}$ can simultaneously preserve **additivity**, the **Leibniz rule**, and an **Archimedean height drop**. Specifically:
  - The classical **arithmetic derivative** ($p' = 1$, $(ab)' = a'b + ab'$) obeys Leibniz but shatters additivity ($a + b = c \not\Rightarrow a' + b' = c'$).
  - **Buium's $p$-derivation** $\delta_p(x) = \frac{x - x^p}{p}$ preserves $p$-adic structure and a modified sum rule, but suffers catastrophic Archimedean carry explosion: on Eric Reyssat's famous high-quality $abc$-triple ($2 + 3^{10}\cdot 109 = 23^5$), SVH computes an explicit $p$-Wronskian magnitude $\lvert W_{2,3} \rvert \approx 10^{155.5}$, destroying any naive polynomial-style height comparison.
- **External Peer (`P1B-EXT`):** **Alexandru Buium** (1995–2005, *Arithmetic Differential Equations*, AMS Surveys 118) invented $p$-derivations $\delta_p$ and **arithmetic jet spaces** specifically to build a full differential-algebraic geometry over $\mathbb{Z}_p$ — NOT to replicate naive Archimedean height bounds. Buium's framework delivered genuine breakthroughs in Diophantine geometry, including new proofs and effective bounds for the **Manin–Mumford conjecture** and differential-modular Chabauty methods.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P1B-SVH`) | Buium (`P1B-EXT`) | Exact Difference ($\text{SVH} - \text{Ext}$) | Key Analytical Reason |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D2` (`0.800`) | `D5` (`0.200`) | `+0.600` (`+18.0` $\mathcal{P}$) | Undergraduate algebra + concrete arithmetic vs. formal schemes and $p$-jet spaces. |
| **Parsability ($\mathcal{P}$)** | **82.5** | 45.4 | **`+37.1` (SVH)** | Second-largest parsability win across all 10 pairs. |
| **Practicality ($\mathcal{R}$)** | **82.5** | 49.5 | **`+33.0` (SVH)** | Explicit computable obstruction & Reyssat numerical counter-test vs. abstract scheme theory. |
| **Theoretical Depth ($\mathcal{T}$)** | 64.2 | **89.6** | **`-25.5` (External)** | Buium created an entire branch of arithmetic geometry with positive Diophantine theorems. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **76.5** | 57.4 | **`+19.1` (SVH)** | SVH wins Balanced, Educator (`+27.8`), Engineer (`+23.9`), and even edges Nash Researcher (`+1.2`) due to Buium's steep AM–GM parsability/practicality penalty. |

**Honest Verdict on Pair 1B:** SVH's No-Free-Lunch Wall is vastly more **parsable and pedagogically practical** for anyone asking "Why does Mason–Stothers prove Beal in 10 lines for polynomials yet fail completely over $\mathbb{Z}$?" — saving students and independent researchers years of futile attempts to invent an integer derivative. Conversely, **Buium's theory has far greater positive research depth** because it transcends Archimedean norms altogether to extract deep $p$-adic finiteness theorems on abelian varieties.

---

## Domain 1 Summary & Joint Pipeline Gain

- **Best for Learning & Fast Formal Auditing:** SVH (`P1A-SVH` at `90.3` $\mathcal{P}$, `P1B-SVH` at `82.5` $\mathcal{P}$).
- **Best for Deep Foundational Machinery:** Mathlib4 / Imperial `FLT` (`96.9` $\mathcal{T}$) and Buium (`89.6` $\mathcal{T}$).
- **Joint Composite Balanced Usefulness:** Composing SVH's clean formalization templates + 5-Pillar Gap Audit with Mathlib4 / Imperial `FLT` lifts Pair 1A Balanced Nash Utility to **`90.4`** (`+6.9` over SVH alone, `+9.9` over External alone).
