# Moreira's Monochromatic Sum-Product Theorem (2017) in Lean 4

A complete, sorry-free Lean 4 (`v4.35.0-rc2` / Mathlib `v4.35.0-rc2`) formalization of **Joel Moreira's Theorem (*Annals of Mathematics*, 2017)** for Ben Green's Open Problem 22:

> **Theorem (`Green22.green_22.variants.moreira_infinite`).**
> For every $r \in \mathbb{N}$ and every $r$-colouring $c : \mathbb{N} \to \operatorname{Fin} r$, there are infinitely many pairs $(x, y) \in \mathbb{N}^2$ with $x > 0$ and $y > 0$ such that
> $$c(x) = c(x \cdot y) = c(x + y).$$

## Exact Upstream Correspondence

`Challenge.lean` reproduces `Green22.green_22.variants.moreira_infinite` verbatim in namespace and type from [`google-deepmind/formal-conjectures`](https://github.com/google-deepmind/formal-conjectures/blob/f606af160664c5a10952e9a957b100a1cd45bbeb/FormalConjectures/GreensOpenProblems/22.lean).

## Proof Architecture (`Moreira/Proof.lean`, 143 lines)

1. **Piecewise Syndetic Sets (`PS`, `PS.union`, `PS.exists_mem`):** Defines piecewise syndetic subsets of $\mathbb{N}$ and proves elementary finite partition regularity without ultrafilters.
2. **Piecewise-Syndetic van der Waerden (`line_sum`, `PS.vdw`):** Applies Mathlib's Hales–Jewett theorem (`Combinatorics.Line.exists_mono_in_high_dimension`) inside bounded-gap windows to deduce that for any piecewise syndetic set $B$ and $K \in \mathbb{N}$, there exists $y > 0$ such that $\{z \mid \forall i \le K,\, z + i y \in B\}$ is again piecewise syndetic.
3. **Strong Induction on Unused Colours (`main`):** Maintains a multiplier $m > 0$, a piecewise syndetic set $B$, and for each previously used colour $t$ a factorization $m = u Y$ such that $u z$ and $u z + Y$ have colour $t$ for all $z \in B$. Partitioning $B$ by the colour of $m z$ either hits a previously used colour (giving a monochromatic triple $\{u z, u z + Y, m z\}$ with $u z > N$ arbitrarily large) or refines $B$ by `PS.vdw` with $K = m^2$ and advances $m \mapsto m(m y)$.
4. **Infinitude (`moreira_infinite_proved`):** Since every threshold $N$ admits a monochromatic pair with $x > N$, the solution set has an unbounded first projection and is therefore infinite.

## Verification

- **Lean toolchain:** `leanprover/lean4:v4.35.0-rc2` / Mathlib `v4.35.0-rc2`
- **Axioms:** Standard Lean axioms only (`[propext, Classical.choice, Quot.sound]`); zero `sorry`, zero `native_decide`
- **Independent checks:** `lake build`, `leanchecker`, `scripts/check-lean-sources.py`, `scripts/validate-formalization.rb`, and Palomar Comparator (`nanoda` + `con-ron`)

## References

- J. Moreira, *Monochromatic sums and products in $\mathbb{N}$*, Ann. of Math. (2) **185** (2017), no. 3, 1069–1090, https://doi.org/10.4007/annals.2017.185.3.10 (arXiv:1605.01469).
- B. Green, *100 Open Problems*, Problem 22, https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.22.

## License

Apache-2.0 (see `LICENSE`).
