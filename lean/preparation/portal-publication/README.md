# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Heib–Bruschi Conjecture 83 on minimal graphs of Lie algebras with trivial center

## Original statement

    Let \(K\) be an arbitrary field of characteristic zero and \(\mathfrak g\) a finite-dimensional Lie algebra over \(K\) with \(Z(\mathfrak g)=\{0\}\). Fix a basis \(x_1,\ldots,x_n\) satisfying Eq. (7) and let \(G=(V,E)\) be its associated minimal graph. Whenever \([x_j,x_k]=\kappa x_\ell\) for some \(\kappa\in K^\times\), the graph has the directed edge from \(v_j\) to \(v_\ell\) labeled \(v_k\). A subset \(W\subseteq V\) has the ideal-graph-property when every edge starting in \(W\) ends in \(W\).
    
    Does at least one of the following conclusions always hold?
    
    1. The chosen graph \(G\) has no proper nonempty vertex subset with the ideal-graph-property.
    2. The Lie algebra has an internal direct-sum decomposition \(\mathfrak g=\bigoplus_{j\in J}\mathfrak g_j\) into Lie ideals such that \(Z(\mathfrak g_j)=\{0\}\) for each \(j\), and every minimal graph associated with each \(\mathfrak g_j\) has no proper nonempty vertex subset with the ideal-graph-property.

## Source or original work

    Tim Heib and David Edward Bruschi, On the structural properties of Lie algebras via associated labeled directed graphs, arXiv:2601.16161v1 (2026). §IV.D, Conjecture 83, p. 48. Characteristic-zero hypothesis in §IV, p. 26. Field notation in §I, p. 2. Definition 16 and Eq. (7), p. 7. Algorithm 1 and Definition 28, p. 14. Definition 75, p. 43.

## Definitions and assumptions

    The basis in Eq. (7) satisfies \([x_j,x_k]=\alpha_{jk}x_{\delta(j,k)}\), where \(\alpha_{jk}=-\alpha_{kj}\), \(\delta\) is symmetric and \(x_0=0\), with \(\delta(j,k)=0\) exactly when \(\alpha_{jk}=0\). Such a basis witnesses minimal-graph-admissibility. The conjecture ranges over every choice of such a basis. The summands in (2) are Lie ideals over \(K\) indexed by an arbitrary set \(J\). The condition on each summand ranges over every basis of that summand satisfying Eq. (7).
