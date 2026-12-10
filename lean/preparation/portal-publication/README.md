# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fan’s Conjecture 5.9 on the Riesz capacity of a moving three-point set on the unit circle

## Original statement

    For a nonempty finite set $K\subset\mathbb{C}$ and real $r>0$, let $C_r(K)$ be its Riesz capacity with exponent $-r$. In Fan’s notation,
    $$
    C_r(K)=\left(\sup_{\mu\in\mathcal P(K)}\int_K\int_K |x-y|^r\,d\mu(y)\,d\mu(x)\right)^{1/r},
    $$
    where $\mathcal P(K)$ is the set of all probability measures on $K$ and $|x-y|$ is Euclidean distance.
    
    Fix any real $r\ge 2$ and $\pi/2<\varphi\le 2\pi/3$. On the unit circle, fix $B=e^{i\varphi}$ and $C=e^{-i\varphi}$. For $0\le\psi\le 2\pi-3\varphi$, put $A_\psi=e^{i\psi}$ and $K_\psi=\{A_\psi,B,C\}$. The chord $BC$ is a longest side of the triangle throughout this arc. The conjecture asserts that for every such $\psi$,
    $$
    C_r(K_\psi)\le C_r(K_{2\pi-3\varphi}).
    $$
    At the maximizing endpoint $\psi=2\pi-3\varphi$, the chords $A_\psi C$ and $BC$ have equal length.

## Source or original work

    Qiuling Fan, “Riesz capacity ratios with negative exponents,” arXiv:2609.11186v1 (10 September 2026), §5.4, Conjecture 5.9, p. 19. DOI 10.48550/arXiv.2609.11186.

## Definitions and assumptions

    The parameters $r,\varphi,\psi$ are real and satisfy $r\ge 2$, $\pi/2<\varphi\le 2\pi/3$, and $0\le\psi\le 2\pi-3\varphi$. Probability measures may assign zero mass to a point of $K_\psi$.
