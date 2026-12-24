# Theorem Benchmark 03 — Proof-Collision Inversion, Effective `abc` & High-Throughput CRT Sieves

> **Navigation:** [← Domain 2](02_Frey_Symplectic_and_Modular_Twist_Comparison.md) &nbsp;|&nbsp; [Repository Home](../README.md) &nbsp;|&nbsp; [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) &nbsp;|&nbsp; **Domain 3** &nbsp;|&nbsp; [Domain 4 →](04_Hypergeometric_Motives_and_Rational_Series_Comparison.md)

This analysis evaluates **Domain 3** — the sharpest contrast in the entire atlas between **exact, zero $O(\cdot)$ conditional inversion bridges + ultra-high-throughput SIMD hardware certification** on the SVH side and **unconditional analytic `abc` breakthroughs + distributed/computer-assisted Diophantine records** on the external side:
- **Pair 3A:** SVH **Exact Zero $O(\cdot)$ Proof-Collision Inversion** (`ProofD_Collision.lean` & `ProofE`) vs. **Héctor Pasten (2024 *Invent. Math.* & *JNT* Shimura-Curve Subexponential `abc`)** and **Stewart–Yu (1991/2001)**.
- **Pair 3B:** SVH **Gen-8 Division-Free 256-Bit ARM64 NEON CRT Mesh** (`3.90 T/s` peak, `482T+` checks across `174/174` open signatures, $M \le 10^{54}$) vs. **Peter Norvig (2000) / Dan Vanderkam Beal Searches**, **`ABC@Home` (Bart de Smit / Leiden BOINC)**, and **`arXiv:2609.26996`** (2026 computer-assisted `(3, 5, 7)` proof preprint).

![Domain 3 Proof-Collision Inversion and Computational Sieve Frontier](../figures/fig_04_proof_collision_and_sieve_throughput_frontier.svg)

---

## Pair 3A — SVH Proof-Collision Inversion (`ProofD`) vs. Pasten (2024) & Stewart–Yu (2001)

### What Each Side Actually Proves

- **SVH (`P3A-SVH`):** Standard qualitative reductions from the $abc$ or Modified Szpiro conjecture to Beal's Conjecture discard explicit constants into unevaluated $O(\cdot)$ error terms. In `ProofD_Collision.lean` (8 kernel-verified Lean 4 theorems, 0 `sorry`), SVH eliminates every asymptotic constant completely:
  1. **Lower Vise Jaw (`Q_cube_ge`):** For $Q = a^2 + ab + b^2$ and $M = a + b$, exact AM–GM gives $Q \ge \frac{3}{4} M^2 \implies Q^3 \ge \frac{27}{64} M^6$.
  2. **Exact $2^{12}$ Cancellation (`exact_2_pow_12_cancellation`):** On the tightest surviving 2-adic branch ($k = 3$: $c_4 = 16Q$, $N = 4R$), substituting into a restricted Modified Szpiro bound $(16Q)^3 \le C_0 (4R)^{6+\eta}$ cancels $16^3 = 4^6 = 4096 = 2^{12}$ identically, yielding $M^6 \le \frac{64}{27} 4^{\eta} C_0 R^{6+\eta}$.
  3. **Logarithmic Proof-Collision Inversion (`proof_collision_log10_closure`):** Combining $R \lt M^{S_{\max}}$ with a computational lower floor $M \ge M_{\text{floor}}$ proves that whenever $6 - S_{\max}(6 + \eta) \gt 0$, **any** restricted Modified Szpiro constant satisfying

$$
\log_{10} C_0 \le \bigl(6 - S_{\max}(6 + \eta)\bigr)\log_{10} M_{\text{floor}} - \log_{10}\left(\frac{64}{27}\cdot 4^{\eta}\right)
$$

