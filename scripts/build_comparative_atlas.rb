#!/usr/bin/env ruby
# frozen_string_literal: true

# ==============================================================================
# SVH Comparative Theorem Analysis — Deterministic Dataset & Vector SVG Engine
# Zero external gems required (stdlib CSV, FileUtils, REXML only).
#
# Derives Parsability (P), Practicality (R), Theoretical Scope (T), and
# Linear + Nash/Cobb-Douglas Overall Usefulness (U_lin, U_geo) across 10 exact
# head-to-head theorem pairs (20 frameworks) spanning BOTH SVH repositories vs.
# the closest-oriented external theorems and research groups.
# ==============================================================================

require "csv"
require "fileutils"
require "rexml/document"

ROOT = File.expand_path("..", __dir__)
DATA_DIR = File.join(ROOT, "data")
FIG_DIR  = File.join(ROOT, "figures")
FileUtils.mkdir_p(DATA_DIR)
FileUtils.mkdir_p(FIG_DIR)

# ------------------------------------------------------------------------------
# 1. Exact Mathematical Scoring Equations (Open-Formula, Dimensionless [0, 100])
# ------------------------------------------------------------------------------
# Parsability P = 100 * (0.30*p1 + 0.20*p2 + 0.25*p3 + 0.25*p4)
#   p1 = (6 - D_prereq) / 5.0                  [D_prereq in {1,2,3,4,5}]
#   p2 = 1.0 / (1.0 + 0.65 * Math.log(1.0 + L_eff / 25.0))
#   p3 = Verification & Axiom Transparency     [0..1]
#   p4 = Constructive Algorithmic Traceability [0..1]
#
# Practicality R = 100 * (0.25*r1 + 0.25*r2 + 0.25*r3 + 0.25*r4)
#   r1 = Explicit Constants & Zero-O(.) Computability
#   r2 = Execution Efficiency & Scalability
#   r3 = Reproducible Tooling & Deployable Artifacts
#   r4 = Cross-Domain Transferability & Real-World Applications
#
# Theoretical Scope & Unconditional Depth T = 100 * (0.30*t1 + 0.25*t2 + 0.20*t3 + 0.25*t4)
#   t1 = Unconditional Closure Power over Target Domain
#   t2 = Mathematical Generality & Structural Universality
#   t3 = Peer-Reviewed / Foundational Citation Validation
#   t4 = Resolution of Deep Open Bottlenecks
#
# Overall Usefulness U(w) across 4 Persona Simplex Vectors w = (wP, wR, wT):
#   Balanced General:     (0.35, 0.35, 0.30)
#   Educator / Student:   (0.55, 0.30, 0.15)
#   Applied Engineer:     (0.25, 0.55, 0.20)
#   Frontier Researcher:  (0.15, 0.25, 0.60)
# Both Linear U_lin = wP*P + wR*R + wT*T and Nash/Cobb-Douglas U_geo = P^wP * R^wR * T^wT
# (weighted AM-GM guarantees U_geo <= U_lin with strict balance penalty).
# ------------------------------------------------------------------------------

PERSONAS = {
  bal: { label: "Balanced General",    w: [0.35, 0.35, 0.30] },
  edu: { label: "Educator / Student",  w: [0.55, 0.30, 0.15] },
  eng: { label: "Applied Engineer",    w: [0.25, 0.55, 0.20] },
  res: { label: "Frontier Researcher", w: [0.15, 0.25, 0.60] }
}.freeze

def calc_scores(entry)
  p1 = (6.0 - entry[:d_prereq]) / 5.0
  p2 = 1.0 / (1.0 + 0.65 * Math.log(1.0 + entry[:l_eff].to_f / 25.0))
  p3 = entry[:p3]
  p4 = entry[:p4]
  big_p = 100.0 * (0.30 * p1 + 0.20 * p2 + 0.25 * p3 + 0.25 * p4)

  r1, r2, r3, r4 = entry[:r1], entry[:r2], entry[:r3], entry[:r4]
  big_r = 100.0 * (0.25 * r1 + 0.25 * r2 + 0.25 * r3 + 0.25 * r4)

  t1, t2, t3, t4 = entry[:t1], entry[:t2], entry[:t3], entry[:t4]
  big_t = 100.0 * (0.30 * t1 + 0.25 * t2 + 0.20 * t3 + 0.25 * t4)

  scores = {
    p1: p1, p2: p2, p3: p3, p4: p4, P: big_p,
    r1: r1, r2: r2, r3: r3, r4: r4, R: big_r,
    t1: t1, t2: t2, t3: t3, t4: t4, T: big_t
  }

  PERSONAS.each do |k, cfg|
    wp, wr, wt = cfg[:w]
    u_lin = wp * big_p + wr * big_r + wt * big_t
    u_geo = (big_p**wp) * (big_r**wr) * (big_t**wt)
    scores[:"u_#{k}_lin"] = u_lin
    scores[:"u_#{k}_geo"] = u_geo
    scores[:"gap_#{k}"]   = u_lin - u_geo
  end
  entry.merge(scores)
end

