# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wiseman’s counting identity for restricted set partitions

## Original statement

    For each nonnegative integer $n$, write $[n]=\{1,\ldots,n\}$ and $[0]=\varnothing$. Let $L_n$ consist of the partitions of all subsets $S\subseteq[n]$ such that no block contains both $x$ and $x+1$ for any $x$ with $1\le x<x+1\le n$. Let $R_n$ consist of the partitions of the whole set $[n+1]$ such that, for every $x$ with $1\le x$ and $x+2\le n+1$, if $x$ and $x+2$ belong to the same block, then $x+1$ belongs to that block as well. Prove that
    
    $$|L_n|=|R_n|\qquad\text{for every }n\ge 0.$$

## Source or original work

    Gus Wiseman, comment dated November 25, 2019 in OEIS A261041. The Name field specifies the partial partitions and the Offset field gives the starting index.

## Definitions and assumptions

    A partition is an unordered family of pairwise disjoint nonempty blocks whose union is the set being partitioned. The empty subset is allowed and has one partition, with no blocks. Consecutiveness is measured in the ambient integer interval. At $n=0$ the right-hand class contains the unique partition of $\{1\}$.
