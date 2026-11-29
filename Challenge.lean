/-
Copyright 2026 The Formal Conjectures Authors.
Modifications Copyright 2026 Eonwoo Yoo.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
module

public import Mathlib.Data.Set.Finite.Basic

@[expose] public section

/-!
# Ben Green's Open Problem 22: Moreira's Monochromatic Sum-Product Theorem (2017)

For every finite colouring of $\mathbb{N}$, there are infinitely many pairs $(x, y) \in \mathbb{N}^2$
with $x > 0$ and $y > 0$ such that $x$, $x + y$, and $xy$ all receive the same colour.

This file reproduces `Green22.green_22.variants.moreira_infinite` verbatim in namespace and type
from `google-deepmind/formal-conjectures` (`FormalConjectures/GreensOpenProblems/22.lean` at commit
`f606af160664c5a10952e9a957b100a1cd45bbeb`).

*References:*
- J. Moreira, *Monochromatic sums and products in $\mathbb{N}$*, Ann. of Math. (2) **185**
  (2017), no. 3, 1069–1090, https://doi.org/10.4007/annals.2017.185.3.10 (arXiv:1605.01469).
- B. Green, *100 Open Problems*, Problem 22,
  https://people.maths.ox.ac.uk/greenbj/papers/open-problems.pdf#problem.22.
-/

namespace Green22

/--
[Mo17, Corollary 1.5] For any finite coloring of $\mathbb{N}$ there exist (infinitely many)
$x, y \in \mathbb{N}$ such that $\{xy, x + y\}$ is monochromatic.

This guarantees that $N_0(r)$ is well-defined.

Note: [Mo17] also establishes that $x$ is of the same colour.
-/
theorem green_22.variants.moreira_infinite :
    ∀ (r : ℕ) (coloring : ℕ → Fin r),
    Set.Infinite { p : ℕ × ℕ |
      0 < p.1 ∧ 0 < p.2 ∧
      coloring p.1 = coloring (p.1 * p.2) ∧
      coloring p.1 = coloring (p.1 + p.2) } := by
  sorry

end Green22
