# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wang–Qin–Xia Conjecture 1.3 on the stability of loopless graph pairs

## Original statement

    Let $\Gamma$ and $\Sigma$ be finite undirected graphs with no loops or multiple edges. In the direct product $\Gamma\times\Sigma$, vertices $(u,i)$ and $(v,j)$ are adjacent exactly when $u$ is adjacent to $v$ in $\Gamma$ and $i$ is adjacent to $j$ in $\Sigma$. The pair $(\Gamma,\Sigma)$ is stable if every automorphism of the direct product acts componentwise by automorphisms of the two factors. The graph $\Gamma$ is stable if $(\Gamma,K_2)$ is stable, where $K_2$ is the loopless complete graph on two vertices.
    
    For every nontrivial pair $(\Gamma,\Sigma)$ with $\Sigma$ bipartite, is $(\Gamma,\Sigma)$ stable if and only if $\Gamma$ is stable?

## Source or original work

    Xiaomeng Wang, Yan-Li Qin, and Binzhou Xia. “The existence of unexpected automorphisms in direct product graphs.” arXiv:2509.26170v2, 22 May 2026. §1, Conjecture 1.3, printed p. 2 (PDF p. 2). The graph conventions, stability, coprimality, and Definition 1.1 are on p. 1.

## Definitions and assumptions

    A pair is nontrivial when both graphs are connected and twin-free, they are coprime with respect to the direct product, and exactly one is bipartite. A graph is twin-free if distinct vertices have distinct open neighborhoods. Coprimality means that there are no finite undirected graphs $\Delta,\Gamma',\Sigma'$ with $|V(\Delta)|>1$, $\Gamma\cong\Gamma'\times\Delta$, and $\Sigma\cong\Sigma'\times\Delta$. Loops are allowed in all three auxiliary graphs.

## Source attribution

Authors: Xiaomeng Wang, Yan-Li Qin, Binzhou Xia

Location: §1, Conjecture 1.3, printed p. 2 (PDF p. 2). The graph conventions, stability, coprimality, and Definition 1.1 are on p. 1.

Wang, Qin, and Xia posed Conjecture 1.3. Theorem 1.4(a) proves that pair stability implies graph stability, and Theorem 1.4(b)–(c) gives sufficient conditions for the converse. At the cited fixed revision, TrureTuring gives a stable 12-vertex graph whose pair with the four-vertex path is nontrivially unstable.

Previous manuscript commit: `8728d5c2084a714081c294a2606aee68bbf62a4b`

## 中文题面

设 $\Gamma$ 和 $\Sigma$ 为无自环、无重边的有限无向图。在直积 $\Gamma\times\Sigma$ 中，顶点 $(u,i)$ 与 $(v,j)$ 相邻，当且仅当 $u$ 与 $v$ 在 $\Gamma$ 中相邻且 $i$ 与 $j$ 在 $\Sigma$ 中相邻。如果直积的每个自同构都由两因子的自同构逐坐标作用给出，就称图对 $(\Gamma,\Sigma)$ 稳定。若 $(\Gamma,K_2)$ 稳定，则称图 $\Gamma$ 稳定，其中 $K_2$ 是两个顶点的无自环完全图。

对每个非平凡图对 $(\Gamma,\Sigma)$，若 $\Sigma$ 为二分图，$(\Gamma,\Sigma)$ 稳定是否当且仅当 $\Gamma$ 稳定？
