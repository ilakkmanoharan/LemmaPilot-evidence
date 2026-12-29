---
title: "A sharp restoration budget and matched-history conditional Wilson laws"
author: "Ilakkuvaselvi Manoharan"
affiliation: "Independent Researcher, Naperville, Illinois, USA"
orcid: "0009-0008-8073-5416"
date: "2026-12-29"
id: "W6-D1.R3.H11.R1.H1-v0.1"
license: "CC BY 4.0"
---

## Finite restoration estimate

Use the rectangular periodic lattice and notation of R1. For any relative sign cochain f define d₀ = minλ |f+dλ| and d_R = min_{λ|R=0}|f+dλ|, where |·| counts plaquettes. Choose an unrestricted minimizer λ₀ and t = f+dλ₀. Define q_star = the minimum, over z∈ker d, of the number of nonzero entries of λ₀+z on R, counting revealed mismatches. This minimum is over a finite set. It depends on the chosen residual t, not on which λ₀ attains t.

For a minimizing z, let b be the cochain equal to λ₀+z on R and zero elsewhere. Then λ = λ₀+z+b is zero on R and its residual is t+db. Each link enters six distinct plaquettes in four dimensions (side lengths at least three). Thus

$$
d_0\leq d_R\leq d_0+6q_*.
$$

The upper bound is sharp: take R=E and f=d1_e for one link e. Here d₀=0, d_R=6 because the only hidden-supported transport is zero, and q_star=1: λ₀=1_e allows one mismatch; zero would contradict dλ₀ ≠ 0. Equality d_R=d₀ follows for a forest R by R1. If R1 fails for the selected t, another unrestricted minimizing residual might still be attainable; failure is not by itself a lower bound d_R>d₀.

A constructive computable certificate replaces q_star by q_T ≥ q_star: choose a spanning forest T of R, for each of 16 seam characters integrate the desired values on T, count mismatched chords, and take the smallest count. This checks only four character bits after the forest construction; it is not claimed to solve the general minimum-mismatch problem. Always q_star ≤ min(q_T, the number of nonzero entries of λ₀ on R), and the latter bound has an explicit correction witness.

## Conditional Wilson likelihood

For two sign fields σ and τ, f(p)=1 when their signs differ. Fix the identical values x∈SU(2)^R in both models. Their conditional densities on hidden links are explicitly proportional to the exponentials of βΣₚ σₚ ReTr(Uₚ)/2 and βΣₚ τₚ ReTr(Uₚ)/2 relative to product Haar on H. This defines densities for every fixed x, including points of marginal probability zero. For λ zero on R, multiplication U_e↦(-1)^λ(e)U_e is a measure-preserving bijection of that conditional fiber. Center factors change plaquette signs by dλ.

If the residual has weight d, the two transported exponents differ by a function X whose range lies in [-2βd,2βd] for β≥0. Therefore |log Z₁(x)-log Z₂(x)| ≤2βd. With P and Q the transported conditional laws, in either orientation KL(P||Q) is log E_P exp(X) - E_P X for a suitable signed X. Its value is at most 4βd by boundedness, and at most 2β²d² by Hoeffding's bounded-variable inequality (range length 4βd).

For total variation, let L=dQ/dP have range [a,b], mean one, and b/a≤exp(4βd). The line joining (a,0) and (b,b-1) bounds (L-1)_+ from above. Integration gives TV≤(1-a)(b-1)/(b-a); maximizing for fixed ratio b/a=k gives (sqrt(k)-1)/(sqrt(k)+1). Thus TV≤tanh(βd). Degenerate constant densities give TV zero. These bounds hold uniformly over the matched fixed values, without requiring independent hidden links.

## Scope and falsifiable limitations

The estimates apply to conditional fibers with the same fixed link coordinates, not arbitrary distinct histories, not a coupling of the history marginals, and not a claim that six times q_star has physical scaling or locality. For exact f=dλ₀ and a compatible R, the residual is zero and the conditional laws match exactly after transport. A forest R suffices; a graph with cycles can obstruct that conclusion. Fully revealed links illustrate sharpness of the count bound, not sharpness of the conditional KL estimate. Physical history representation, thermal averaging, weak-coupling bounds on q_T or d_R, and continuum reconstruction remain open.

## Evidence

Run `python experiments/fixed_reveal_check.py`; exact synthetic bitset tests include 240 restoration inequalities and 9 sharp all-fixed examples on three tori. The scalar Lean candidates in `formal/RevealRestore.lean` are unexecuted and do not formalize topology or conditional measure theory. No approved axiom or kernel verdict is available. Author-directed research with AI assistance; see integrated manuscript for contextual literature and limits.
