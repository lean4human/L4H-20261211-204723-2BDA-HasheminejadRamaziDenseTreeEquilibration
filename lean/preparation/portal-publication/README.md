# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Do coordinating imitation and best response always equilibrate on dense trees?

## Original statement

    For every finite dense tree, every assignment of imitation and best-response rules and of payoff matrices satisfying the coordination inequality below, every initial state, and every persistent activation sequence, do the dynamics reach an equilibrium state at some finite time $t\ge 0$?

## Source or original work

    Nazanin Hasheminejad and Pouria Ramazi. Equilibration of Coordinating Imitation and Best-Response Dynamics. IEEE Control Systems Letters, volume seven, pages 3078–3083, 2023. First paragraph of Section Four on page eight of arXiv version three. The definition of sparse trees precedes Theorem Three dot One in Section Three on page three. The model is in Section Two on pages two and three, including Equations One through Three.

## Definitions and assumptions

    Let $G$ be a finite undirected simple tree with vertex set $V$. A vertex is branching if it has more than two neighbors. The tree is dense if it has two distinct branching vertices whose distance in $G$ is at most two edges.
    
    Each vertex $i\in V$ has strategies $A$ and $B$, uses either imitation or best response, and has a real payoff matrix
    $$
    \pi_i=\begin{pmatrix}R_i&S_i\\T_i&P_i\end{pmatrix},
    \qquad \min\{R_i,P_i\}>\max\{T_i,S_i\}.
    $$
    The rows and columns are ordered $A,B$. The row gives the strategy of $i$ and the column gives the strategy of its neighbor. At a state $x=(x_i)_{i\in V}$, vertex $i$ has utility
    $$
    u_i(x)=\sum_{j\in N_i}(\pi_i)_{x_i,x_j},
    $$
    where $N_i$ is its set of neighbors.
    
    At each time $t\in\mathbb N$, the sequence $a=(a_t)_{t\in\mathbb N}$ activates a single vertex $i=a_t$. An imitator's maximizing strategies are those used by neighbors $j\in N_i$ with maximum current utility $u_j(x)$. A best-responder's maximizing strategies are the $s\in\{A,B\}$ that maximize $u_i(x^{i\leftarrow s})$, where $x^{i\leftarrow s}$ is obtained by setting coordinate $i$ of $x$ to $s$. If exactly one strategy maximizes, vertex $i$ adopts it at time $t+1$. If both maximize, it keeps its current strategy. Every other vertex keeps its current strategy.
    
    The activation sequence is persistent if every vertex appears infinitely often. A state $x^*$ is an equilibrium if, starting at $x^*$, the state remains $x^*$ at every time under every activation sequence.
