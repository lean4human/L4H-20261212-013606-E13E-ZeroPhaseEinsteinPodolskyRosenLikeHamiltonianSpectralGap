# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectral gap of zero-phase EPR-like Hamiltonians (Wong–Bravyi–Gosset–Liu Conjecture Three)

## Original statement

    Prove or disprove that the following bound holds for every such $G$ and $s$.
    $$
    \lambda_2(H_s)-\lambda_1(H_s)\ge 1-s^2.
    $$
    The bound is attained for every star graph on $n\ge 3$ vertices and every $s\in[0,1)$, as shown in the paper's Lemma Thirteen.

## Source or original work

    Benjamin Wong, Sergey Bravyi, David Gosset, and Yinchen Liu, Lee-Yang tensors and Hamiltonian complexity, 2026. Section Five point Five, page twenty-four, Conjecture Three.

## Definitions and assumptions

    Let $G=(V,E)$ be a finite connected simple graph with $n=|V|\ge 2$, and let $s\in[0,1)$. On the $n$-qubit space $(\mathbb C^2)^{\otimes n}$ define
    $$
    \lvert\phi_s\rangle=\lvert 00\rangle+s\lvert 11\rangle,\qquad
    H_s=-\sum_{\{i,j\}\in E}(\lvert\phi_s\rangle\langle\phi_s\rvert)_{i,j}.
    $$
    Each summand acts on the two qubits indexed by its edge and as the identity on all other qubits. The vector $\lvert\phi_s\rangle$ is unnormalized. Write $\lambda_1(H_s)\le\lambda_2(H_s)\le\cdots\le\lambda_{2^n}(H_s)$ for the eigenvalues of the full operator, counted with multiplicity.
