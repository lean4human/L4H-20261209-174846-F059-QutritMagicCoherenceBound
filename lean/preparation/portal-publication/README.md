# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Mukhopadhyay–Sazim–Pati’s pure-qutrit magic–coherence conjecture

## Original statement

    Let $x=(x_1,x_2,x_3)\in\mathbb{C}^3$ satisfy $\sum_{i=1}^3 |x_i|^2=1$, and set $\rho=xx^\dagger$. Prove that every such pure qutrit state satisfies
    
    $$
    M_{\mathrm{SN}}(\rho)\ge \frac{C_{\ell_1}(\rho)}{2}
      \sqrt{1-\frac{C_{\ell_1}(\rho)}{2}}.
    $$
    
    Here $C_{\ell_1}(\rho)=\sum_{i\ne j}|\rho_{ij}|$ is the $\ell_1$ coherence and $M_{\mathrm{SN}}(\rho)=\sum_{p,q=1}^3|W_{p,q}(\rho)|-1$ is the sum negativity.

## Source or original work

    Chiranjib Mukhopadhyay, Sk Sazim and Arun Kumar Pati. Coherence makes quantum systems ’magical’. Journal of Physics A: Mathematical and Theoretical 51 (2018), 414006. DOI 10.1088/1751-8121/aac8e8. arXiv:1801.04807v3 (30 May 2018). §4.3, printed and PDF p. 13, Eq. (18) and Fig. 4(a).

## Definitions and assumptions

    Use the fixed computational basis of $\mathbb{C}^3$. Set $d_i=\rho_{ii}$, $\rho_{12}=\lambda_1+\mathrm{i}\mu_1$, $\rho_{13}=\lambda_2+\mathrm{i}\mu_2$ and $\rho_{23}=\lambda_3+\mathrm{i}\mu_3$, with $\lambda_k,\mu_k\in\mathbb{R}$. Use the paper’s discrete Wigner function from Eq. (12).
    
    $$
    \bigl(W_{p,q}(\rho)\bigr)_{p,q=1}^3
    =\frac{1}{3}\begin{pmatrix}
    d_1+2\lambda_3 & d_2+2\lambda_2 & d_3+2\lambda_1\\
    d_1-\lambda_3-\sqrt{3}\mu_3 & d_2-\lambda_2+\sqrt{3}\mu_2 & d_3-\lambda_1-\sqrt{3}\mu_1\\
    d_1-\lambda_3+\sqrt{3}\mu_3 & d_2-\lambda_2-\sqrt{3}\mu_2 & d_3-\lambda_1+\sqrt{3}\mu_1
    \end{pmatrix}.
    $$
