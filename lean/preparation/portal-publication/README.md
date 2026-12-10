# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Barker’s recurrence conjecture for leafless spanning subgraphs of a three-row grid (OEIS A301976)

## Original statement

    For each positive integer $n$, form the $3\times n$ grid graph by joining horizontally or vertically adjacent grid points. Let $a(n)$ be the number of edge subsets for which every vertex of the resulting spanning subgraph has degree different from $1$. Barker conjectured that the following holds for every integer $n>4$.
    
    $$a(n)=12a(n-1)-6a(n-2)-20a(n-3)-5a(n-4).$$

## Source or original work

    Peter Kagey, OEIS A301976, “Number of no-leaf subgraphs of the 3 X n grid” (29 March 2018). Barker’s recurrence conjecture appears in FORMULA under 30 March 2018. [OEIS A301976, recurrence](https://oeis.org/A301976#:~:text=a%28n%29%20%3D%2012%2Aa%28n%2D1%29%20%2D%206%2Aa%28n%2D2%29%20%2D%2020%2Aa%28n%2D3%29%20%2D%205%2Aa%28n%2D4%29%20for%20n%3E4.)

## Definitions and assumptions

    All $3n$ vertices are retained. Isolated vertices and the empty edge set are allowed. The recurrence uses subtraction in the integers.
