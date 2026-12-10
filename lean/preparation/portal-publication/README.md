# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fan–Wu–Fei conjecture on channel coherence domination

## Original statement

    For every completely positive trace-preserving linear map $\phi$ between finite-dimensional quantum systems with fixed reference bases, and every real $\alpha\in(0,1)\cup(1,2]$, does the Choi-state coherence dominate the dephasing-based coherence?
    $$
    C_{\alpha,1}(\phi)\ \ge\ \widetilde C_{\alpha,1}(\phi).
    $$

## Source or original work

    Jiaorui Fan, Zhaoqi Wu and Shao-Ming Fei, Quantifying coherence of quantum channels based on the generalized α-z-relative Rényi entropy, Quantum Information Processing 23, article 100 (2024), DOI 10.1007/s11128-024-04309-w. Source text from arXiv:2506.10796v1 (12 June 2025).

## Definitions and assumptions

    Let $A$ and $B$ index the input and output bases, and let $\mathcal D(A)$ and $\mathcal D(B)$ denote their positive semidefinite trace-one matrices. Let $\mathcal I(A\times B)$ be the density matrices diagonal in the product basis. The channel acts linearly on all input matrices. Complete positivity requires $\phi\otimes\mathrm{id}_n$ to preserve positive semidefiniteness for each ancillary dimension $n$, and trace preservation requires $\operatorname{Tr}\phi(X)=\operatorname{Tr}X$ for every input matrix $X$.
    
    Write $E_{ij}$ for the input matrix unit and set
    $$
    M_\phi=\frac{1}{|A|}\sum_{i,j\in A} E_{ij}\otimes\phi(E_{ij}).
    $$
    The map $\Delta_A$ keeps the diagonal entries in the input basis and sets the other entries to zero. Define $\Delta_B$ in the output basis in the same way.
    
    At $z=1$, the generalized Rényi divergence in Eqs. (1) and (2) is
    $$
    D_{\alpha,1}(\rho,\sigma)=
    \frac{\bigl(\operatorname{Re}\operatorname{Tr}[
    \sigma^{(1-\alpha)/2}\rho^\alpha\sigma^{(1-\alpha)/2}]\bigr)^{1/\alpha}-1}{\alpha-1}.
    $$
    Matrix powers in the Lean target use the real continuous functional calculus. The Choi-state form of Eq. (7) and the all-input-state supremum of Eq. (10) give
    $$
    C_{\alpha,1}(\phi)=
    \inf_{\sigma\in\mathcal I(A\times B)}D_{\alpha,1}(M_\phi,\sigma),
    $$
    $$
    \widetilde C_{\alpha,1}(\phi)=
    \sup_{\rho\in\mathcal D(A)}
    D_{\alpha,1}\bigl(\phi(\Delta_A(\rho)),\Delta_B(\phi(\rho))\bigr).
    $$
