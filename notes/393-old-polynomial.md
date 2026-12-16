# 任意旧向量的局部次数与反序

**第 393 轮，2026-12-17。** [上轮](392-gauss-cube.md)用的是新向量。这里给出一个不依赖旧向量基的局部证明。关键是保留函数方程对偶侧多出来的一个积分。

## 局部次数

固定有限素数 $q$，令 $\mathcal O=\mathbb Z_q$， $m=v_q(M)$， $c$ 为局部导子指数。取平凡中心的不可约泛型表示，在导数零的加性特征下取右 $K_0(q^m)$ 不变的 Whittaker 函数 $W$。这里紧群要求最后一行前两格被 $q^m$ 整除。令 $t(a)=\mathrm{diag}(a,1,1)$， $X=q^{-z}$。则

```math
Z(z,W)=\int W(t(a))|a|^{z-1}d^\times a
=L_q(z,\pi)P_W(X),\qquad
P_W\in\mathbb C[X],\quad [X^d]P_W\ne0\ \Longrightarrow\ c+d\le m.
\qquad (1)
```

乘法单位体积为一。由 [Jacquet–Liu (2.1)、定理 2.3](https://arxiv.org/pdf/1601.03656#page=6) 取维数 $3,1$，小表示平凡，附加行数零，先知商为 Laurent 多项式。右乘 $t(\mathcal O^\times)$ 保持取值，右乘 $n_{12}(\mathcal O)$ 又迫使 $v_q(a)\ge0$ 才能非零。这里 $n_{ij}(b)=I+bE_{ij}$。于是级数系数是 $q^r W(t(q^r))$， $r\ge0$。乘局部逆因子不产生负次幂。

令 $w_r$ 为逆序置换矩阵， $\omega=\mathrm{diag}(1,w_2)$， $W'(g)=W(w_3 {}^t g^{-1}\omega)$，其中 $\omega$ 对称且自逆。右不变群由逆转置再作 $\omega$ 共轭，故只要求整可逆矩阵的第二列第一、三格在 $q^m\mathcal O$。定理中的对偶积分多一行，内层是

```math
\int_{\mathbb Q_q} W'(t(a)n_{21}(b))\,db.
```

置 $g=t(a)n_{21}(b)$。对 $v\in\mathcal O$，有 $g n_{13}(v)=n_{13}(av)n_{23}(bv)g$。右不变性和左侧逆特征迫使 $b\in\mathcal O$。此时 $n_{21}(b)$ 本身属于右不变群，内层恰为 $W'(t(a))$，自对偶测度下 $\mathcal O$ 体积一。右乘 $n_{12}(q^m\mathcal O)$ 又给出 $v_q(a)\ge-m$。

所以对偶积分除以 $L_q(1-z,\pi^\vee)$ 后，以 $Y=q^{-(1-z)}$ 展开，最低次数至少 $-m$。函数方程另一边是非零常数乘 $X^c P_W(X)$，而 $qXY=1$。比较最低次数得到 (1)，零多项式也允许。

## 把实际导子归并到水平

对纯张量在各坏素数相乘，好素数按 [Miyauchi 定理 5.1](https://arxiv.org/pdf/1201.3507#page=5) 取标准向量。设 $D=M/C$，把公共标量包括在 $c_d$ 内。扭曲在坏素数处未分歧，正向附加因子为 $\sum_{d\mid D} c_d\chi(d)d^{-z}$。直接换元 $e=D/d$ 得

```math
\begin{aligned}
&\epsilon_\pi\chi(C) C^{1/2-z}
\sum_{d\mid D}c_d\chi(d)d^{-z}\\[2pt]
&\quad=\chi(M) M^{1/2-z}
\sum_{e\mid D} c'_e\bar\chi(e)e^{-(1-z)},\qquad
 c'_{D/d}=\epsilon_\pi c_d\frac{\sqrt D}{d}.
\end{aligned}
```

因此对偶指标要乘 $e$，模逆改为 $\bar M$。系数 $c_d$ 无须单独估计，尤其不除以 $c_1$。这一步只给固定向量上的反序，并不保证反序矩阵在通常的系数平方和下等距。下一步从对偶积分辨认反序向量所在的尖点并处理连续谱。

[OldPolynomial.lean](../lean/OldPolynomial.lean) 的 `B33.op_support`、`B33.op_degree`、`B33.op_reverse`、`B33.op_log`、`B33.op_ratio` 核验附加行的矩阵恒等式、次数、反序、导子指数与整除。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/OldPolynomial.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
