# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Korsky’s finite upper bound for avoiding arithmetic progressions in subset sums

## Original statement

    For a finite set $A$ of positive integers, its set of subset sums is
    
    $$H(A)=\left\{\sum_{a\in B}a\mid B\subseteq A\right\}.$$
    
    The empty subset contributes $0$. Let $g_k(n)$ be the least positive integer $N$ for which there is an $n$-element set $A\subseteq\{1,\ldots,N\}$ such that $H(A)$ contains no nonconstant $k$-term arithmetic progression. Such a progression consists of $x,x+d,\ldots,x+(k-1)d$ with $d>0$.
    
    Under the assumptions below, define
    
    $$q_{p,k}=\min\{p,k\}-1,\qquad \rho_{p,k}(n)=\max\left\{q_{p,k}-1,\left\lceil\frac{2n}{q_{p,k}}\right\rceil\right\}.$$
    
    Then
    
    $$g_k(n)<2p^{\rho_{p,k}(n)-1}.$$

## Source or original work

    Samuel Korsky, Arithmetic Progression-Free Subset-Sum Sets, arXiv:2606.24139v1 (June 23, 2026). Theorem 1.3, inequality (1.9), printed p. 3.

## Definitions and assumptions

    Let $k,p,n$ be integers with $k\ge 3$ and $n\ge 1$. Assume $p\ge 3$ is prime.