# ------------------------------------------------------------------------------
# 2. The 10 Exact Head-to-Head Pairs (20 Theorems / Frameworks)
#    Strictly grounded in our full read of BOTH SVH repos and verified literature
# ------------------------------------------------------------------------------
RAW_ENTRIES = [
  # --- DOMAIN 1: Function-Field Beal, Wronskian Walls & Lean 4 Formalization ---
  {
    id: "P1A-SVH", pair: "1A", domain: "D1: Formal Verification & Function Fields",
    side: "SVH", repo_or_group: "svh-beal-conjecture (ProofF + 65/65 Lean 4)",
    short_name: "SVH Poly Beal & 65 Lean Proofs",
    full_name: "SVH Unconditional Polynomial Beal (ProofF) & 65/65 Lean 4 CI Suite",
    status: "Unconditional in k[X] + 65 Lean 4 kernel theorems (0 sorry)",
    d_prereq: 2, l_eff: 6, p3: 1.00, p4: 0.95,
    r1: 0.95, r2: 0.92, r3: 0.95, r4: 0.68,
    t1: 0.92, t2: 0.72, t3: 0.55, t4: 0.62,
    citation: "Pyles (2026), ProofF_MathlibFLT_Hypergeometric.lean & AuditAxioms.lean, Zenodo 10.5281/zenodo.25140123",
    dx: -16, dy: -16
  },
  {
    id: "P1A-EXT", pair: "1A", domain: "D1: Formal Verification & Function Fields",
    side: "External", repo_or_group: "Mason (1984) / Stothers (1981) / Imperial FLT & Mathlib4",
    short_name: "Mason-Stothers & Imperial FLT/Mathlib4",
    full_name: "Mason-Stothers Polynomial abc, Mathlib4 Polynomial.flt_catalan & Imperial FLT Blueprint",
    status: "Foundational peer-reviewed theorem + community Lean 4 Mathlib infrastructure",
    d_prereq: 4, l_eff: 180, p3: 0.95, p4: 0.72,
    r1: 0.85, r2: 0.80, r3: 0.98, r4: 0.92,
    t1: 0.96, t2: 0.98, t3: 0.98, t4: 0.96,
    citation: "Stothers (1981); Mason (1984); Buzzard et al. ImperialCollegeLondon/FLT (2024-2026); Mathlib4",
    dx: 12, dy: 18
  },
  {
    id: "P1B-SVH", pair: "1B", domain: "D1: Formal Verification & Function Fields",
    side: "SVH", repo_or_group: "svh-beal-conjecture (Monograph III)",
    short_name: "SVH Integer Wronskian Wall",
    full_name: "SVH Integer Wronskian No-Free-Lunch Wall (Archimedean Explosion Audit)",
    status: "Elementary obstruction theorem + explicit Reyssat triple audit (10^155.5)",
    d_prereq: 2, l_eff: 18, p3: 0.85, p4: 0.90,
    r1: 0.90, r2: 0.88, r3: 0.82, r4: 0.70,
    t1: 0.78, t2: 0.65, t3: 0.50, t4: 0.58,
    citation: "Pyles (2026), Monograph III: Integer Wronskians and the No-Free-Lunch Wall",
    dx: 10, dy: -14
  },
  {
    id: "P1B-EXT", pair: "1B", domain: "D1: Formal Verification & Function Fields",
    side: "External", repo_or_group: "Alexandru Buium (1995-2005)",
    short_name: "Buium p-Derivations & Jet Spaces",
    full_name: "Buium Arithmetic Differential Algebra, p-Derivations & Arithmetic Jet Spaces",
    status: "Peer-reviewed landmark theory with Manin-Mumford & Chabauty applications",
    d_prereq: 5, l_eff: 160, p3: 0.78, p4: 0.45,
    r1: 0.48, r2: 0.42, r3: 0.40, r4: 0.68,
    t1: 0.88, t2: 0.92, t3: 0.95, t4: 0.85,
    citation: "Buium (1995, 1996, 2005), Arithmetic Differential Equations, AMS Mathematical Surveys 118",
    dx: 10, dy: 16
  },

  # --- DOMAIN 2: Frey Curves, Symplectic Methods & Modular Curves ---
  {
    id: "P2A-SVH", pair: "2A", domain: "D2: Frey Curves & Symplectic Methods",
    side: "SVH", repo_or_group: "svh-beal-conjecture (Approach A03 / ProofE & F)",
    short_name: "SVH A03 Twist Halving (6->3)",
    full_name: "SVH Approach A03: 4|A Good-at-2 Model, 6->3 Twist Halving & p==11,13 mod 24 Transfer",
    status: "Unconditional twist halving (Lean 4 kernel-verified; 3 twists remain open)",
    d_prereq: 3, l_eff: 22, p3: 0.96, p4: 0.88,
    r1: 0.92, r2: 0.90, r3: 0.90, r4: 0.72,
    t1: 0.76, t2: 0.74, t3: 0.52, t4: 0.72,
    citation: "Pyles (2026), ProofE_A03_EisensteinPicard.lean & ProofF (Series XI / Consolidated AMS)",
    dx: -16, dy: 20
  },
  {
    id: "P2A-EXT", pair: "2A", domain: "D2: Frey Curves & Symplectic Methods",
    side: "External", repo_or_group: "Freitas-Naskrecki-Stoll (2020) & BCDF",
    short_name: "FNS (2020) & BCDF Symplectic",
    full_name: "Freitas-Naskrecki-Stoll (2020) (2,3,n) & Billerey-Chen-Dieulefait-Freitas Symplectic Criteria",
    status: "Peer-reviewed Compos. Math. 156; closes (2,3,11) under GRH (degree-36 fields)",
    d_prereq: 4, l_eff: 68, p3: 0.65, p4: 0.66,
    r1: 0.75, r2: 0.52, r3: 0.72, r4: 0.78,
    t1: 0.84, t2: 0.88, t3: 0.96, t4: 0.90,
    citation: "Freitas, Naskrecki & Stoll (2020), Compos. Math. 156, 77-113; Halberstadt (1998); BCDF",
    dx: 10, dy: -14
  },
  {
    id: "P2B-SVH", pair: "2B", domain: "D2: Frey Curves & Symplectic Methods",
    side: "SVH", repo_or_group: "svh-beal-conjecture (ProofB Z0(11) & A08)",
    short_name: "SVH Z0(11) Bi-Elliptic & A08",
    full_name: "SVH Z0(11) -> 11a1 x E396 Bi-Elliptic Collapse & A08 X_ns+(11) Cusp Audit",
    status: "Lean 4 verified algebraic reduction (conditional on Kolyvagin rank 0 for E396)",
    d_prereq: 3, l_eff: 26, p3: 0.90, p4: 0.85,
    r1: 0.88, r2: 0.86, r3: 0.88, r4: 0.56,
    t1: 0.72, t2: 0.58, t3: 0.50, t4: 0.64,
    citation: "Pyles (2026), ProofB_Z0_11.lean & ProofE xns11_cusp_poly_no_roots_mod2_mod3",
    dx: 10, dy: 16
  },
  {
    id: "P2B-EXT", pair: "2B", domain: "D2: Frey Curves & Symplectic Methods",
    side: "External", repo_or_group: "BDMTV (2019 Annals) & Jaswal (2026)",
    short_name: "BDMTV (2019) Quad. Chabauty",
    full_name: "BDMTV (2019) Explicit Quadratic Chabauty on X_s+(13) & Jaswal (2026) X_ns+(121) / (2,3,n)",
    status: "Annals of Math. 189 unconditional closure of X_s+(13); Jaswal 2026 preprints pending review",
    d_prereq: 5, l_eff: 115, p3: 0.80, p4: 0.58,
    r1: 0.80, r2: 0.45, r3: 0.76, r4: 0.75,
    t1: 0.98, t2: 0.90, t3: 0.97, t4: 0.98,
    citation: "Balakrishnan, Dogra, Muller, Tuitman & Vonk (2019), Ann. of Math. 189; Jaswal (2026) arXiv:2611.25183",
    dx: -16, dy: -16
  },

  # --- DOMAIN 3: Proof-Collision Inversion, Effective abc & CRT Sieves ---
  {
    id: "P3A-SVH", pair: "3A", domain: "D3: Effective Szpiro/abc & Sieves",
    side: "SVH", repo_or_group: "svh-beal-conjecture (ProofD & ProofE)",
    short_name: "SVH Proof-Collision Inversion",
    full_name: "SVH Exact Zero-O(.) Proof-Collision Inversion & Certified C0 Ceilings (10^21.15 / 10^27.14)",
    status: "Unconditional Lean 4 conditional bridge (requires external Szpiro bound to close Z)",
    d_prereq: 2, l_eff: 14, p3: 1.00, p4: 0.96,
    r1: 0.98, r2: 0.96, r3: 0.94, r4: 0.80,
    t1: 0.62, t2: 0.78, t3: 0.52, t4: 0.68,
    citation: "Pyles (2026), ProofD_Collision.lean & ProofE gen8_tier3_and_post33p_collision_bounds",
    dx: -14, dy: -16
  },
  {
    id: "P3A-EXT", pair: "3A", domain: "D3: Effective Szpiro/abc & Sieves",
    side: "External", repo_or_group: "Hector Pasten (2024) & Stewart-Yu (2001)",
    short_name: "Pasten (2024) Shimura abc",
    full_name: "Pasten (2024) Shimura Curves & Subexponential abc + Stewart-Yu (1991/2001)",
    status: "Peer-reviewed Invent. Math. 236 & JNT 254; unconditional over Z (subexponential)",
    d_prereq: 5, l_eff: 140, p3: 0.82, p4: 0.35,
    r1: 0.38, r2: 0.32, r3: 0.35, r4: 0.76,
    t1: 0.95, t2: 0.96, t3: 0.98, t4: 0.95,
    citation: "Pasten (2024), Invent. Math. 236, 373-385 & J. Number Theory 254, 214-335; Stewart & Yu (2001)",
    dx: 10, dy: -14
  },
  {
    id: "P3B-SVH", pair: "3B", domain: "D3: Effective Szpiro/abc & Sieves",
    side: "SVH", repo_or_group: "svh-beal-conjecture (Gen-8 ARM64 NEON Mesh)",
    short_name: "SVH Gen-8 3.90 T/s NEON Mesh",
    full_name: "SVH Gen-8 Division-Free 256-Bit ARM64 NEON CRT Mesh (3.90 T/s, 482T+ Checks)",
    status: "Open C++/NEON engine certifying 174/174 signatures up to M <= 10^54 (0 hits)",
    d_prereq: 2, l_eff: 20, p3: 0.88, p4: 0.94,
    r1: 0.96, r2: 0.99, r3: 0.96, r4: 0.82,
    t1: 0.52, t2: 0.64, t3: 0.50, t4: 0.62,
    citation: "Pyles (2026), svh_gen8_adaptive_mesh.cpp & gen8_mesh_results.json (482T+ cumulative checks)",
    dx: -16, dy: 20
  },
  {
    id: "P3B-EXT", pair: "3B", domain: "D3: Effective Szpiro/abc & Sieves",
    side: "External", repo_or_group: "Norvig (2000) / ABC@Home / arXiv:2609.26996",
    short_name: "Norvig / ABC@Home / (3,5,7) CAP",
    full_name: "Norvig/Vanderkam Beal Searches, ABC@Home (c < 2^63) & arXiv:2609.26996 (3,5,7) CAP",
    status: "Historical global BOINC benchmark + 2026 computer-assisted (3,5,7) preprint",
    d_prereq: 3, l_eff: 55, p3: 0.72, p4: 0.74,
    r1: 0.84, r2: 0.78, r3: 0.82, r4: 0.78,
    t1: 0.78, t2: 0.72, t3: 0.84, t4: 0.82,
    citation: "Norvig (2000); de Smit / ABC@Home (Leiden, 23.8M triples); arXiv:2609.26996 (Sept 2026)",
    dx: 12, dy: 16
  },

  # --- DOMAIN 4: Hypergeometric Motives & Rational-to-Hypergeometric Series ---
  {
    id: "P4A-SVH", pair: "4A", domain: "D4: Hypergeometric Motives & Series",
    side: "SVH", repo_or_group: "svh-beal-conjecture (ProofF + ProofE Picard)",
    short_name: "SVH Zero-Wall Eisenstein HGM",
    full_name: "SVH 77 Zero-Wall Eisenstein Hypergeometric Motives (gamma=0) & Mod-13 Sparsity",
    status: "Lean-verified monodromy law + BCM integrality (1.14e-12); automorphy open",
    d_prereq: 4, l_eff: 28, p3: 0.80, p4: 0.82,
    r1: 0.86, r2: 0.80, r3: 0.84, r4: 0.68,
    t1: 0.60, t2: 0.76, t3: 0.50, t4: 0.74,
    citation: "Pyles (2026), ProofF hypergeometric_zero_wall_monodromy_criterion & beal_theorem_discovery_sieve.json",
    dx: -14, dy: -16
  },
  {
    id: "P4A-EXT", pair: "4A", domain: "D4: Hypergeometric Motives & Series",
    side: "External", repo_or_group: "BCM (2015) / RRV-LMFDB / PVT (2025)",
    short_name: "BCM / LMFDB HGM / PVT (2025)",
    full_name: "Beukers-Cohen-Mellit (2015), Roberts-Rodriguez Villegas LMFDB & Pacetti-Villagra Torcomian (2025)",
    status: "Foundational HGM framework + arXiv:2512.17845 conditional on large-image conjecture",
    d_prereq: 5, l_eff: 95, p3: 0.74, p4: 0.62,
    r1: 0.62, r2: 0.68, r3: 0.86, r4: 0.82,
    t1: 0.86, t2: 0.95, t3: 0.94, t4: 0.92,
    citation: "Beukers, Cohen & Mellit (2015); Roberts & Rodriguez Villegas (2022); Pacetti & Villagra Torcomian (2025)",
    dx: 10, dy: 16
  },
  {
    id: "P4B-SVH", pair: "4B", domain: "D4: Hypergeometric Motives & Series",
    side: "SVH", repo_or_group: "svh-textbook (Ch03 + HS Companion)",
    short_name: "SVH Ch03 Rational->pFq & 3F2",
    full_name: "SVH Ch03 Rational-to-Hypergeometric Algorithm, Theorem 3.1 & Sharp Planck 3F2 Bounds",
    status: "100% constructive high-school-to-research manual + exact thermal/Planck inequalities",
    d_prereq: 1, l_eff: 15, p3: 0.92, p4: 0.98,
    r1: 0.96, r2: 0.94, r3: 0.94, r4: 0.86,
    t1: 0.88, t2: 0.74, t3: 0.52, t4: 0.66,
    citation: "Pyles (2026), Ch03_How_to_Build_Hypergeometric_Series_for_Every_Rational_Expression.md & HS Companion",
    dx: -16, dy: -16
  },
  {
    id: "P4B-EXT", pair: "4B", domain: "D4: Hypergeometric Motives & Series",
    side: "External", repo_or_group: "Petkovsek-Wilf-Zeilberger (A=B) & DLMF Ch.16",
    short_name: "PWZ (A=B) & NIST DLMF Ch. 16",
    full_name: "Petkovsek-Wilf-Zeilberger (A=B) Creative Telescoping & Gauss / NIST DLMF Chapter 16",
    status: "Global gold standard in symbolic computation & special-function reference",
    d_prereq: 3, l_eff: 110, p3: 0.92, p4: 0.88,
    r1: 0.94, r2: 0.92, r3: 0.98, r4: 0.98,
    t1: 0.98, t2: 0.99, t3: 1.00, t4: 0.94,
    citation: "Petkovsek, Wilf & Zeilberger (1996), A=B; Gauss (1812); NIST DLMF Chapter 16",
    dx: 12, dy: 16
  },

  # --- DOMAIN 5: Visual Complex Analysis, Argand Clocks & Applied Models ---
  {
    id: "P5A-SVH", pair: "5A", domain: "D5: Visual Complex Analysis & Applied Bridges",
    side: "SVH", repo_or_group: "svh-textbook (Ch01-02 + 4,444 Atlas + 3D Studio)",
    short_name: "SVH Argand Clocks & 4,444 Atlas",
    full_name: "SVH 7-Step Argand Clock Protocol, 4,444-Clock Atlas, zeta(4) Box Law & 3D Harmonics Studio",
    status: "Deterministic Ruby-verified catalog (4,444 rows), 29 SVGs & zero-dep 3D studio",
    d_prereq: 1, l_eff: 12, p3: 0.94, p4: 0.99,
    r1: 0.96, r2: 0.95, r3: 0.98, r4: 0.88,
    t1: 0.86, t2: 0.72, t3: 0.52, t4: 0.62,
    citation: "Pyles (2026), Ch01, Ch02, Pattern Study Guide & SVH_3D_Argand_Clock_Harmonics_360.html",
    dx: -18, dy: 20
  },
  {
    id: "P5A-EXT", pair: "5A", domain: "D5: Visual Complex Analysis & Applied Bridges",
    side: "External", repo_or_group: "Tristan Needham (1997/2023) & Classical Mobius",
    short_name: "Needham Visual Complex Analysis",
    full_name: "Tristan Needham Visual Complex Analysis (1997/2023) & Apollonius/Mobius Conformal Theory",
    status: "Canonical peer-acclaimed geometric complex analysis textbook (25th Anniv. Ed.)",
    d_prereq: 2, l_eff: 125, p3: 0.88, p4: 0.84,
    r1: 0.84, r2: 0.78, r3: 0.76, r4: 0.92,
    t1: 0.95, t2: 0.96, t3: 0.99, t4: 0.86,
    citation: "Needham (1997/2023), Visual Complex Analysis, Oxford University Press (Ch. 3 Mobius & Apollonius)",
    dx: 12, dy: -16
  },
  {
    id: "P5B-SVH", pair: "5B", domain: "D5: Visual Complex Analysis & Applied Bridges",
    side: "SVH", repo_or_group: "svh-textbook (Newsvendor + 360-Harmonic + W6)",
    short_name: "SVH Newsvendor / 360-Filter / W6",
    full_name: "SVH Rational Newsvendor Coupling, 360-Harmonic Multisection & Circle-Packing Moments",
    status: "Exact closed-form identities + interactive 3D harmonic filter (H=1..360, 72 primes)",
    d_prereq: 2, l_eff: 16, p3: 0.90, p4: 0.94,
    r1: 0.95, r2: 0.94, r3: 0.94, r4: 0.84,
    t1: 0.84, t2: 0.68, t3: 0.50, t4: 0.60,
    citation: "Pyles (2026), Ch01 §Newsvendor, Ch03 §3.5 & GUIDE_3D_Argand_Clock_Harmonics_360.md",
    dx: -16, dy: 20
  },
  {
    id: "P5B-EXT", pair: "5B", domain: "D5: Visual Complex Analysis & Applied Bridges",
    side: "External", repo_or_group: "Arrow-Harris-Marschak (1951) / Simpson / HZ (2006)",
    short_name: "AHM Newsvendor / Simpson / HZ (2006)",
    full_name: "Arrow-Harris-Marschak (1951) Newsvendor, Simpson (1759) Multisection & Hillery-Zubairy (2006)",
    status: "Nobel-tier industrial OR + foundational quantum optics separability inequalities",
    d_prereq: 3, l_eff: 65, p3: 0.92, p4: 0.82,
    r1: 0.90, r2: 0.90, r3: 0.95, r4: 0.99,
    t1: 0.96, t2: 0.97, t3: 1.00, t4: 0.93,
    citation: "Edgeworth (1888); Arrow, Harris & Marschak (1951); Simpson (1759); Hillery & Zubairy (2006) PRL 96",
    dx: 12, dy: -16
  }
].freeze

ENTRIES = RAW_ENTRIES.map { |e| calc_scores(e) }

# Compute exact 3D Pareto Frontier over (P, R, T) AND 2D Pareto Frontier over (P, R)
ENTRIES.each do |a|
  dom_3d = ENTRIES.any? do |b|
    b[:id] != a[:id] &&
      b[:P] >= a[:P] && b[:R] >= a[:R] && b[:T] >= a[:T] &&
      (b[:P] > a[:P] || b[:R] > a[:R] || b[:T] > a[:T])
  end
  dom_2d = ENTRIES.any? do |b|
    b[:id] != a[:id] &&
      b[:P] >= a[:P] && b[:R] >= a[:R] &&
      (b[:P] > a[:P] || b[:R] > a[:R])
  end
  a[:pareto_3d] = !dom_3d
  a[:pareto_2d] = !dom_2d
end

# Compute Aggregate Means for SVH, External, and Theoretical Joint Composite Pipeline
def mean(arr, key)
  arr.sum { |x| x[key] } / arr.size.to_f
