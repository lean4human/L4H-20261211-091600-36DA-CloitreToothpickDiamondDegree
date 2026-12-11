# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The degree of the V-toothpick diamond birth polynomial

## Original statement

    In the isolated diamond of size $q$, let $b_q(t)$ count the vertices born at age $t$, including the seed at age zero. Its birth polynomial is
    
    $$P_q(z)=\sum_{t\ge 0} b_q(t)z^t.$$
    
    Does the identity
    
    $$\deg P_q=2q-3$$
    
    hold for every dyadic integer $q\ge 2$? Equivalently, is there a birth at age $2q-3$ and no birth at any later age in every such diamond?

## Source or original work

    Benoît Cloitre, On the V-toothpick sequence, 2026. Section Nine, page thirty, the paragraph on degree identities.

## Definitions and assumptions

    Take $q=2^k$ with $k\ge 1$. Use the honeycomb lattice with vertices $A(x,w)$ and $B(x,w)$ for $x,w\in\mathbb{Z}$. The neighbors of $A(x,w)$ are $B(x,w)$, $B(x-1,w)$, and $B(x,w-1)$.
    
    Retain the vertices satisfying
    
    $$x\ge 1,\qquad -x\le w\le x-1,\qquad x+|w|\le q-1,$$
    
    and omit the vertices $A(x,-x)$. In this domain the seed $A(1,0)$ is born at age zero, and all other vertices are initially intact. At each step, vertices born at the preceding age propose to all their retained neighbors. An intact vertex becomes born on receiving one proposal, becomes permanently blocked on receiving two or three simultaneous proposals, and otherwise stays intact. Each birth sends proposals only in the next step. Born and blocked vertices ignore all later proposals. Cloitre’s Proposition Eleven identifies the birth polynomial of this isolated growth with the recursively defined diamond polynomial.
