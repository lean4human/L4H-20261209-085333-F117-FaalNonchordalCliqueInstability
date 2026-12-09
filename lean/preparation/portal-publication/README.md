# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nonchordal graphs with unstable restricted clique polynomials (Teimoori Faal, Open Problem 1, second sentence)

## Original statement

    For every integer $r\ge 1$, do there exist a finite simple undirected graph $G$ and a subset $B\subseteq V(G)$ such that $G$ is $r$-connected, $K_{r+3}$-free and nonchordal, and the bivariate $B$-restricted clique polynomial $C_B(G;x,y)$ fails to be real stable?

## Source or original work

    Hossein Teimoori Faal, A Bivariate B-Restricted Clique Polynomial: From Local Neighborhoods to Global Expansion, arXiv:2602.24151v1 (27 February 2026), DOI 10.48550/arXiv.2602.24151. Section 7, Open Problem 1, second sentence, p. 18. See Definitions 2.1 and 2.4 on p. 4 and Definitions 4.2 and 4.3 on p. 7.

## Definitions and assumptions

    A graph is $r$-connected if deleting any set of fewer than $r$ vertices leaves a connected graph. It is $K_{r+3}$-free if it has no clique of size $r+3$. It is chordal if every cycle of length at least four has a chord.
    
    The polynomial is the sum over all cliques, including the empty clique.
    $$C_B(G;x,y)=\sum_{\substack{K\subseteq V(G)\\ K\text{ a clique}}}x^{|K|}y^{|K\cap B|}.$$
    A real-coefficient polynomial is real stable if it is nonzero and does not vanish for any complex $x,y$ with $\operatorname{Im}(x)>0$ and $\operatorname{Im}(y)>0$.
