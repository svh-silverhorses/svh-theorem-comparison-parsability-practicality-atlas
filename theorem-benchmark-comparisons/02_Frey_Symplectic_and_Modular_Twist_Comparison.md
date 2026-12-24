# Theorem Benchmark 02 — Frey Curves, Symplectic Kills & Modular Curve Closures

> **Navigation:** [← Domain 1](01_Polynomial_Beal_and_Formal_Verification_Comparison.md) &nbsp;|&nbsp; [Repository Home](../README.md) &nbsp;|&nbsp; [Methodology Guide](../GUIDE_Methodology_and_Scoring_Derivations.md) &nbsp;|&nbsp; **Domain 2** &nbsp;|&nbsp; [Domain 3 →](03_Proof_Collision_Szpiro_and_CRT_Sieve_Comparison.md)

This analysis evaluates **Domain 2** — the arithmetic geometry core targeting Gate 2 Beal signatures $A^3 + B^4 = C^p$ (especially $p = 11$ and the post-2026 #1 open unconditional signature $p = 13$):
- **Pair 2A:** SVH **Approach `A03`** ($4 \mid A$ good-at-2 model, unconditional `6 → 3` non-CM twist halving, Halberstadt Kodaira $\mathrm{III}^{\ast}$ mod-8 contradiction, global symplectic kill transferring verbatim to all $p \equiv 11, 13 \pmod{24}$, all kernel-verified in Lean 4 `ProofE` & `ProofF`) vs. **Freitas–Naskręcki–Stoll (*Compos. Math.* 2020)**, **Billerey–Chen–Dieulefait–Freitas** symplectic criteria, **Kraus–Oesterlé (1992)**, and **Halberstadt (1998)**.
- **Pair 2B:** SVH **`ProofB` (`Z_0(11) → 11a1 × E_396` Bi-Elliptic Collapse)** & **`A08` (`X_ns^+(11)` Cusp-Polynomial Mod-2/3 Audit)** vs. **Balakrishnan–Dogra–Müller–Tuitman–Vonk (*Annals of Math.* 2019, Explicit Quadratic Chabauty on $X_s^+(13)$ )**, **Schoof–Tzanakis (2012)**, and **Manvir Jaswal (late-2026 preprints)**.

![Domain 2 Gate 2 Modular Symplectic and Twist Elimination Comparison](../figures/fig_03_modular_symplectic_and_twist_elimination_map.svg)

---

## Pair 2A — SVH Approach `A03` (`6 → 3` Lean Halving) vs. FNS (2020) & BCDF Symplectic Criteria

### What Each Side Actually Proves

- **SVH (`P2A-SVH`):** Starting from the six surviving level-`864` non-CM Frey curve twists for $A^3 + B^4 = C^p$ ($p \ge 5$ odd), SVH's `ProofE_A03_EisensteinPicard.lean` and `ProofF_MathlibFLT_Hypergeometric.lean` establish four crisp, zero-`sorry` Lean 4 theorems:
  1. **$4 \mid A$ Good-at-2 Model (`beal_3411_div4A_good_reduction_twist`):** For odd $B = 2m + 1$ and $A = 4k$, the $(-2)$-twist of the Frey curve admits the integral Weierstrass model $y^2 + y = x^3 + 3kx + m(m+1)$ with odd discriminant $\Delta = -27(64k^3 + B^4) \equiv 1 \pmod 2$, proving good reduction at $2$ and abelian inertia $\Phi_2 \cong C_2$ for **all** odd $p \ge 5$.
  2. **Kill #1 — `864a1^(-3)` (`beal_3411_kill_864a1_m3_symplectic_incompat` & `beal_3413_symplectic_and_window2_transfer`):** Because $1$ and $3$ are quadratic residues modulo $p$ while $2$ is a non-residue whenever $p \equiv 11, 13 \pmod{24}$, the 3-adic $\mathrm{Dic}_{12}$ inertia forces a symplectic isomorphism ($\sigma_3 = +1$) while the 2-adic $Q_8$ inertia forces an anti-symplectic isomorphism ($\sigma_2 = -1 \neq +1$). Eliminates `864a1^(-3)` **unconditionally across the infinite family $p \equiv 11, 13 \pmod{24}$**.
  3. **Kill #2 — `864c1^(+1)` (`beal_3411_kill_864c1_p1_root_numbers`):** Exact 4-twist 2-adic root-number separation contradicts `864c1^(+1)`'s signature $(+1, -1, +1, +1)$ at both $t = -1$ and $t = +2$.
  4. **Kill #3 — `864b1^(+2)` (`beal_3411_kill_864b1_p2_c6_mod8`):** Using Halberstadt's Kodaira $\mathrm{III}^{\ast}$ mod-8 formula, $u_4 \equiv 1 \pmod 4$ and $u_6 = 27B^2 \equiv 3 \pmod 8$ force $w_2 = -1 \neq +1$. Combined with the Window-2 lock $C \equiv 9 \pmod{16}$, SVH halves surviving non-CM twists unconditionally from **`6` down to `3`** (`864a1^(+2)`, `864b1^(-6)`, `864c1^(+2)`).
- **External Peers (`P2A-EXT`):** **Nuno Freitas, Bartosz Naskręcki, and Michael Stoll** (*Compos. Math.* **156**, 2020) solved the broader equation $x^2 + y^3 = z^{11}$ completely (which includes $A^3 + B^4 = C^{11}$ by setting $x = B^2$), pioneering general local symplectic criteria at $2$ and $3$ depending on $p \pmod{24}$ alongside **Nicolas Billerey, Imin Chen, Luis Dieulefait, and Freitas** (multi-Frey / symplectic criteria) and building on **Kraus–Oesterlé (1992)** and **Halberstadt (1998)**. To close the final surviving twists on $(2, 3, 11)$, FNS (2020) employed Elliptic Curve Chabauty and Selmer-group Chabauty over **degree-12 and degree-36 number fields**, making their complete $(2, 3, 11)$ resolution **conditional on the Generalized Riemann Hypothesis (GRH)**.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P2A-SVH`) | External (`P2A-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D3` (`0.600`) | `D4` (`0.400`) | `+0.200` (`+6.0` $\mathcal{P}$) | Elementary Weierstrass invariants + mod-8/11/13 arithmetic vs. Selmer-group Chabauty over degree-36 fields. |
| Verification Clarity ($p_3$) | `0.96` | `0.65` | `+0.31` (`+7.75` $\mathcal{P}$) | SVH's `6 → 3` algebraic core is Lean 4 kernel-verified (`0 sorry`) and GRH-free; FNS requires GRH for degree-36 class groups. |
| **Parsability ($\mathcal{P}$)** | **78.2** | 55.5 | **`+22.6` (SVH)** | First Lean 4 formalization of Halberstadt $\mathrm{III}^{\ast}$ and symplectic twist eliminations. |
| **Practicality ($\mathcal{R}$)** | **86.0** | 69.2 | **`+16.8` (SVH)** | Instant $O(1)$ congruence/Lean execution (`r2 = 0.90`) vs. heavy Magma degree-36 class-group bottlenecks (`r2 = 0.52`). |
| **Theoretical Depth ($\mathcal{T}$)** | 69.7 | **88.9** | **`-19.2` (External)** | **Honest limit:** FNS (2020) invented the modern symplectic classification and closed **all** of $(2, 3, 11)$ under GRH, whereas SVH leaves `3` non-CM twists open unconditionally and relies on Halberstadt's external local root-number classification. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **78.1** | 69.1 | **`+9.0` (SVH)** | SVH wins Balanced, Educator (`+15.4`), and Engineer (`+11.6`). |
| **Researcher Usefulness ($\mathcal{U}_{\text{geo}}$)** | 74.7 | **77.8** | **`-3.1` (External)** | External edges Researcher utility via broader peer-reviewed symplectic generality and full GRH closure. |

---

## Pair 2B — SVH `Z_0(11)` Bi-Elliptic Collapse & `A08` vs. BDMTV (2019 *Annals*) & Jaswal (2026)

### What Each Side Actually Proves

- **SVH (`P2B-SVH`):** In `ProofB_Z0_11.lean`, SVH formalizes all eight level-11 Riemann–Hurwitz cover genera ($g(X(11)) = 26$, $g(Z_0(11)) = 2$, $g(Y_{\mathrm{ns}}^+(11)) = 43$), constructs the exact tangent pencil on Cremona `11a1` $\cong X_0(11)$, derives the bi-elliptic genus-2 cover $Z_0(11): W^2 = u^6 + 60u^4 + 504u^2 + 1188$, and proves in Lean 4 (`z0_11_no_affine_rational_points`) that Kolyvagin's rank-0 determination for $E_{396}$ immediately forces $Z_0(11)(\mathbb{Q}) = \lbrace\infty_+, \infty_-\rbrace$ (since $u^2 = -8$ has no rational solution). In `ProofE`, Approach `A08` verifies that the Schoof–Tzanakis cusp polynomial $X^5 + 11X^4 + 33X^3 - 121X - 121$ on $X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1$ has zero roots mod $2$ and mod $3$, paired with a Mordell–Weil height sieve across $n = 1 \dots 50$ ($50 P_0$).
- **External Peers (`P2B-EXT`):**
  - **Balakrishnan, Dogra, Müller, Tuitman, and Vonk (*Annals of Mathematics* **189**, 2019)** achieved one of the defining arithmetic-geometry breakthroughs of the 21st century: using **Explicit Quadratic Chabauty** ($p$-adic heights + Coleman integration), they unconditionally proved that the genus-3 "Cursed Curve" $X_s^+(13) \cong X_{\mathrm{ns}}^+(13)$ has **exact rational point set of size 7** (`1` cusp + `6` CM points, zero non-CM rational points).
  - **Schoof & Tzanakis (2012)** derived the canonical integral-point model on $X_{\mathrm{ns}}^+(11)$.
  - **Manvir Jaswal (late-2026 preprints, pending peer review)** introduced refined isogeny-descent curves $Y^2 = X^5 + \beta$ targeting unconditional resolution of $x^2 + y^3 = z^n$ for $n \in \lbrace11, 17, 19\rbrace$ (bypassing FNS's degree-36 fields) and `arXiv:2611.25183` determining the 7 rational points on genus-511 $X_{\mathrm{ns}}^+(121)$. Critically, even in Jaswal's preprints, **$n = 13$ (`(3, 4, 13)`) remains GRH-conditional** — making `(3, 4, 13)` the #1 open unconditional Beal frontier.

### Head-to-Head Mathematical Derivation

| Metric | SVH (`P2B-SVH`) | External (`P2B-EXT`) | Delta ($\text{SVH} - \text{Ext}$) | Key Analytical Driver |
| :--- | :---: | :---: | :---: | :--- |
| Prerequisite Stack ($D_{\text{prereq}}$ / $p_1$) | `D3` (`0.600`) | `D5` (`0.200`) | `+0.400` (`+12.0` $\mathcal{P}$) | Bi-elliptic quadratic algebra + mod-2/3 polynomial check vs. non-abelian Chabauty–Kim $p$-adic heights. |
| **Parsability ($\mathcal{P}$)** | **75.4** | 49.9 | **`+25.5` (SVH)** | Every step of the `Z_0(11) → E_396` reduction is transparent and Lean-verified. |
| **Practicality ($\mathcal{R}$)** | **79.5** | 69.0 | **`+10.5` (SVH)** | Fast, portable Lean + Python audit vs. highly specialized $p$-adic Coleman integration pipelines. |
| **Theoretical Depth ($\mathcal{T}$)** | 62.1 | **95.8** | **`-33.7` (External)** | **Largest theoretical gap in the atlas:** BDMTV (2019) unconditionally resolved a 40-year open modular curve problem in *Annals of Math.*, whereas `Z_0(11)` passes Kolyvagin's rank-0 theorem as an external Lean hypothesis and cannot close rank-1 $X_{\mathrm{ns}}^+(11)$ unconditionally. |
| **Balanced Usefulness ($\mathcal{U}_{\text{geo}}$)** | **72.5** | 68.0 | **`+4.5` (SVH)** | SVH leads Balanced, Educator (`+13.7`), and Engineer (`+6.7`) due to high parsability. |
| **Researcher Usefulness ($\mathcal{U}_{\text{geo}}$)** | 68.0 | **80.0** | **`-12.0` (External)** | BDMTV (2019) dominates research utility overwhelmingly. |

---

## Domain 2 Complementarity Discovery: The `(3, 4, 13)` Joint Pipeline

Notice the extraordinary structural synergy between **BDMTV (2019)** and **SVH Approach `A03`**:
1. For `(3, 4, 11)`, the Cartan curve $X_{\mathrm{ns}}^+(11) \cong 121\mathrm{b}1$ has **rank 1** (infinitely many rational points), obstructing naive Chabauty.
2. For **`(3, 4, 13)`**, **BDMTV (2019)** ALREADY unconditionally sealed the Cartan modular curve $X_{\mathrm{ns}}^+(13)$ (`7` rational points, zero non-CM).
3. Simultaneously, **SVH `ProofF.beal_3413_symplectic_and_window2_transfer`** proves in Lean 4 that SVH's `864a1^(-3)` global symplectic kill AND Window-2 lock $C \equiv 9 \pmod{16}$ transfer verbatim to $p = 13$ (because $13 \equiv 13 \pmod{24}$).

Combining BDMTV's unconditional Cartan closure with SVH's Lean-checked `A03` twist kills lifts Pair 2B's Joint Composite Balanced Utility to **`81.4`** (`+8.9` over SVH alone, `+13.4` over External alone) — demonstrating why neither isolated stack is as strong as their union.
