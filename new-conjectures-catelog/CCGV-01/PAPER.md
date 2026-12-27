# CCGV-01: Universal spiral trajectory theorem

**Ilakkuvaselvi Manoharan** — Independent Researcher, Naperville, Illinois, USA  
ORCID: https://orcid.org/0009-0008-8073-5416  
27 December 2026 · v0.1 · AI-assisted research draft, not peer reviewed. Manuscript license: CC BY 4.0 (original text only).  
Original conversation: https://chatgpt.com/share/6b318db5-ca3c-83ea-832b-504c40f36e16

**Status:** Analytical theorem (conditional kinematics); discrete contraction candidate. No Lean kernel check claimed.

## Abstract
A visible spiral need not imply attraction. We give a necessary and sufficient local kinematic condition for a logarithmic spiral and an exact radial law for a discrete rotating map. Neither asserts a gravitational force law.

## Statement and proof
Let a continuously differentiable curve have positive radius $r(t)$ and an unwrapped polar angle $\theta(t)$ with $\dot\theta>0$ on an interval. Define $v_r=\dot r$ and $v_\theta=r\dot\theta$. If $v_r=-k v_\theta$ for a constant $k\ge 0$, then
$$\frac{d\log r}{dt}=-k\dot\theta,\qquad r(t)=r_0\exp(-k(\theta(t)-\theta_0)).$$
Integrate the first equality; differentiating the second proves the converse. For a variable $k(t)$ the exponent is $-\int k(t)\dot\theta(t)dt$; no constant pitch follows. If $\theta(t)$ has a finite limit, even positive $k$ need not drive $r$ to zero. If $\theta\to\infty$ and $k>0$, every positive target radius is reached by the angular threshold $\log(r_0/r_*)/k$.

For discrete $z_{n+1}=q e^{i\omega} z_n$, $q\ge0$, induction yields $|z_n|=q^n|z_0|$. For $0<q<1$ and $0<r_*<|z_0|$ capture occurs by $n=\lceil\log(r_*/|z_0|)/\log q\rceil$. At $q=1$ a nonzero initial radius persists; at $q>1$ it grows; $q=0$ reaches zero in one step. The direction of rotation does not change any radial result.

## Research frontier
For variable contraction factors $q_j>0$, prove target entry from divergence of $\sum -\log q_j$, and transport this to actual dissipative dynamical maps only where a valid radial Lyapunov function exists. For Collatz a separate arithmetic Lyapunov inequality is needed: the analogy is not a proof of descent. Finite rational recurrence tests use the included experiment script. The candidate Lean theorem formalizes only the scalar recurrence, not the differential equation or Collatz.

## Background
The original chat above provides the kinematic hypothesis. The result follows from elementary differential calculus, not a new law of gravity.

## Verification and release status
Analytical arguments are subject to independent review. Reproduce relevant finite/synthetic checks with `python3 ../CCGV_validation.py` from this folder. Numerical checks do not prove general results. See `../VERIFICATION.md` for Lean/toolchain status and `../../theroy/CCGV/` for the preserved discussion in full archives. No venue acceptance or DOI is claimed.