end

SVH_ENTRIES = ENTRIES.select { |e| e[:side] == "SVH" }
EXT_ENTRIES = ENTRIES.select { |e| e[:side] == "External" }

# Joint Composite Pipeline: for each of the 10 pairs, take the best achievable
# Parsability, Practicality, and Theoretical Depth when combining BOTH SVH + External
# (with realistic 4% integration overhead on Parsability for dual-stack bridging).
COMPOSITES = %w[1A 1B 2A 2B 3A 3B 4A 4B 5A 5B].map do |pid|
  s = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "SVH" }
  x = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "External" }
  comp_p = [s[:P], x[:P]].max * 0.96
  comp_r = [s[:R], x[:R]].max
  comp_t = [s[:T], x[:T]].max
  res = { pair: pid, P: comp_p, R: comp_r, T: comp_t }
  PERSONAS.each do |k, cfg|
    wp, wr, wt = cfg[:w]
    res[:"u_#{k}_lin"] = wp * comp_p + wr * comp_r + wt * comp_t
    res[:"u_#{k}_geo"] = (comp_p**wp) * (comp_r**wr) * (comp_t**wt)
  end
  res
end

# ------------------------------------------------------------------------------
# 3. Export Clean RFC 4180 Master CSV
# ------------------------------------------------------------------------------
csv_path = File.join(DATA_DIR, "SVH_vs_Literature_Theorem_Comparison_Matrix.csv")
CSV.open(csv_path, "w", force_quotes: false) do |csv|
  csv << %w[
    ID Pair Domain Side Short_Name Full_Name Repo_or_Group Verification_Status
    D_Prereq L_Eff p1_Prereq p2_Compact p3_Verify p4_Trace Parsability_P
    r1_Explicit r2_Speed r3_Tooling r4_Transfer Practicality_R
    t1_Uncond t2_General t3_Validated t4_Bottleneck Theory_Depth_T
    U_Balanced_Lin U_Balanced_Geo U_Educator_Lin U_Educator_Geo
    U_Engineer_Lin U_Engineer_Geo U_Researcher_Lin U_Researcher_Geo
    Pareto_2D_PR Pareto_3D_PRT Primary_Citation
  ]
  ENTRIES.each do |e|
    csv << [
      e[:id], e[:pair], e[:domain], e[:side], e[:short_name], e[:full_name],
      e[:repo_or_group], e[:status], e[:d_prereq], e[:l_eff],
      format("%.3f", e[:p1]), format("%.3f", e[:p2]), format("%.2f", e[:p3]), format("%.2f", e[:p4]),
      format("%.2f", e[:P]),
      format("%.2f", e[:r1]), format("%.2f", e[:r2]), format("%.2f", e[:r3]), format("%.2f", e[:r4]),
      format("%.2f", e[:R]),
      format("%.2f", e[:t1]), format("%.2f", e[:t2]), format("%.2f", e[:t3]), format("%.2f", e[:t4]),
      format("%.2f", e[:T]),
      format("%.2f", e[:u_bal_lin]), format("%.2f", e[:u_bal_geo]),
      format("%.2f", e[:u_edu_lin]), format("%.2f", e[:u_edu_geo]),
      format("%.2f", e[:u_eng_lin]), format("%.2f", e[:u_eng_geo]),
      format("%.2f", e[:u_res_lin]), format("%.2f", e[:u_res_geo]),
      e[:pareto_2d] ? "YES" : "NO", e[:pareto_3d] ? "YES" : "NO",
      e[:citation]
    ]
  end
end

# ------------------------------------------------------------------------------
# 4. XML / SVG Helper Utilities (High-Contrast Bold Editorial Graphic System)
#    Palette: SVH Electric Blue (#0284C7 / #0369A1) vs External Fiery Vermilion
#    (#EA580C / #C2410C) vs Joint Composite Vivid Emerald (#059669 / #047857)
#    vs Gold/Amber Accents (#D97706 / #F59E0B) on Crisp White + Obsidian (#0F172A).
# ------------------------------------------------------------------------------
FONT_SANS = "'SF Pro Display', -apple-system, BlinkMacSystemFont, 'Segoe UI', Helvetica, Arial, sans-serif"
FONT_MONO = "'SF Mono', Menlo, Consolas, 'Liberation Mono', monospace"

def esc(str)
  str.to_s.gsub("&", "&amp;").gsub("<", "&lt;").gsub(">", "&gt;").gsub('"', "&quot;")
end

def svg_wrap(w, h, title, body)
  <<~SVG
    <?xml version="1.0" encoding="UTF-8"?>
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 #{w} #{h}" width="#{w}" height="#{h}" role="img" aria-label="#{esc(title)}">
      <title>#{esc(title)}</title>
      <defs>
        <filter id="cardShadow" x="-4%" y="-4%" width="108%" height="112%">
          <feDropShadow dx="0" dy="3" stdDeviation="3.5" flood-color="#0F172A" flood-opacity="0.12"/>
        </filter>
        <filter id="dotShadow" x="-25%" y="-25%" width="150%" height="150%">
          <feDropShadow dx="0" dy="2" stdDeviation="2" flood-color="#0F172A" flood-opacity="0.28"/>
        </filter>
        <linearGradient id="hdrGrad" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#090D16"/>
          <stop offset="55%" stop-color="#0F172A"/>
          <stop offset="100%" stop-color="#1E293B"/>
        </linearGradient>
        <linearGradient id="accentStripe" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#0284C7"/>
          <stop offset="50%" stop-color="#F59E0B"/>
          <stop offset="100%" stop-color="#EA580C"/>
        </linearGradient>
        <linearGradient id="svhBar" x1="0%" y1="0%" x2="0%" y2="100%">
          <stop offset="0%" stop-color="#0EA5E9"/>
          <stop offset="100%" stop-color="#0369A1"/>
        </linearGradient>
        <linearGradient id="extBar" x1="0%" y1="0%" x2="0%" y2="100%">
          <stop offset="0%" stop-color="#FB923C"/>
          <stop offset="100%" stop-color="#C2410C"/>
        </linearGradient>
        <linearGradient id="cmpBar" x1="0%" y1="0%" x2="0%" y2="100%">
          <stop offset="0%" stop-color="#10B981"/>
          <stop offset="100%" stop-color="#047857"/>
        </linearGradient>
        <linearGradient id="svhBarH" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#0369A1"/>
          <stop offset="100%" stop-color="#0EA5E9"/>
        </linearGradient>
        <linearGradient id="extBarH" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#C2410C"/>
          <stop offset="100%" stop-color="#F97316"/>
        </linearGradient>
        <linearGradient id="cmpBarH" x1="0%" y1="0%" x2="100%" y2="0%">
          <stop offset="0%" stop-color="#047857"/>
          <stop offset="100%" stop-color="#10B981"/>
        </linearGradient>
      </defs>
      <rect x="1.5" y="1.5" width="#{w - 3}" height="#{h - 3}" rx="16" fill="#FFFFFF" stroke="#0F172A" stroke-width="2.5"/>
      #{body}
    </svg>
  SVG
end

def write_svg(filename, w, h, title, body)
  xml = svg_wrap(w, h, title, body)
  doc = REXML::Document.new(xml)
  doc.elements.each("//text") do |el|
    raise "Exclamation point found in SVG text (#{filename}): #{el.text}" if el.text.to_s.include?("!")
  end
  path = File.join(FIG_DIR, filename)
  File.write(path, xml)
  path
end

def header_band(w, title, subtitle)
  <<~BAND
    <rect x="18" y="18" width="#{w - 36}" height="78" rx="12" fill="url(#hdrGrad)" filter="url(#cardShadow)"/>
    <rect x="18" y="90" width="#{w - 36}" height="6" rx="3" fill="url(#accentStripe)"/>
    <text x="38" y="51" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="21.5" font-weight="800" letter-spacing="-0.2">#{esc(title)}</text>
    <text x="38" y="75" fill="#E2E8F0" font-family="#{FONT_SANS}" font-size="13" font-weight="500">#{esc(subtitle)}</text>
  BAND
end

def find_e(id)
  ENTRIES.find { |e| e[:id] == id } || raise("Missing entry #{id}")
end

def prt_str(id)
  e = find_e(id)
  "P = #{format('%.1f', e[:P])}  |  R = #{format('%.1f', e[:R])}  |  T = #{format('%.1f', e[:T])}"
end

# ------------------------------------------------------------------------------
# 5. Generate All 8 Bold High-Contrast Publication-Grade Vector SVGs
# ------------------------------------------------------------------------------

# === FIG 00: Comparative Atlas 4-Layer Reader Blueprint ===
svh_p = mean(SVH_ENTRIES, :P)
svh_r = mean(SVH_ENTRIES, :R)
svh_t = mean(SVH_ENTRIES, :T)
ext_p = mean(EXT_ENTRIES, :P)
ext_r = mean(EXT_ENTRIES, :R)
ext_t = mean(EXT_ENTRIES, :T)

