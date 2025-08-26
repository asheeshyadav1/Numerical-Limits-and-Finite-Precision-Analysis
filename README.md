# Performance Analysis of Linear System Solvers for Sparse Matrices

This project compares the performance of two methods for solving linear systems

$$
A_n x = b_n
$$

where $A_n$ is a large, sparse, symmetric, positive definite matrix.  
The goal is to **measure, analyze, and compare the computational cost** of each method as the matrix size $n$ increases.

---

## System Generation

We generate a **random tridiagonal symmetric positive definite matrix** $A_n$ because:

- It is **sparse**, allowing efficient storage and computation.  
- It commonly arises in scientific computing (e.g., discretizing 1D differential equations).  
- Its **symmetry and positive definiteness** allow efficient algorithms like Cholesky factorization.  

The right-hand side vector $b_n$ is generated randomly.  
> **Note:** The cost of generating $A_n$ and $b_n$ is **excluded** from timing measurements.

---

## Phase A — Matrix Inversion Method

This phase studies the computationally expensive approach:

$$
x = A_n^{-1} b_n
$$

### Computational Implementation

- For increasing values of $n$:
  - Generate the sparse matrix $A_n$ and vector $b_n$.
  - Measure time **only** for `inv(A_n)` and the subsequent multiplication.
  - Repeat multiple times and take the average to reduce random fluctuations.

### Visualization and Trend Analysis

- Plot **average computing time vs matrix size $n$** on a **log-log scale**.  
- This reveals **power-law relationships**, i.e., $time \propto n^p$.

### Complexity Analysis

- Standard matrix inversion (Gaussian elimination) has **complexity**:

$$
O(n^3)
$$

- The log-log plot should show a slope ≈ 3, confirming the cubic scaling.

---

## Phase B — Cholesky Factorization Method

This phase uses an efficient method for **symmetric positive definite matrices**.

### Method Steps

1. **Factorization:** Decompose

$$
A_n = R^T R
$$

   where $R$ is lower triangular.  

2. **Solve:** Solve the triangular systems sequentially:

$$
R^T y = b_n \quad \text{and} \quad R x = y
$$

using forward/backward substitution.

### Computational Implementation

- For each $n$, measure **only** the time for `chol(A_n, 'lower')` and the two-step solve.  
- Average over multiple runs for stability.

### Visualization and Trend Analysis

- Plot **average computing time vs $n$** on the same log-log scale as Phase A.  
- Directly compare performance of **matrix inversion** vs **Cholesky factorization**.

### Complexity Analysis

- Dense Cholesky factorization: $O(n^3)$  
- Tridiagonal Cholesky factorization: $O(n)$  
- Forward/backward substitution for tridiagonal: $O(n)$  

> Total expected complexity for Phase B: $O(n)$  
> Log-log plot slope ≈ 1, much shallower than Phase A.