forces every counterexample strictly below $M_{\text{floor}}$, closing the signature. In `ProofE.gen8_tier3_and_post33p_collision_bounds`, Lean integer-power arithmetic certifies with zero floating-point error that at $6 + \eta = 8$:
  - **Tier 3 `(3, 5, 7)`** ($S = \frac{71}{105}$, $M_{\text{floor}} = 10^{38.5}$) closes for every $C_0 \le 10^{21.15}$.
  - **Post-2026 Frontier `(3, 4, 13)`** ($S = \frac{103}{156}$, $M_{\text{floor}} = 10^{40.0}$, critical exponent $\frac{936}{103} \approx 9.0874$) closes for every $C_0 \le 10^{27.14}$.
- **External Peers (`P3A-EXT`):** **Cameron Stewart and Kunrui Yu** (1991, 2001) established the classic unconditional subexponential bounds toward $abc$ using Baker's theory of linear forms in logarithms. In **2024**, **Héctor Pasten** published two landmark papers — *"Shimura curves and the abc conjecture"* (*J. Number Theory* **254**, 2024) and *"The largest prime factor of n^2 + 1 and improvements on subexponential ABC"* (*Inventiones Mathematicae* **236**, 2024) — overcoming the lack of $q$-expansions on Shimura curves via CM points, Arakelov geometry, and Galois representations to deliver the **first major unconditional improvement to subexponential $abc$ bounds in 23 years** (and sharpening Chowla's 1934 bound on $P^+(n^2 + 1)$ ).

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P3A-SVH`) | Pasten / SY (`P3A-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D2` (`0.800`) | `D5` (`0.200`) | `+0.600` (`+18.0` $\mathcal{P}$) | Elementary AM–GM + logarithms vs. Shimura curve Arakelov heights & transcendental number theory. |
| **Parsability ($\mathcal{P}$)** | **88.5** | 44.2 | **`+44.3` (SVH)** | **Largest parsability victory in the entire 10-pair atlas.** |
| **Practicality ($\mathcal{R}$)** | **92.0** | 45.2 | **`+46.8` (SVH)** | **Largest practicality victory in the atlas:** zero $O(\cdot)$ Lean-certified explicit constants (`r1 = 0.98`) vs. subexponential $\exp(\mathrm{rad}^{\varepsilon})$ bounds (`r1 = 0.38`) that cannot close any numerical Beal exponent today. |
| **Theoretical Depth ($\mathcal{T}$)** | 65.5 | **95.8** | **`-30.4` (External)** | **Critical mathematical distinction:** Pasten proves **unconditional theorems over $\mathbb{Z}$** (*Invent. Math.* 236). SVH's Proof-Collision Inversion is an **exact conditional transfer bridge** — it cannot close $\mathbb{Z}$ until an external analytic theorem supplies a polynomial bound $c_4^3 \le C_0 N^8$. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **82.0** | 56.2 | **`+25.7` (SVH)** | SVH leads Balanced (`+25.7`), Educator (`+35.6`), and Engineer (`+32.8`). |
| **Researcher Usefulness ($`\mathcal{U}_{\text{lin}}`$ / $`\mathcal{U}_{\text{geo}}`$)** | `77.7` lin / **74.6** geo | **75.4** lin / 70.7 geo | `+2.3` lin / **`+3.9` geo** | Notice the instructive AM–GM effect: Pasten dominates $\mathcal{T}$ by `+30.4`, yet its steep parsability and computability penalties (`44.2`, `45.2`) pull its Nash Researcher score below SVH's balanced `74.6`. Under pure $\mathcal{T}$-only ranking (`w_T = 1.0`), Pasten wins `95.8` to `65.5`. |

---

## Pair 3B — SVH Gen-8 ARM64 NEON Mesh vs. Norvig, `ABC@Home` & `arXiv:2609.26996`

### What Each Side Actually Achieves

- **SVH (`P3B-SVH`):** `svh_gen8_adaptive_mesh.cpp` and `fractal_crt_neon_u256.cpp` implement a **division-free 256-bit ARM64 NEON SIMD Chinese Remainder Theorem (CRT) sieve** achieving **3.90 trillion checks per second (`3.90 T/s`) peak** on an 8-thread Apple Silicon workstation (`2.30–3.90 T/s` on `(4, 5, z)` and `(5, 5, 11)` via 6-prime CRT-2 modulus $m_0 = 18{,}970{,}640$ with `0.0337%` stage-0 survival; `430–811 B/s` on cubic `(3, 4, z)` / `(3, 5, z)` signatures). Across `174/174` open Beal signatures and `482T+` cumulative checks (`23.86T` checks on `(3, 4, 13)` to $10^{40.0}$ in `29.4 s`; `28.01T` checks on `(4, 5, 23)` to $10^{54.0}$ in `7.18 s`), it logs **0 coprime hits** and **100% assertion passes** (`svh_closure_audit_results.json`: `629` DB rows, `1,283` checked invariants, `0` anomalies).
- **External Peers (`P3B-EXT`):**
  - **Peter Norvig (2000)** and **Dan Vanderkam** pioneered hash-table and modular-arithmetic Beal counterexample searches (checking bases and exponents up to `1,000` and beyond), establishing the classic algorithmic template.
  - **`ABC@Home` (Bart de Smit, Leiden University BOINC)** harnessed thousands of volunteer CPUs to find **every $abc$-triple with $c \lt 2^{63} \approx 9.22 \times 10^{18}$** (cataloging `23.8` million triples and validating empirical quality records across the full integer line, not restricted to fixed Beal exponent tuples).
  - **`arXiv:2609.26996` (Sept 2026 preprint, pending peer review)** takes computation from bounded searching to a **computer-assisted proof** targeting unconditional closure of $x^3 + y^5 = z^7$ via Fano resolvents, genus-3 plane quartics over $\mathbb{Q}(\sqrt{-7})$, and Hilbert modular level lowering over $\mathbb{Q}(\sqrt{5})$ with Hecke checks at $q = 29$.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P3B-SVH`) | External (`P3B-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| **Parsability ($\mathcal{P}$)** | **84.0** | 65.9 | **`+18.1` (SVH)** | Self-contained C++/NEON source + full JSON telemetry vs. distributed BOINC infrastructure + complex septic-field Fano resolvents. |
| **Practicality ($\mathcal{R}$)** | **93.2** | 80.5 | **`+12.8` (SVH)** | **Highest execution speed score (`r2 = 0.99`) in the entire atlas** (`3.90 T/s` single-machine vs. cluster/BOINC). |
| **Theoretical Depth ($\mathcal{T}$)** | 57.1 | **78.7** | **`-21.6` (External)** | **Honest limit:** A finite search up to $10^{54}$ can never prove non-existence for all integers on its own, whereas `ABC@Home` mapped the complete unconditional $abc$ landscape below $2^{63}$ and `arXiv:2609.26996` aims to prove `(3, 5, 7)` for *all* integers. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **77.6** | 74.5 | **`+3.0` (SVH)** | SVH leads Balanced (`+3.0`), Educator (`+9.9`), and Engineer (`+6.1`). |
| **Researcher Usefulness ($\mathcal{U}_{\text{geo}}$)** | 68.4 | **77.1** | **`-8.7` (External)** | External leads Researcher utility because complete $abc$ databases and full computer-assisted proofs yield unconditional mathematical facts. |

---

## Domain 3 Synthesis: Why Both Halves Need Each Other

Domain 3 exposes the cleanest division of labor in modern Diophantine research:
- **SVH's Proof-Collision Inversion + Gen-8 NEON Mesh** already delivers a ready-made, Lean-certified "landing strip" — the moment analytic number theory proves a single effective polynomial Szpiro bound $c_4^3 \le C_0 N^8$ with $C_0 \le 10^{21.15}$ (or $10^{27.14}$ on `(3, 4, 13)`), SVH's engine triggers immediate closure across the frontier simultaneously.
- **Pasten (2024)** proved the deepest unconditional analytic progress toward that exact landing strip, yet remains separated from polynomial $N^8$ by the exponential-to-polynomial chasm.

Composing SVH's exact zero $O(\cdot)$ inversion engine with Pasten's analytic direction yields a Pair 3A Joint Composite Balanced Utility of **`90.6`** — a **`+34.4`-point jump** over Pasten alone and **`+8.6`** over SVH alone.