fig00_body = <<~BODY
  #{header_band(1120, "SVH Comparative Theorem Atlas — 4-Layer Reader Blueprint", "How to decode every head-to-head comparison, derived score (P, R, T, U), and Pareto verdict across 10 pairs (20 frameworks)")}

  <!-- Layer 1 Card (Electric Blue) -->
  <rect x="24" y="114" width="526" height="214" rx="12" fill="#F0F9FF" stroke="#0369A1" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="24" y="114" width="10" height="214" rx="4" fill="#0284C7"/>
  <text x="48" y="144" fill="#0C4A6E" font-family="#{FONT_SANS}" font-size="16.5" font-weight="800">1. Parsability Index P (0 to 100)</text>
  <text x="48" y="168" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="700">P = 100 · (0.30 p₁ + 0.20 p₂ + 0.25 p₃ + 0.25 p₄)</text>
  <text x="48" y="194" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">p₁ Prerequisite Stack: (6 − D_prereq) / 5  (D1 HS to D5 Frontier)</text>
  <text x="48" y="216" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">p₂ Structural Compactness: 1 / (1 + 0.65 ln(1 + L_eff / 25))</text>
  <text x="48" y="238" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">p₃ Verification Clarity: Lean 4 kernel (1.00) vs GRH/preprint (0.50)</text>
  <text x="48" y="260" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">p₄ Constructive Trace: Explicit worked recipe vs ineffective bound</text>
  <rect x="46" y="276" width="486" height="38" rx="8" fill="#0369A1"/>
  <text x="289" y="300" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="13" font-weight="800">10-Pair Mean: SVH #{format('%.1f', svh_p)}  vs  External #{format('%.1f', ext_p)}  (SVH +#{format('%.1f', svh_p - ext_p)})</text>

  <!-- Layer 2 Card (Fiery Vermilion / Orange) -->
  <rect x="570" y="114" width="526" height="214" rx="12" fill="#FFF7ED" stroke="#C2410C" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="570" y="114" width="10" height="214" rx="4" fill="#EA580C"/>
  <text x="594" y="144" fill="#7C2D12" font-family="#{FONT_SANS}" font-size="16.5" font-weight="800">2. Practicality Index R (0 to 100)</text>
  <text x="594" y="168" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="700">R = 100 · (0.25 r₁ + 0.25 r₂ + 0.25 r₃ + 0.25 r₄)</text>
  <text x="594" y="194" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">r₁ Explicit Constants: Zero-O(·) exact bounds vs asymptotic</text>
  <text x="594" y="216" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">r₂ Execution Speed: O(1) SIMD / closed form vs deg-36 fields</text>
  <text x="594" y="238" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">r₃ Deployable Tooling: Open code, CSVs, Lean CI, 3D Studio, CAS</text>
  <text x="594" y="260" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">r₄ Cross-Domain Transfer: OR, optics, teaching, infinite families</text>
  <rect x="592" y="276" width="486" height="38" rx="8" fill="#C2410C"/>
  <text x="835" y="300" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="13" font-weight="800">10-Pair Mean: SVH #{format('%.1f', svh_r)}  vs  External #{format('%.1f', ext_r)}  (SVH +#{format('%.1f', svh_r - ext_r)})</text>

  <!-- Layer 3 Card (Deep Amber / Gold) -->
  <rect x="24" y="346" width="526" height="214" rx="12" fill="#FFFBEB" stroke="#B45309" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="24" y="346" width="10" height="214" rx="4" fill="#D97706"/>
  <text x="48" y="376" fill="#78350F" font-family="#{FONT_SANS}" font-size="16.5" font-weight="800">3. Theoretical Scope &amp; Depth T (0 to 100)</text>
  <text x="48" y="400" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="700">T = 100 · (0.30 t₁ + 0.25 t₂ + 0.20 t₃ + 0.25 t₄)</text>
  <text x="48" y="426" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">t₁ Unconditional Closure: Full ℤ proof vs conditional bridge</text>
  <text x="48" y="448" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">t₂ Mathematical Generality: Broad universal theory vs targeted slice</text>
  <text x="48" y="470" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">t₃ Peer-Reviewed Validation: Annals / Invent. / Nobel-tier classics</text>
  <text x="48" y="492" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="500">t₄ Open Bottleneck Impact: Closes long-standing research walls</text>
  <rect x="46" y="508" width="486" height="38" rx="8" fill="#B45309"/>
  <text x="289" y="532" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="13" font-weight="800">10-Pair Mean: External #{format('%.1f', ext_t)}  vs  SVH #{format('%.1f', svh_t)}  (Ext +#{format('%.1f', ext_t - svh_t)})</text>

  <!-- Layer 4 Card (Vivid Emerald) -->
  <rect x="570" y="346" width="526" height="214" rx="12" fill="#ECFDF5" stroke="#047857" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="570" y="346" width="10" height="214" rx="4" fill="#059669"/>
  <text x="594" y="376" fill="#064E3B" font-family="#{FONT_SANS}" font-size="16.5" font-weight="800">4. Overall Usefulness U(w) &amp; Joint Verdict</text>
  <text x="594" y="400" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="700">U<tspan dy="3" font-size="9">geo</tspan><tspan dy="-3">(w) = P</tspan><tspan dy="-4" font-size="9">wP</tspan><tspan dy="4"> · R</tspan><tspan dy="-4" font-size="9">wR</tspan><tspan dy="4"> · T</tspan><tspan dy="-4" font-size="9">wT</tspan><tspan dy="4"> ≤ U</tspan><tspan dy="3" font-size="9">lin</tspan><tspan dy="-3">(w)  (AM–GM)</tspan></text>
  <text x="594" y="426" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="600">Educator (55/30/15):   SVH leads (#{format('%.1f', mean(SVH_ENTRIES, :u_edu_geo))} vs #{format('%.1f', mean(EXT_ENTRIES, :u_edu_geo))})</text>
  <text x="594" y="448" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="600">Engineer (25/55/20):   SVH leads (#{format('%.1f', mean(SVH_ENTRIES, :u_eng_geo))} vs #{format('%.1f', mean(EXT_ENTRIES, :u_eng_geo))})</text>
  <text x="594" y="470" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="600">Researcher (15/25/60): External leads (#{format('%.1f', mean(EXT_ENTRIES, :u_res_geo))} vs #{format('%.1f', mean(SVH_ENTRIES, :u_res_geo))})</text>
  <text x="594" y="492" fill="#1E293B" font-family="#{FONT_SANS}" font-size="13" font-weight="600">Balanced (35/35/30):   SVH #{format('%.1f', mean(SVH_ENTRIES, :u_bal_geo))} vs Ext #{format('%.1f', mean(EXT_ENTRIES, :u_bal_geo))} (Nash Geo)</text>
  <rect x="592" y="508" width="486" height="38" rx="8" fill="#047857"/>
  <text x="835" y="532" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">Joint Composite: #{format('%.1f', mean(COMPOSITES, :u_bal_geo))} Balanced Nash (Beats Both)</text>

  <!-- Bold Dark Footer Strip -->
  <rect x="24" y="578" width="1072" height="44" rx="10" fill="#0F172A"/>
  <text x="560" y="605" text-anchor="middle" fill="#F8FAFC" font-family="#{FONT_SANS}" font-size="13.5" font-weight="700">Two SVH Repos Audited (65 Lean 4 Proofs + 4,444-Clock Atlas + Ch03 + 3D Studio) vs. 10 Verified External Landmark Groups</text>
BODY
write_svg("fig_00_comparative_atlas_blueprint.svg", 1120, 642, "SVH Comparative Theorem Atlas 4-Layer Reader Blueprint", fig00_body)

# === FIG 01: Parsability (P) vs Practicality (R) Pareto Scatter Plot (Bold Dual-Shape + High Contrast) ===
# SVH = Electric Blue CIRCLES (#0284C7); External = Fiery Vermilion-Orange DIAMONDS (#EA580C)
gx0, gy0, gw, gh = 84.0, 122.0, 646.0, 442.0
def map_x(p, gx0, gw); gx0 + ((p - 35.0) / 65.0) * gw; end
def map_y(r, gy0, gh); gy0 + gh - ((r - 35.0) / 65.0) * gh; end

grid_svg = +""
[40, 50, 60, 70, 80, 90, 100].each do |v|
  xx = map_x(v, gx0, gw)
  yy = map_y(v, gy0, gh)
  grid_svg << %(<line x1="#{format('%.1f', xx)}" y1="#{gy0}" x2="#{format('%.1f', xx)}" y2="#{gy0 + gh}" stroke="#CBD5E1" stroke-width="1.1"/>\n)
  grid_svg << %(<line x1="#{gx0}" y1="#{format('%.1f', yy)}" x2="#{gx0 + gw}" y2="#{format('%.1f', yy)}" stroke="#CBD5E1" stroke-width="1.1"/>\n)
  grid_svg << %(<text x="#{format('%.1f', xx)}" y="#{gy0 + gh + 22}" text-anchor="middle" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12" font-weight="700">#{v}</text>\n)
  grid_svg << %(<text x="#{gx0 - 12}" y="#{format('%.1f', yy + 4)}" text-anchor="end" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12" font-weight="700">#{v}</text>\n)
end

# Bold Pair Connector Dashed Trajectories (External -> SVH)
conn_svg = +""
%w[1A 1B 2A 2B 3A 3B 4A 4B 5A 5B].each do |pid|
  s = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "SVH" }
  x = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "External" }
  x1, y1 = map_x(x[:P], gx0, gw), map_y(x[:R], gy0, gh)
  x2, y2 = map_x(s[:P], gx0, gw), map_y(s[:R], gy0, gh)
  conn_svg << %(<line x1="#{format('%.1f', x1)}" y1="#{format('%.1f', y1)}" x2="#{format('%.1f', x2)}" y2="#{format('%.1f', y2)}" stroke="#64748B" stroke-width="1.6" stroke-dasharray="5,4" opacity="0.72"/>\n)
end

# 2D Pareto frontier envelope (sorted by P)
p2d = ENTRIES.select { |e| e[:pareto_2d] }.sort_by { |e| e[:P] }
pareto_pts = p2d.map { |e| "#{format('%.1f', map_x(e[:P], gx0, gw))},#{format('%.1f', map_y(e[:R], gy0, gh))}" }.join(" ")

# Compact 2-character badge pill offsets (guaranteed zero overlap!)
BADGE_OFF = {
  "P5A-SVH" => [ 24, -14],
  "P4B-SVH" => [ 28,  10],
  "P3A-SVH" => [  6, -24],
  "P3B-SVH" => [-26, -16],
  "P5B-SVH" => [-28,  10],
  "P1A-SVH" => [ 24,  10],
  "P2A-SVH" => [-28, -14],
  "P1B-SVH" => [ 24,  12],
  "P2B-SVH" => [-26,  14],
  "P4A-SVH" => [ 26,  14],
  "P4B-EXT" => [-32,  -8],
  "P5B-EXT" => [-28,   8],
  "P1A-EXT" => [-26, -12],
  "P5A-EXT" => [ 28,  16],
  "P3B-EXT" => [-28, -14],
  "P4A-EXT" => [ 24, -14],
  "P2A-EXT" => [ 24,  14],
  "P2B-EXT" => [-26,  14],
  "P1B-EXT" => [ 28, -14],
  "P3A-EXT" => [ 28,  14]
}.freeze

pts_svg = +""
badge_boxes = []
bubble_circles = []
ENTRIES.each do |e|
  cx = map_x(e[:P], gx0, gw)
  cy = map_y(e[:R], gy0, gh)
  rad = 6.2 + (e[:T] - 50.0) * 0.115
  rad = 6.5 if rad < 6.5
  bubble_circles << [e[:id], cx, cy, rad]
  dx, dy = BADGE_OFF[e[:id]]
  bx = cx + dx
  by = cy + dy
  bw, bh = 27.0, 16.0
  badge_boxes << [e[:id], bx - bw / 2.0, by - bh / 2.0, bx + bw / 2.0, by + bh / 2.0]

  is_svh = (e[:side] == "SVH")
  fill   = is_svh ? "#0284C7" : "#EA580C"
  dark   = is_svh ? "#0C4A6E" : "#7C2D12"
  b_bg   = is_svh ? "#0369A1" : "#C2410C"
  stroke = e[:pareto_2d] ? "#059669" : "#0F172A"
  sw     = e[:pareto_2d] ? "3.6" : "2.0"

  # Bold connector stem
  pts_svg << %(<line x1="#{format('%.1f', cx)}" y1="#{format('%.1f', cy)}" x2="#{format('%.1f', bx)}" y2="#{format('%.1f', by)}" stroke="#{dark}" stroke-width="1.6"/>\n)

  # Optional glowing emerald-gold halo for 2D Pareto champions
  if e[:pareto_2d]
    pts_svg << %(<circle cx="#{format('%.1f', cx)}" cy="#{format('%.1f', cy)}" r="#{format('%.1f', rad + 4.5)}" fill="none" stroke="#10B981" stroke-width="3.2"/>\n)
  end

  # Dual-shape encoding: CIRCLES for SVH, bold DIAMONDS for External Peers
  if is_svh
    pts_svg << %(<circle cx="#{format('%.1f', cx)}" cy="#{format('%.1f', cy)}" r="#{format('%.1f', rad)}" fill="#{fill}" stroke="#{stroke}" stroke-width="#{sw}" filter="url(#dotShadow)"/>\n)
  else
    d = rad * 1.18
    diamond = "#{format('%.1f', cx)},#{format('%.1f', cy - d)} #{format('%.1f', cx + d)},#{format('%.1f', cy)} #{format('%.1f', cx)},#{format('%.1f', cy + d)} #{format('%.1f', cx - d)},#{format('%.1f', cy)}"
    pts_svg << %(<polygon points="#{diamond}" fill="#{fill}" stroke="#{stroke}" stroke-width="#{sw}" filter="url(#dotShadow)"/>\n)
  end

  # Solid high-contrast pill badge with crisp white bold text
  pts_svg << %(<rect x="#{format('%.1f', bx - bw / 2.0)}" y="#{format('%.1f', by - bh / 2.0)}" width="#{bw}" height="#{bh}" rx="4.5" fill="#{b_bg}" stroke="#FFFFFF" stroke-width="1.2"/>\n)
  pts_svg << %(<text x="#{format('%.1f', bx)}" y="#{format('%.1f', by + 3.7)}" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="10" font-weight="800">#{esc(e[:pair])}</text>\n)
end

# Programmatic zero-overlap assertion for all 20 badge pills vs. each other, every marker & plot frame
fig01_errs = []
badge_boxes.each_with_index do |(id1, x1a, y1a, x1b, y1b), i|
  if x1a < gx0 + 1 || x1b > gx0 + gw - 1 || y1a < gy0 + 1 || y1b > gy0 + gh - 1
    fig01_errs << "out-of-bounds: #{id1} [#{x1a.round},#{y1a.round},#{x1b.round},#{y1b.round}]"
  end
  badge_boxes[(i + 1)..].each do |id2, x2a, y2a, x2b, y2b|
    if x1a < x2b + 2 && x1b + 2 > x2a && y1a < y2b + 2 && y1b + 2 > y2a
      fig01_errs << "badge-badge: #{id1} vs #{id2}"
    end
  end
  bubble_circles.each do |bid, bcx, bcy, brad|
    near_x = [[bcx, x1a].max, x1b].min
    near_y = [[bcy, y1a].max, y1b].min
    dist = Math.hypot(bcx - near_x, bcy - near_y)
    if dist < brad + 1.0
      fig01_errs << "badge-bubble: #{id1} hits #{bid} (dist=#{format('%.1f', dist)} < #{format('%.1f', brad + 1.0)})"
    end
  end
end
raise "FIG01 collisions:\n  " + fig01_errs.join("\n  ") unless fig01_errs.empty?

# Bold 10-pair right sidebar key
pair_key_svg = +""
PAIR_NAMES = [
  ["1A", "Poly Beal + 65 Lean",    "Mason-Stothers / FLT"],
  ["1B", "Wronskian Wall",         "Buium p-Derivations"],
  ["2A", "A03 Twist (6 to 3)",     "FNS (2020) & BCDF"],
  ["2B", "Z0(11) & A08 Audit",     "BDMTV (2019) / Jaswal"],
  ["3A", "Proof-Collision Inv.",   "Pasten (2024) abc"],
  ["3B", "Gen-8 3.90T/s NEON",     "Norvig / ABC@Home"],
  ["4A", "Zero-Wall HGM (77)",     "BCM / LMFDB / PVT"],
  ["4B", "Ch03 Rational → pFq",     "PWZ (A=B) & DLMF"],
  ["5A", "Argand 4,444 + 3D",      "Needham Visual CA"],
  ["5B", "Newsvendor / 360-F",     "AHM / Simpson / HZ"]
].freeze

PAIR_NAMES.each_with_index do |(code, svh_n, ext_n), idx|
  py = 294 + idx * 26
  row_bg = idx.even? ? "#F1F5F9" : "#FFFFFF"
  pair_key_svg << %(<rect x="758" y="#{py - 15}" width="352" height="22" rx="4" fill="#{row_bg}"/>\n)
  pair_key_svg << %(<rect x="762" y="#{py - 12}" width="27" height="16" rx="4" fill="#0F172A"/>\n)
  pair_key_svg << %(<text x="775.5" y="#{py}" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="10" font-weight="800">#{code}</text>\n)
  pair_key_svg << %(<text x="796" y="#{py}" fill="#0369A1" font-family="#{FONT_SANS}" font-size="10.8" font-weight="700">#{esc(svh_n)}</text>\n)
  pair_key_svg << %(<text x="954" y="#{py}" fill="#C2410C" font-family="#{FONT_SANS}" font-size="10.8" font-weight="700">#{esc(ext_n)}</text>\n)
end

fig01_body = <<~BODY
  #{header_band(1140, "Parsability (P) vs. Practicality (R) Pareto Frontier Across All 20 Frameworks", "Electric Blue Circles = SVH  |  Fiery Vermilion Diamonds = External Peers  |  Emerald Halo = 2D Pareto Champion  |  Size = Theory Depth T")}

  <!-- Plot Background + Bold Frame -->
  <rect x="#{gx0}" y="#{gy0}" width="#{gw}" height="#{gh}" fill="#F8FAFC" stroke="#0F172A" stroke-width="2.2"/>
  <!-- Upper-Right High-Utility Quadrant Tint -->
  <rect x="#{format('%.1f', map_x(75, gx0, gw))}" y="#{gy0}" width="#{format('%.1f', map_x(100, gx0, gw) - map_x(75, gx0, gw))}" height="#{format('%.1f', map_y(75, gy0, gh) - gy0)}" fill="#D1FAE5" fill-opacity="0.65" stroke="#059669" stroke-width="1.4" stroke-dasharray="6,4"/>
  <text x="#{format('%.1f', map_x(99.0, gx0, gw))}" y="#{format('%.1f', map_y(76.4, gy0, gh))}" text-anchor="end" fill="#065F46" font-family="#{FONT_SANS}" font-size="11.5" font-weight="800">High-Parsability &amp; High-Practicality Zone</text>
  #{grid_svg}
  #{conn_svg}
  <polyline points="#{pareto_pts}" fill="none" stroke="#059669" stroke-width="4.0" stroke-dasharray="8,5"/>
  #{pts_svg}

  <!-- Bold Axes Labels -->
  <text x="#{gx0 + gw / 2.0}" y="#{gy0 + gh + 48}" text-anchor="middle" fill="#0F172A" font-family="#{FONT_SANS}" font-size="14" font-weight="800">Parsability Index P (Accessibility + Compactness + Verification + Traceability)</text>
  <text x="26" y="#{gy0 + gh / 2.0}" text-anchor="middle" transform="rotate(-90 26 #{gy0 + gh / 2.0})" fill="#0F172A" font-family="#{FONT_SANS}" font-size="14" font-weight="800">Practicality Index R (Explicitness + Speed + Tooling + Transfer)</text>

  <!-- Bold Right Legend & 10-Pair Code Index -->
  <rect x="748" y="122" width="372" height="442" rx="12" fill="#FFFFFF" stroke="#0F172A" stroke-width="2.2" filter="url(#cardShadow)"/>
  <rect x="748" y="122" width="372" height="34" rx="10" fill="#0F172A"/>
  <text x="764" y="144" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Legend &amp; Pareto Frontier Summary</text>

  <circle cx="772" cy="176" r="7.5" fill="#0284C7" stroke="#0F172A" stroke-width="1.8"/>
  <text x="786" y="180" fill="#0369A1" font-family="#{FONT_SANS}" font-size="12" font-weight="800">SVH (10)</text>
  <polygon points="874,167 883,176 874,185 865,176" fill="#EA580C" stroke="#0F172A" stroke-width="1.8"/>
  <text x="890" y="180" fill="#C2410C" font-family="#{FONT_SANS}" font-size="12" font-weight="800">External (10)</text>
  <circle cx="1002" cy="176" r="7.5" fill="#FFFFFF" stroke="#059669" stroke-width="3.2"/>
  <text x="1016" y="180" fill="#047857" font-family="#{FONT_SANS}" font-size="12" font-weight="800">2D Pareto</text>

  <rect x="760" y="194" width="348" height="48" rx="7" fill="#ECFDF5" stroke="#059669" stroke-width="1.6"/>
  <text x="770" y="213" fill="#065F46" font-family="#{FONT_MONO}" font-size="9.8" font-weight="800">2D Pareto: 5A SVH (94.2,94.2) &amp; 4B Ext (72.5,95.5)</text>
  <text x="770" y="232" fill="#0F172A" font-family="#{FONT_MONO}" font-size="10.0" font-weight="700">3D Pareto: 3 SVH (1A,4B,5A) + 2 Ext (4B,5A)</text>

  <text x="762" y="258" fill="#475569" font-family="#{FONT_SANS}" font-size="10.8" font-weight="600">Marker size encodes Depth T (small = 57, large = 98)</text>
  <line x1="760" y1="266" x2="1108" y2="266" stroke="#0F172A" stroke-width="1.4"/>
  <text x="764" y="279" fill="#0F172A" font-family="#{FONT_SANS}" font-size="10.2" font-weight="800">ID</text>
  <text x="796" y="279" fill="#0369A1" font-family="#{FONT_SANS}" font-size="10.2" font-weight="800">SVH (ELECTRIC BLUE)</text>
  <text x="954" y="279" fill="#C2410C" font-family="#{FONT_SANS}" font-size="10.2" font-weight="800">EXTERNAL (VERMILION)</text>
  #{pair_key_svg}
BODY
write_svg("fig_01_parsability_vs_practicality_pareto_frontier.svg", 1140, 632, "Parsability vs Practicality Pareto Frontier Across All 20 Frameworks", fig01_body)

# === FIG 02: Domain 1 — Prerequisite Stack & Lean 4 / Mathlib4 Formalization Depth ===
d1_rows = [
  ["SVH Poly Beal (ProofF)",       2, 100, "20 LOC Lean 4",      "#0284C7", "#0C4A6E"],
  ["SVH 65/65 Kernel Suite",       3, 100, "1,314 LOC Lean 4",   "#0369A1", "#0C4A6E"],
  ["SVH Wronskian Wall (Mon III)", 2,  85, "Reyssat 10¹⁵⁵·⁵",   "#0EA5E9", "#0369A1"],
  ["Mason-Stothers + Mathlib4",    3,  95, "Mathlib FLT/Poly",   "#EA580C", "#7C2D12"],
  ["Imperial FLT Blueprint",       5,  90, "2029 Multi-Year",    "#DC2626", "#7F1D1D"],
  ["Buium p-Derivations",          5,  78, "Jet Spaces (Prose)", "#C2410C", "#7C2D12"]
]
d1_bars = +""
d1_rows.each_with_index do |(lbl, tier, ver, note, col, dk), i|
  y = 154 + i * 55
  bg = i.even? ? "#F8FAFC" : "#FFFFFF"
  d1_bars << %(<rect x="24" y="#{y - 4}" width="1052" height="44" rx="7" fill="#{bg}"/>\n)
  d1_bars << %(<text x="38" y="#{y + 23}" fill="#0F172A" font-family="#{FONT_SANS}" font-size="13.5" font-weight="700">#{esc(lbl)}</text>\n)
  (1..5).each do |t|
    bx = 278 + (t - 1) * 44
    bcol = t <= tier ? col : "#E2E8F0"
    bst  = t <= tier ? dk  : "#CBD5E1"
    d1_bars << %(<rect x="#{bx}" y="#{y + 4}" width="38" height="26" rx="6" fill="#{bcol}" stroke="#{bst}" stroke-width="1.6"/>\n)
    d1_bars << %(<text x="#{bx + 19}" y="#{y + 21}" text-anchor="middle" fill="#{t <= tier ? '#FFFFFF' : '#94A3B8'}" font-family="#{FONT_MONO}" font-size="11.5" font-weight="800">D#{t}</text>\n)
  end
  vw = (ver / 100.0) * 234.0
  d1_bars << %(<rect x="530" y="#{y + 4}" width="234" height="26" rx="6" fill="#E2E8F0" stroke="#0F172A" stroke-width="1.5"/>\n)
  d1_bars << %(<rect x="530" y="#{y + 4}" width="#{format('%.1f', vw)}" height="26" rx="6" fill="#{col}" stroke="#{dk}" stroke-width="1.5"/>\n)
  d1_bars << %(<text x="776" y="#{y + 22}" fill="#0F172A" font-family="#{FONT_MONO}" font-size="13" font-weight="800">#{ver}%</text>\n)
  d1_bars << %(<text x="832" y="#{y + 22}" fill="#334155" font-family="#{FONT_SANS}" font-size="12.5" font-weight="600">#{esc(note)}</text>\n)
end

fig02_body = <<~BODY
  #{header_band(1100, "Domain 1: Prerequisite Stack Depth vs. Formal Verification Transparency", "Electric Blue = SVH Lean 4 Modules  |  Fiery Vermilion/Crimson = External Foundations  |  Exposing the 5-Pillar Mathlib Chasm")}

  <text x="38" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">THEOREM / FRAMEWORK</text>
  <text x="278" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">PREREQUISITE STACK (D1 HS to D5 FRONTIER)</text>
  <text x="530" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">VERIFICATION CLARITY (p3)</text>
  <text x="832" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">AUDIT ARTIFACT</text>
  <line x1="24" y1="142" x2="1076" y2="142" stroke="#0F172A" stroke-width="2.0"/>
  #{d1_bars}

  <!-- Bold 5-Pillar Mathlib Chasm Card -->
  <rect x="24" y="492" width="1052" height="118" rx="12" fill="#0F172A" filter="url(#cardShadow)"/>
  <text x="44" y="520" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="14.5" font-weight="800">The 5-Pillar Mathlib4 Chasm Audited Across 8,762 .olean Modules (Where SVH &amp; Imperial FLT Converge)</text>
  <rect x="44" y="536" width="192" height="56" rx="8" fill="#DC2626"/>
  <text x="140" y="559" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">1. Tate Algorithm</text>
  <text x="140" y="579" text-anchor="middle" fill="#FEE2E2" font-family="#{FONT_MONO}" font-size="10.8" font-weight="700">0 files (Frey cond.)</text>

  <rect x="248" y="536" width="192" height="56" rx="8" fill="#EA580C"/>
  <text x="344" y="559" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">2. Modularity / Ribet</text>
  <text x="344" y="579" text-anchor="middle" fill="#FFEDD5" font-family="#{FONT_MONO}" font-size="10.8" font-weight="700">Imperial FLT 2029</text>

  <rect x="452" y="536" width="192" height="56" rx="8" fill="#059669"/>
  <text x="548" y="559" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">3. Symplectic / III*</text>
  <text x="548" y="579" text-anchor="middle" fill="#D1FAE5" font-family="#{FONT_MONO}" font-size="10.8" font-weight="700">SVH ProofE First</text>

  <rect x="656" y="536" width="192" height="56" rx="8" fill="#DC2626"/>
  <text x="752" y="559" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">4. Quad. Chabauty</text>
  <text x="752" y="579" text-anchor="middle" fill="#FEE2E2" font-family="#{FONT_MONO}" font-size="10.8" font-weight="700">0 files (X<tspan dy="2" font-size="8">ns</tspan><tspan dy="-5" font-size="8">+</tspan><tspan dy="3">(13))</tspan></text>

  <rect x="860" y="536" width="196" height="56" rx="8" fill="#DC2626"/>
  <text x="958" y="559" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">5. HGM &amp; Eff. Szpiro</text>
  <text x="958" y="579" text-anchor="middle" fill="#FEE2E2" font-family="#{FONT_MONO}" font-size="10.8" font-weight="700">0 files (Open ℤ)</text>
BODY
write_svg("fig_02_prerequisite_stack_and_formalization_depth.svg", 1100, 632, "Domain 1 Prerequisite Stack Depth vs Formal Verification Transparency", fig02_body)

# === FIG 03: Domain 2 — Modular, Symplectic & Twist Elimination Map ===
fig03_body = <<~BODY
  #{header_band(1100, "Domain 2: Gate 2 (3, 4, p) Non-CM Twist Funnel — SVH A03 vs. FNS, BDMTV & Jaswal", "Unconditional Lean 4 twist halving (6 to 3) + infinite p ≡ 11, 13 (mod 24) transfer contrasted against Cartan / Chabauty closures")}

  <!-- Left Column: SVH Approach A03 Funnel (Electric Blue Frame) -->
  <rect x="24" y="112" width="520" height="492" rx="12" fill="#F0F9FF" stroke="#0369A1" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="24" y="112" width="520" height="40" rx="10" fill="#0369A1"/>
  <text x="44" y="138" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="15.5" font-weight="800">SVH Approach A03 + ProofB/E/F (Lean 4 Verified)</text>
  <text x="44" y="172" fill="#0C4A6E" font-family="#{FONT_SANS}" font-size="12.5" font-weight="700">6 surviving non-CM twists at level 864 for A³ + B⁴ = Cᵖ</text>

  <!-- 3 Bold Crimson Killed Cards -->
  <rect x="42" y="186" width="484" height="58" rx="8" fill="#FFFFFF" stroke="#DC2626" stroke-width="2.0"/>
  <rect x="42" y="186" width="84" height="58" rx="6" fill="#DC2626"/>
  <text x="84" y="220" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">KILLED</text>
  <text x="138" y="209" fill="#991B1B" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">864a1<tspan dy="-4" font-size="9">(−3)</tspan><tspan dy="4"> [Global Symplectic]</tspan></text>
  <text x="138" y="230" fill="#1E293B" font-family="#{FONT_SANS}" font-size="11.5" font-weight="600">σ₂ = −1 ≠ +1 = σ₃ (ALL p ≡ 11, 13 mod 24)</text>

  <rect x="42" y="254" width="484" height="58" rx="8" fill="#FFFFFF" stroke="#DC2626" stroke-width="2.0"/>
  <rect x="42" y="254" width="84" height="58" rx="6" fill="#DC2626"/>
  <text x="84" y="288" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">KILLED</text>
  <text x="138" y="277" fill="#991B1B" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">864c1<tspan dy="-4" font-size="9">(+1)</tspan><tspan dy="4"> [4-Twist w₂ Vector]</tspan></text>
  <text x="138" y="298" fill="#1E293B" font-family="#{FONT_SANS}" font-size="11.5" font-weight="600">Beal {(−1,−1,−1,−1),(+1,+1,−1,−1)} ≠ (+1,−1,+1,+1)</text>

  <rect x="42" y="322" width="484" height="58" rx="8" fill="#FFFFFF" stroke="#DC2626" stroke-width="2.0"/>
  <rect x="42" y="322" width="84" height="58" rx="6" fill="#DC2626"/>
  <text x="84" y="356" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">KILLED</text>
  <text x="138" y="345" fill="#991B1B" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">864b1<tspan dy="-4" font-size="9">(+2)</tspan><tspan dy="4"> [Halberstadt III*]</tspan></text>
  <text x="138" y="366" fill="#1E293B" font-family="#{FONT_SANS}" font-size="11.5" font-weight="600">u₄ ≡ 1 (mod 4), u₆ ≡ 3 (mod 8) forces w₂ = −1 ≠ +1</text>

  <!-- 3 Open Amber Card -->
  <rect x="42" y="392" width="484" height="82" rx="8" fill="#FFFBEB" stroke="#D97706" stroke-width="2.2"/>
  <rect x="42" y="392" width="484" height="24" rx="6" fill="#D97706"/>
  <text x="56" y="409" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12" font-weight="800">3 OPEN TWISTS REMAINING (UNCONDITIONALLY LOCKED)</text>
  <text x="56" y="438" fill="#78350F" font-family="#{FONT_SANS}" font-size="12" font-weight="700">864a1<tspan dy="-4" font-size="9">(+2)</tspan><tspan dy="4"> [2|B, A ≡ 3 mod 4]  |  864b1</tspan><tspan dy="-4" font-size="9">(−6)</tspan><tspan dy="4"> [A ≡ 6 mod 24]</tspan></text>
  <text x="56" y="460" fill="#78350F" font-family="#{FONT_SANS}" font-size="12" font-weight="700">864c1<tspan dy="-4" font-size="9">(+2)</tspan><tspan dy="4"> [A ≡ 18 mod 24]  +  Window 2 Lock: C ≡ 9 (mod 16)</tspan></text>

  <!-- Bonus A03 Good-at-2 & Z0(11) -->
  <rect x="42" y="486" width="484" height="104" rx="8" fill="#FFFFFF" stroke="#0284C7" stroke-width="2.0"/>
  <text x="58" y="510" fill="#0369A1" font-family="#{FONT_SANS}" font-size="13" font-weight="800">Additional Lean-Verified Structural Reductions</text>
  <text x="58" y="532" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">4|A Good-at-2 Model: y² + y = x³ + 3kx + m(m+1), odd Δ</text>
  <text x="58" y="552" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">ProofB: Z₀(11) → 11a1 × E₃₉₆ (no affine ℚ-pts given rank 0)</text>
  <text x="58" y="574" fill="#0369A1" font-family="#{FONT_MONO}" font-size="11.5" font-weight="800">A03: #{prt_str('P2A-SVH')}  (Lean 4 Verified)</text>

  <!-- Right Column: External Landmark Peers (Fiery Vermilion Frame) -->
  <rect x="560" y="112" width="516" height="492" rx="12" fill="#FFF7ED" stroke="#C2410C" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="560" y="112" width="516" height="40" rx="10" fill="#C2410C"/>
  <text x="580" y="138" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="15.5" font-weight="800">Closest External Peers (Deeper ℤ Closure, Higher Stack)</text>
  <text x="580" y="172" fill="#7C2D12" font-family="#{FONT_SANS}" font-size="12.5" font-weight="700">Closing full Diophantine equations via Selmer &amp; Quadratic Chabauty</text>

  <rect x="578" y="186" width="480" height="92" rx="8" fill="#FFFFFF" stroke="#EA580C" stroke-width="2.0"/>
  <rect x="578" y="186" width="8" height="92" rx="3" fill="#EA580C"/>
  <text x="598" y="210" fill="#7C2D12" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Freitas–Naskręcki–Stoll (Compos. Math. 2020)</text>
  <text x="598" y="232" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Closes x² + y³ = z¹¹ completely via Selmer-group Chabauty</text>
  <text x="598" y="250" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Tradeoff: Conditional on GRH across 5 degree-36 number fields</text>
  <text x="598" y="269" fill="#C2410C" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">#{prt_str('P2A-EXT')}  (Peer-Reviewed)</text>

  <rect x="578" y="288" width="480" height="92" rx="8" fill="#FFFFFF" stroke="#EA580C" stroke-width="2.0"/>
  <rect x="578" y="288" width="8" height="92" rx="3" fill="#DC2626"/>
  <text x="598" y="312" fill="#991B1B" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">BDMTV (Annals of Mathematics 2019)</text>
  <text x="598" y="334" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Unconditionally seals X<tspan dy="2" font-size="9">s</tspan><tspan dy="-6" font-size="9">+</tspan><tspan dy="4">(13) ≅ X</tspan><tspan dy="2" font-size="9">ns</tspan><tspan dy="-6" font-size="9">+</tspan><tspan dy="4">(13) ('Cursed Curve')</tspan></text>
  <text x="598" y="352" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Exactly 7 ℚ-points (1 cusp + 6 CM) — powers (3, 4, 13) frontier</text>
  <text x="598" y="371" fill="#DC2626" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">#{prt_str('P2B-EXT')}  (Annals Landmark)</text>

  <rect x="578" y="390" width="480" height="92" rx="8" fill="#FFFFFF" stroke="#D97706" stroke-width="2.0"/>
  <rect x="578" y="390" width="8" height="92" rx="3" fill="#D97706"/>
  <text x="598" y="414" fill="#78350F" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Jaswal (Late-2026 Preprints, Pending Peer Review)</text>
  <text x="598" y="436" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Targets unconditional n = 11, 17, 19 and genus-511 X<tspan dy="2" font-size="9">ns</tspan><tspan dy="-6" font-size="9">+</tspan><tspan dy="4">(121)</tspan></text>
  <text x="598" y="454" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Crucial Gap: n = 13 [(3,4,13)] remains GRH-conditional</text>
  <text x="598" y="473" fill="#B45309" font-family="#{FONT_MONO}" font-size="10.8" font-weight="800">Status: Preprint under review; leaves (3,4,13) #1 open</text>

  <rect x="578" y="492" width="480" height="98" rx="8" fill="#047857"/>
  <text x="596" y="518" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Joint Complementarity on New #1 Frontier (3, 4, 13)</text>
  <text x="596" y="540" fill="#ECFDF5" font-family="#{FONT_SANS}" font-size="12" font-weight="600">BDMTV seals Cartan curve X<tspan dy="2" font-size="9">ns</tspan><tspan dy="-6" font-size="9">+</tspan><tspan dy="4">(13) unconditionally + SVH A03</tspan></text>
  <text x="596" y="559" fill="#ECFDF5" font-family="#{FONT_SANS}" font-size="12" font-weight="600">transfers 864a1<tspan dy="-4" font-size="9">(−3)</tspan><tspan dy="4"> kill &amp; C ≡ 9 (mod 16) in Lean 4 directly</tspan></text>
  <text x="596" y="579" fill="#A7F3D0" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">Joint Pipeline beats both isolated approaches on Nash Utility</text>
BODY
write_svg("fig_03_modular_symplectic_and_twist_elimination_map.svg", 1100, 626, "Domain 2 Gate 2 Modular Symplectic and Twist Elimination Comparison", fig03_body)

# === FIG 04: Domain 3 — Proof-Collision Ceilings & Computational Sieve Frontier ===
sieve_bars = [
  ["Norvig (2000) Python Beal",   18.0, "Bases ≤ 1,000 (legacy)",         "url(#extBarH)", "#7C2D12"],
  ["ABC@Home (Leiden BOINC)",     19.0, "All abc triples c < 2⁶³",        "url(#extBarH)", "#7C2D12"],
  ["SVH Gen-8 (3,5,7) Tier 3",    38.5, "C₀ ≤ 10²¹·¹⁵ (Lean cert.)",      "url(#svhBarH)", "#0C4A6E"],
  ["SVH Gen-8 (3,4,13) Frontier", 40.0, "C₀ ≤ 10²⁷·¹⁴ (23.9T checks)",    "url(#svhBarH)", "#0C4A6E"],
  ["SVH Gen-8 (4,5,23) Peak",     54.0, "3.90 T/s ARM64 NEON (0 hits)",   "url(#cmpBarH)", "#064E3B"]
]
s_svg = +""
sieve_bars.each_with_index do |(lbl, logm, note, grad, dk), i|
  y = 152 + i * 55
  bw = (logm / 60.0) * 430.0
  bg = i.even? ? "#F8FAFC" : "#FFFFFF"
  s_svg << %(<rect x="24" y="#{y - 4}" width="1052" height="44" rx="7" fill="#{bg}"/>\n)
  s_svg << %(<text x="38" y="#{y + 23}" fill="#0F172A" font-family="#{FONT_SANS}" font-size="13.5" font-weight="700">#{esc(lbl)}</text>\n)
  s_svg << %(<rect x="266" y="#{y + 4}" width="430" height="28" rx="6" fill="#E2E8F0" stroke="#0F172A" stroke-width="1.5"/>\n)
  s_svg << %(<rect x="266" y="#{y + 4}" width="#{format('%.1f', bw)}" height="28" rx="6" fill="#{grad}" stroke="#{dk}" stroke-width="1.8"/>\n)
  s_svg << %(<text x="#{format('%.1f', 266 + bw + 10)}" y="#{y + 23}" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">10<tspan dy="-4" font-size="9.5">#{format('%.1f', logm)}</tspan></text>\n)
  s_svg << %(<text x="790" y="#{y + 23}" fill="#334155" font-family="#{FONT_SANS}" font-size="12.5" font-weight="600">#{esc(note)}</text>\n)
end

fig04_body = <<~BODY
  #{header_band(1100, "Domain 3: Proof-Collision Inversion & Computational Verification Frontier", "Fiery Vermilion = Legacy External Searches  |  Electric Blue & Emerald = SVH Gen-8 ARM64 NEON Certified Floors")}

  <text x="38" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">COMPUTATIONAL ENGINE</text>
  <text x="266" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">CERTIFIED HEIGHT CEILING log₁₀(M)  [SCALE 0 to 60]</text>
  <text x="790" y="132" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">VERIFIED OUTPUT / METRIC</text>
  <line x1="24" y1="142" x2="1076" y2="142" stroke="#0F172A" stroke-width="2.0"/>
  #{s_svg}

  <!-- Bottom Two-Panel High-Contrast Analytic Bridge Contrast -->
  <rect x="24" y="444" width="516" height="166" rx="12" fill="#F0F9FF" stroke="#0369A1" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="24" y="444" width="516" height="34" rx="10" fill="#0369A1"/>
  <text x="42" y="467" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="14.5" font-weight="800">SVH Exact Zero-O(·) Proof-Collision Inversion (ProofD)</text>
  <text x="42" y="500" fill="#0F172A" font-family="#{FONT_MONO}" font-size="10.6" font-weight="700">log₁₀(C₀) ≤ (6 − S<tspan dy="2" font-size="8">max</tspan><tspan dy="-2">(6+η)) log₁₀(M</tspan><tspan dy="2" font-size="8">floor</tspan><tspan dy="-2">) − log₁₀((64/27)·4</tspan><tspan dy="-4" font-size="8.5">η</tspan><tspan dy="4">)</tspan></text>
  <text x="42" y="525" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12.5" font-weight="500">Strength: Exact 2¹² cancellation; Lean integer-power certified;</text>
  <text x="42" y="544" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12.5" font-weight="500">converts hardware floors directly into explicit Szpiro targets C₀.</text>
  <text x="42" y="568" fill="#B45309" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">Honest Limit: Conditional bridge — needs external c₄³ ≤ C₀ N⁸.</text>
  <text x="42" y="594" fill="#0369A1" font-family="#{FONT_MONO}" font-size="11.5" font-weight="800">#{prt_str('P3A-SVH')}  (Peak Practicality + Clarity)</text>

  <rect x="560" y="444" width="516" height="166" rx="12" fill="#FFF7ED" stroke="#C2410C" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="560" y="444" width="516" height="34" rx="10" fill="#C2410C"/>
  <text x="578" y="467" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="14.5" font-weight="800">Pasten (2024 Invent. Math. &amp; JNT) &amp; Stewart–Yu (2001)</text>
  <text x="578" y="500" fill="#0F172A" font-family="#{FONT_MONO}" font-size="11.5" font-weight="700">Unconditional subexponential abc via Shimura curves over ℤ</text>
  <text x="578" y="525" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12.5" font-weight="500">Strength: Proves unconditional inequalities over ℤ with zero hypotheses;</text>
  <text x="578" y="544" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12.5" font-weight="500">first major subexponential abc advance in 23 years + Chowla bound.</text>
  <text x="578" y="568" fill="#B45309" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">Honest Limit: Exponential exp(rad<tspan dy="-4" font-size="9">ε</tspan><tspan dy="4">) cannot yet touch polynomial N⁸.</tspan></text>
  <text x="578" y="594" fill="#C2410C" font-family="#{FONT_MONO}" font-size="11.5" font-weight="800">#{prt_str('P3A-EXT')}  (Peak Unconditional Depth)</text>
BODY
write_svg("fig_04_proof_collision_and_sieve_throughput_frontier.svg", 1100, 630, "Domain 3 Proof-Collision Inversion and Computational Sieve Frontier", fig04_body)

# === FIG 05: Domain 4 — Hypergeometric Motives & Rational-to-pFq Bridge ===
fig05_body = <<~BODY
  #{header_band(1100, "Domain 4: Hypergeometric Motives (Pair 4A) & Rational-to-pFq Algorithms (Pair 4B)", "Left: Bold traffic-light motive trace sparsity vs. Kraus Wall  |  Right: SVH Ch03 Electric Blue vs. PWZ (A=B) Vermilion")}

  <!-- Left Panel: Pair 4A -->
  <rect x="24" y="112" width="516" height="494" rx="12" fill="#FFFFFF" stroke="#0F172A" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="24" y="112" width="516" height="38" rx="10" fill="#0369A1"/>
  <text x="42" y="137" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="15" font-weight="800">Pair 4A: Zero-Wall Hypergeometric Motives (γ ∈ ℤ)</text>
  <text x="42" y="169" fill="#334155" font-family="#{FONT_SANS}" font-size="12" font-weight="700">Trace coverage modulo p (lower % = stronger Kraus elimination power)</text>

  <!-- Bold Traffic-Light Trace Sparsity Bars -->
  <text x="42" y="200" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">SVH Rank-3 (3,4,13) q=37 (Pigeonhole)</text>
  <rect x="42" y="209" width="464" height="26" rx="6" fill="#E2E8F0" stroke="#0F172A" stroke-width="1.5"/>
  <rect x="42" y="209" width="96" height="26" rx="6" fill="#059669" stroke="#064E3B" stroke-width="1.6"/>
  <text x="148" y="227" fill="#047857" font-family="#{FONT_MONO}" font-size="12" font-weight="800">≤ 35/169 (20.7%)</text>

  <text x="42" y="260" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">SVH Rank-3 (3,4,13) q=157 (Measured)</text>
  <rect x="42" y="269" width="464" height="26" rx="6" fill="#E2E8F0" stroke="#0F172A" stroke-width="1.5"/>
  <rect x="42" y="269" width="264" height="26" rx="6" fill="#0284C7" stroke="#0C4A6E" stroke-width="1.6"/>
  <text x="316" y="287" fill="#0369A1" font-family="#{FONT_MONO}" font-size="12" font-weight="800">96/169 (56.8%)</text>

  <text x="42" y="320" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">SVH Rank-3 (3,4,13) q=313 (Measured)</text>
  <rect x="42" y="329" width="464" height="26" rx="6" fill="#E2E8F0" stroke="#0F172A" stroke-width="1.5"/>
  <rect x="42" y="329" width="409" height="26" rx="6" fill="#D97706" stroke="#78350F" stroke-width="1.6"/>
  <text x="246" y="347" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12" font-weight="800">149/169 (88.2%)</text>

  <text x="42" y="380" fill="#0F172A" font-family="#{FONT_SANS}" font-size="12.5" font-weight="800">Classical Frey Elliptic Trace Saturation</text>
  <rect x="42" y="389" width="464" height="26" rx="6" fill="#DC2626" stroke="#7F1D1D" stroke-width="1.8"/>
  <text x="274" y="407" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_MONO}" font-size="12" font-weight="800">100% SATURATED (KRAUS WALL)</text>

  <!-- Motive Summary Box -->
  <rect x="42" y="432" width="480" height="156" rx="9" fill="#F8FAFC" stroke="#0F172A" stroke-width="1.8"/>
  <text x="58" y="456" fill="#0369A1" font-family="#{FONT_SANS}" font-size="13" font-weight="800">SVH vs. BCM (2015) / RRV-LMFDB / PVT (2025)</text>
  <text x="58" y="478" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="600">SVH: 77 zero-wall candidates, Rank-3 (3,4,p) and Rank-4</text>
  <text x="58" y="496" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="600">(3,5,p) Eisenstein motives (γ = 0), Lean-checked.</text>
  <text x="58" y="520" fill="#C2410C" font-family="#{FONT_SANS}" font-size="12" font-weight="600">External: BCM Gauss sums + LMFDB HGM atlas +</text>
  <text x="58" y="538" fill="#C2410C" font-family="#{FONT_SANS}" font-size="12" font-weight="600">PVT (arXiv:2512.17845) conditional (5,p,3) machinery.</text>
  <text x="58" y="562" fill="#0369A1" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">4A SVH: #{prt_str('P4A-SVH')}</text>
  <text x="58" y="579" fill="#C2410C" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">4A Ext: #{prt_str('P4A-EXT')}</text>

  <!-- Right Panel: Pair 4B -->
  <rect x="560" y="112" width="516" height="494" rx="12" fill="#FFFFFF" stroke="#0F172A" stroke-width="2.5" filter="url(#cardShadow)"/>
  <rect x="560" y="112" width="516" height="38" rx="10" fill="#C2410C"/>
  <text x="578" y="137" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="15" font-weight="800">Pair 4B: Rational-to-pFq vs. PWZ (A=B) &amp; DLMF Ch. 16</text>
  <text x="578" y="169" fill="#334155" font-family="#{FONT_SANS}" font-size="12" font-weight="700">Side-by-side capability architecture and Planck 3F2 corridor</text>

  <rect x="578" y="182" width="480" height="124" rx="9" fill="#F0F9FF" stroke="#0369A1" stroke-width="2.2"/>
  <rect x="578" y="182" width="9" height="124" rx="4" fill="#0284C7"/>
  <text x="598" y="206" fill="#0C4A6E" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">SVH Chapter 3 + High-School Companion (D1 Access)</text>
  <text x="598" y="228" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Theorem 3.1: Exact single-term 1F0 dichotomy (a=0 / b=0 / split)</text>
  <text x="598" y="248" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Twin-Disk Duality (|z| &lt; |p| and |z| &gt; |p|) + Stage-4 2F1 collapse</text>
  <text x="598" y="268" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Sharp Planck Bounds: 0.7892 &lt; (G(t)-1)/mu(t) &lt; 187/216 (0.8657)</text>
  <text x="598" y="292" fill="#0369A1" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">#{prt_str('P4B-SVH')}  (Strict Educator Leader)</text>

  <rect x="578" y="318" width="480" height="124" rx="9" fill="#FFF7ED" stroke="#C2410C" stroke-width="2.2"/>
  <rect x="578" y="318" width="9" height="124" rx="4" fill="#EA580C"/>
  <text x="598" y="342" fill="#7C2D12" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Petkovsek-Wilf-Zeilberger (A=B) &amp; NIST DLMF Ch. 16</text>
  <text x="598" y="364" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Gosper, Zeilberger creative telescoping, WZ certificates &amp; Hyper</text>
  <text x="598" y="384" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Universal decision procedures for ALL holonomic pFq sums</text>
  <text x="598" y="404" fill="#1E293B" font-family="#{FONT_SANS}" font-size="12" font-weight="500">Global CAS standard (Mathematica, Maple, SymPy) + DLMF catalog</text>
  <text x="598" y="428" fill="#C2410C" font-family="#{FONT_MONO}" font-size="11.2" font-weight="800">#{prt_str('P4B-EXT')}  (#1 Overall Champion)</text>

  <rect x="578" y="454" width="480" height="134" rx="9" fill="#047857"/>
  <text x="596" y="479" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="13.5" font-weight="800">Verdict on Pair 4B (Clear Division of Strengths)</text>
  <text x="596" y="503" fill="#ECFDF5" font-family="#{FONT_SANS}" font-size="12" font-weight="600">Parsability Winner: SVH Ch03 (+#{format('%.1f', find_e('P4B-SVH')[:P] - find_e('P4B-EXT')[:P])} pts) — zero prerequisite wall,</text>
  <text x="596" y="522" fill="#ECFDF5" font-family="#{FONT_SANS}" font-size="12" font-weight="600">3-Box decoder, 11-class map, and live 3D roots-of-unity visualizer.</text>
  <text x="596" y="546" fill="#A7F3D0" font-family="#{FONT_SANS}" font-size="12" font-weight="700">Universal Engine Winner: PWZ A=B + DLMF (+#{format('%.1f', find_e('P4B-EXT')[:T] - find_e('P4B-SVH')[:T])} T, +#{format('%.1f', find_e('P4B-EXT')[:R] - find_e('P4B-SVH')[:R])} R) —</text>
  <text x="596" y="565" fill="#A7F3D0" font-family="#{FONT_SANS}" font-size="12" font-weight="700">unmatched symbolic breadth across combinatorics &amp; physics.</text>
BODY
write_svg("fig_05_hypergeometric_motives_and_rational_series_bridge.svg", 1100, 626, "Domain 4 Hypergeometric Motives and Rational-to-Hypergeometric Series Comparison", fig05_body)

# === FIG 06: Domain 5 — Visual Complex Analysis, Argand Clocks & Applied Models ===
d5_items = [
  ["5A: SVH Argand Clocks & 4,444 Atlas",  ENTRIES.find { |e| e[:id] == "P5A-SVH" }],
  ["5A: Needham Visual Complex Analysis",  ENTRIES.find { |e| e[:id] == "P5A-EXT" }],
  ["5B: SVH Newsvendor / 360-Filter / W6", ENTRIES.find { |e| e[:id] == "P5B-SVH" }],
  ["5B: AHM / Simpson / Hillery-Zubairy",  ENTRIES.find { |e| e[:id] == "P5B-EXT" }]
]
d5_svg = +""
d5_items.each_with_index do |(lbl, e), idx|
  y0 = 114 + idx * 112
  is_svh = (e[:side] == "SVH")
  bg  = is_svh ? "#F0F9FF" : "#FFF7ED"
  bd  = is_svh ? "#0369A1" : "#C2410C"
  bar = is_svh ? "#0284C7" : "#EA580C"
  hd  = is_svh ? "#0C4A6E" : "#7C2D12"
  d5_svg << %(<rect x="24" y="#{y0}" width="1052" height="98" rx="10" fill="#{bg}" stroke="#{bd}" stroke-width="2.4" filter="url(#cardShadow)"/>\n)
  d5_svg << %(<rect x="24" y="#{y0}" width="11" height="98" rx="4" fill="#{bar}"/>\n)
  d5_svg << %(<text x="48" y="#{y0 + 28}" fill="#{hd}" font-family="#{FONT_SANS}" font-size="14.5" font-weight="800">#{esc(lbl)}</text>\n)
  d5_svg << %(<text x="48" y="#{y0 + 50}" fill="#334155" font-family="#{FONT_SANS}" font-size="11.8" font-weight="600">#{esc(e[:status])}</text>\n)
  d5_svg << %(<text x="48" y="#{y0 + 76}" fill="#0F172A" font-family="#{FONT_MONO}" font-size="11.5" font-weight="700">Educator U=#{format('%.1f', e[:u_edu_geo])}  |  Engineer U=#{format('%.1f', e[:u_eng_geo])}  |  Researcher U=#{format('%.1f', e[:u_res_geo])}</text>\n)
  [["P", e[:P], "#0284C7", "#0C4A6E", y0 + 13], ["R", e[:R], "#059669", "#064E3B", y0 + 41], ["T", e[:T], "#EA580C", "#7C2D12", y0 + 69]].each do |tag, val, col, dk, by|
    d5_svg << %(<text x="582" y="#{by + 15}" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">#{tag}</text>\n)
    d5_svg << %(<rect x="606" y="#{by}" width="380" height="20" rx="5" fill="#FFFFFF" stroke="#0F172A" stroke-width="1.4"/>\n)
    d5_svg << %(<rect x="606" y="#{by}" width="#{format('%.1f', val * 3.8)}" height="20" rx="5" fill="#{col}" stroke="#{dk}" stroke-width="1.4"/>\n)
    d5_svg << %(<text x="996" y="#{by + 15}" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12.5" font-weight="800">#{format('%.1f', val)}</text>\n)
  end
end

fig06_body = <<~BODY
  #{header_band(1100, "Domain 5: Visual Complex Analysis, Argand Clocks & Applied Models", "Electric Blue = SVH 4,444-Clock Atlas & 360-Harmonic Studio  |  Fiery Vermilion = Needham, AHM, Simpson & Hillery-Zubairy")}
  #{d5_svg}
  <rect x="24" y="568" width="1052" height="44" rx="10" fill="#0F172A"/>
  <text x="550" y="595" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="13" font-weight="700">Key Verdict: SVH wins Parsability &amp; Interactive Pedagogy (+#{format('%.1f', find_e('P5A-SVH')[:P] - find_e('P5A-EXT')[:P])} P vs Needham); External Classics win Universal Industrial &amp; Physical Scope</text>
BODY
write_svg("fig_06_argand_clocks_harmonics_and_applied_models.svg", 1100, 632, "Domain 5 Visual Complex Analysis Argand Clocks and Applied Models Comparison", fig06_body)

# === FIG 07: Persona Sensitivity & Complementarity Multiplier Verdict ===
p_keys = %i[bal edu eng res]
bar_svg = +""
p_keys.each_with_index do |k, i|
  cfg = PERSONAS[k]
  gx = 76 + i * 246
  base_y = 434.0
  svh_v = mean(SVH_ENTRIES, :"u_#{k}_geo")
  ext_v = mean(EXT_ENTRIES, :"u_#{k}_geo")
  cmp_v = mean(COMPOSITES,  :"u_#{k}_geo")

  [[svh_v, "url(#svhBar)", "#0C4A6E", 0], [ext_v, "url(#extBar)", "#7C2D12", 58], [cmp_v, "url(#cmpBar)", "#064E3B", 116]].each do |val, grad, dk, off|
    bh = (val / 100.0) * 276.0
    by = base_y - bh
    bar_svg << %(<rect x="#{gx + off}" y="#{format('%.1f', by)}" width="50" height="#{format('%.1f', bh)}" rx="7" fill="#{grad}" stroke="#{dk}" stroke-width="2.0" filter="url(#cardShadow)"/>\n)
    bar_svg << %(<text x="#{gx + off + 25}" y="#{format('%.1f', by - 9)}" text-anchor="middle" fill="#{dk}" font-family="#{FONT_MONO}" font-size="13" font-weight="800">#{format('%.1f', val)}</text>\n)
  end

  bar_svg << %(<text x="#{gx + 83}" y="460" text-anchor="middle" fill="#0F172A" font-family="#{FONT_SANS}" font-size="14" font-weight="800">#{esc(cfg[:label])}</text>\n)
  wp, wr, wt = cfg[:w].map { |w| (w * 100).round }
  bar_svg << %(<text x="#{gx + 83}" y="480" text-anchor="middle" fill="#475569" font-family="#{FONT_MONO}" font-size="11.5" font-weight="700">w = (#{wp}P / #{wr}R / #{wt}T)</text>\n)
  winner = svh_v > ext_v ? "Single Leader: SVH" : "Single Leader: External"
  wbg    = svh_v > ext_v ? "#0369A1" : "#C2410C"
  bar_svg << %(<rect x="#{gx + 3}" y="489" width="160" height="22" rx="6" fill="#{wbg}"/>\n)
  bar_svg << %(<text x="#{gx + 83}" y="504" text-anchor="middle" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="11.5" font-weight="800">#{winner}</text>\n)
end

fig07_body = <<~BODY
  #{header_band(1100, "Grand Synthesis: Persona Sensitivity & The Complementarity Multiplier", "10-Pair Mean Nash/Cobb-Douglas Geometric Usefulness (Weighted AM–GM) — Electric Blue (SVH) vs. Fiery Vermilion (Ext) vs. Emerald (Joint)")}

  <!-- Bold High-Contrast Legend -->
  <rect x="242" y="108" width="20" height="16" rx="4" fill="url(#svhBar)" stroke="#0C4A6E" stroke-width="1.6"/>
  <text x="270" y="121" fill="#0C4A6E" font-family="#{FONT_SANS}" font-size="13" font-weight="800">SVH Mean (10 Frameworks)</text>
  <rect x="492" y="108" width="20" height="16" rx="4" fill="url(#extBar)" stroke="#7C2D12" stroke-width="1.6"/>
  <text x="520" y="121" fill="#7C2D12" font-family="#{FONT_SANS}" font-size="13" font-weight="800">External Mean (10 Peers)</text>
  <rect x="730" y="108" width="20" height="16" rx="4" fill="url(#cmpBar)" stroke="#064E3B" stroke-width="1.6"/>
  <text x="758" y="121" fill="#064E3B" font-family="#{FONT_SANS}" font-size="13" font-weight="800">Joint Composite Pipeline</text>

  <!-- Crisp Grid Lines -->
  #{[0, 20, 40, 60, 80, 100].map do |v|
      yy = 434.0 - (v / 100.0) * 276.0
      %(<line x1="60" y1="#{format('%.1f', yy)}" x2="1054" y2="#{format('%.1f', yy)}" stroke="#CBD5E1" stroke-width="1.2"/>
        <text x="48" y="#{format('%.1f', yy + 4)}" text-anchor="end" fill="#0F172A" font-family="#{FONT_MONO}" font-size="12" font-weight="700">#{v}</text>)
    end.join("\n  ")}
  <line x1="60" y1="434" x2="1054" y2="434" stroke="#0F172A" stroke-width="2.5"/>
  #{bar_svg}

  <!-- Bold Dark Synthesis Banner -->
  <rect x="24" y="528" width="1052" height="80" rx="12" fill="#064E3B" stroke="#0F172A" stroke-width="2.2" filter="url(#cardShadow)"/>
  <text x="44" y="555" fill="#FFFFFF" font-family="#{FONT_SANS}" font-size="14.5" font-weight="800">Complementarity Multiplier Theorem (Verified Across All 4 Personas)</text>
  <text x="44" y="578" fill="#D1FAE5" font-family="#{FONT_SANS}" font-size="12.5" font-weight="600">SVH leads Parsability &amp; Practical Pedagogy/Engineering (3 of 4 personas); External Peers lead Unconditional Research Depth.</text>
  <text x="44" y="597" fill="#6EE7B7" font-family="#{FONT_MONO}" font-size="12" font-weight="800">Composing both raises Nash Utility by +#{format('%.1f', mean(COMPOSITES, :u_bal_geo) - [mean(SVH_ENTRIES, :u_bal_geo), mean(EXT_ENTRIES, :u_bal_geo)].max)} pts (Balanced) and +#{format('%.1f', mean(COMPOSITES, :u_res_geo) - mean(EXT_ENTRIES, :u_res_geo))} pts (Researcher) over the best single side.</text>
BODY
write_svg("fig_07_persona_sensitivity_and_complementarity_verdict.svg", 1100, 628, "Grand Synthesis Persona Sensitivity and Complementarity Multiplier", fig07_body)

# ------------------------------------------------------------------------------
# 6. Print Complete Deterministic Ledger (Single Source of Truth for Markdown)
# ------------------------------------------------------------------------------
puts "=== SVH COMPARATIVE ATLAS — VERIFIED COMPUTATIONAL LEDGER ==="
puts "CSV Written: #{csv_path} (#{ENTRIES.size} rows)"
puts "SVGs Written: 8 files in #{FIG_DIR} (all REXML-verified, 0 exclamation points)"
puts ""
printf "%-8s | %-6s | %-28s | %5s | %5s | %5s | %5s | %5s | %5s | %5s | %3s | %3s\n",
       "ID", "Side", "Short Name", "P", "R", "T", "U_Bal", "U_Edu", "U_Eng", "U_Res", "P2D", "P3D"
puts "-" * 116
ENTRIES.each do |e|
  printf "%-8s | %-6s | %-28s | %5.1f | %5.1f | %5.1f | %5.1f | %5.1f | %5.1f | %5.1f | %3s | %3s\n",
         e[:id], e[:side], e[:short_name][0, 28], e[:P], e[:R], e[:T],
         e[:u_bal_geo], e[:u_edu_geo], e[:u_eng_geo], e[:u_res_geo],
         e[:pareto_2d] ? "YES" : "-", e[:pareto_3d] ? "YES" : "-"
end

puts "\n=== PAIRWISE DELTAS (SVH minus External, Nash Geo) ==="
%w[1A 1B 2A 2B 3A 3B 4A 4B 5A 5B].each do |pid|
  s = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "SVH" }
  x = ENTRIES.find { |e| e[:pair] == pid && e[:side] == "External" }
  c = COMPOSITES.find { |z| z[:pair] == pid }
  printf "Pair %s | dP=%+6.1f | dR=%+6.1f | dT=%+6.1f | dU_bal=%+6.1f | dU_edu=%+6.1f | dU_eng=%+6.1f | dU_res=%+6.1f | Comp_bal=%.1f\n",
         pid, s[:P] - x[:P], s[:R] - x[:R], s[:T] - x[:T],
         s[:u_bal_geo] - x[:u_bal_geo], s[:u_edu_geo] - x[:u_edu_geo],
         s[:u_eng_geo] - x[:u_eng_geo], s[:u_res_geo] - x[:u_res_geo], c[:u_bal_geo]
end

puts "\n=== AGGREGATE 10-PAIR MEANS (Linear & Nash Geo) ==="
printf "SVH Mean      | P=%5.2f | R=%5.2f | T=%5.2f | Bal_lin=%5.2f Bal_geo=%5.2f | Edu_geo=%5.2f | Eng_geo=%5.2f | Res_geo=%5.2f\n",
       svh_p, svh_r, svh_t, mean(SVH_ENTRIES, :u_bal_lin), mean(SVH_ENTRIES, :u_bal_geo),
       mean(SVH_ENTRIES, :u_edu_geo), mean(SVH_ENTRIES, :u_eng_geo), mean(SVH_ENTRIES, :u_res_geo)
printf "External Mean | P=%5.2f | R=%5.2f | T=%5.2f | Bal_lin=%5.2f Bal_geo=%5.2f | Edu_geo=%5.2f | Eng_geo=%5.2f | Res_geo=%5.2f\n",
       ext_p, ext_r, ext_t, mean(EXT_ENTRIES, :u_bal_lin), mean(EXT_ENTRIES, :u_bal_geo),
       mean(EXT_ENTRIES, :u_edu_geo), mean(EXT_ENTRIES, :u_eng_geo), mean(EXT_ENTRIES, :u_res_geo)
printf "Joint Comp.   | P=%5.2f | R=%5.2f | T=%5.2f | Bal_lin=%5.2f Bal_geo=%5.2f | Edu_geo=%5.2f | Eng_geo=%5.2f | Res_geo=%5.2f\n",
       mean(COMPOSITES, :P), mean(COMPOSITES, :R), mean(COMPOSITES, :T),
       mean(COMPOSITES, :u_bal_lin), mean(COMPOSITES, :u_bal_geo),
       mean(COMPOSITES, :u_edu_geo), mean(COMPOSITES, :u_eng_geo), mean(COMPOSITES, :u_res_geo)

puts "\n=== 2D (P, R) PARETO OPTIMAL SET ==="
ENTRIES.select { |e| e[:pareto_2d] }.each { |e| puts "  #{e[:id]} (#{e[:short_name]}): P=#{format('%.2f', e[:P])}, R=#{format('%.2f', e[:R])}, T=#{format('%.2f', e[:T])}" }
puts "\n=== 3D (P, R, T) PARETO OPTIMAL SET ==="
ENTRIES.select { |e| e[:pareto_3d] }.each { |e| puts "  #{e[:id]} (#{e[:short_name]}): P=#{format('%.2f', e[:P])}, R=#{format('%.2f', e[:R])}, T=#{format('%.2f', e[:T])}" }
