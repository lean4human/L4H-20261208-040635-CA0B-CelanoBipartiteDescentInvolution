# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Celano–Sieger–Spiro Problem 6.3: A sign-reversing involution for bipartite graphs

## Original statement

    Let $G=([n],E)$ be a finite simple bipartite graph, and let $D$ be any orientation of $G$. A labeling is a bijection $\sigma:[n]\to[n]$. Let $\operatorname{des}_D(\sigma)$ be the number of arcs $u\to v$ in $D$ with $\sigma(u)>\sigma(v)$. An ordering $(v_1,\ldots,v_n)$ of the vertices is an **even sequence** if, for each $1\le k\le n$, the induced graph $G[\{v_1,\ldots,v_k\}]$ has an even number of edges.
    
    Construct an explicit map $\varphi:S_n\to S_n$ on the labelings satisfying all three conditions.
    
    1. $\varphi(\varphi(\sigma))=\sigma$ for every $\sigma\in S_n$.
    2. $\varphi(\sigma)=\sigma$ exactly when the inverse labeling $(\sigma^{-1}(1),\ldots,\sigma^{-1}(n))$ is an even sequence.
    3. For every $\sigma$ with $\varphi(\sigma)\ne\sigma$,
       $$(-1)^{\operatorname{des}_D(\sigma)}=-(-1)^{\operatorname{des}_D(\varphi(\sigma))}.$$

## Source or original work

    Kyle Celano, Nicholas Sieger and Sam Spiro, Eulerian Polynomials for Digraphs, arXiv:2309.07240v2 (2023), Problem 6.3, pp. 33–34.

## Definitions and assumptions

    The graph is finite, simple and bipartite on [n]. Its orientation has exactly one arc per undirected edge. The labels form a bijection onto [n].
