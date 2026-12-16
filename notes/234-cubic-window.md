# 在原始系数中截出大素数立方的短商范围

**第 234 轮，2026-12-16。** [上一轮](233-extreme-characters.md)把导子指数低于 $6/7$ 的问题集中到一份本原特征清单。现在对清单内的原始系数直接估计。用两次相同的步长和一次较小的步长，可以在商的长度刚超过大素数一个对数幂时得到所需节省。以下为纸面推导。

## 剩下的精确和

沿用上一轮的 $A>0,\ L=\log(2n),\ T=A+24$ 和 $\mathcal S$。置

```math
 j=4T,\qquad H=\lfloor L^{8j+8}\rfloor,\qquad
 W=L^{16j+16},\qquad E=\exp(4j(\log L)^2).
```

对 $\psi\in\mathcal S$ 写 $f_\psi=p^3 r$， $p>n^{1/4}$， $(p,r)=1$， $f_\psi\le n^c$，固定 $c < 6/7$。所有这些特征涉及的 $p$ 是同一个素数，因为 $f_\psi\mid n$，而两个不同的这类立方之积大于 $n$。

设 $e\mid n$， $Q=n/e$， $f_\psi\mid Q$，令 $\chi=\psi_Q$。保持[第 94 轮](094-odd-projection.md)的 $B,U,J$ 与上一轮的 $\beta_e$。定义

```math
 C_e(\chi)=
 \sum_{\substack{q\in J\ {\rm prime},\ b\le U\\ K=Q/(qb) < pW}}
 (\log q)\beta_e(b)\chi(qb)
 \sum_{\substack{k\ge1\\ ebk>B,\ k < K}}\chi(k).
 \qquad (1)
```

这里 $K$ 是每一对 $q,b$ 的实际商上界。则

```math
 \mathcal E([1,n^c])=
 \sum_{\psi\in\mathcal S}
 \sum_{\substack{e\mid n,\ e\le E\\ f_\psi\mid Q}}
 \frac{2}{\varphi(Q)}|C_e(\psi_Q)|^2+O_A(nL^{-A}).
 \qquad (2)
```

若右侧有非空的内和项，利用 $q\le n^{2/3}$、 $b\le n^{1/16}$ 和 $p\le n^{c/3}$，有

```math
 \begin{aligned}
 p&>n^{13/48}/(EW),& K&\ge n^{13/48}/E,\\[2pt]
 b&>n^{1/3-c/3}/(EW),& q&>n^{15/16-c/3}/(EW).
 \end{aligned}
 \qquad (3)
```

因 $EW=n^{o(1)}$，后两项的指数下限分别达到 $1/21$ 和 $73/112$。特别地，若对所有 $p^3\mid n$ 都有 $p\le n^{13/48}/(EW)$，则 (2) 右侧只有误差。这把第 232 轮在素数大小上的固定幂次余量缩到了随 $n$ 趋零的指数余量。它没有删去导子与 $n$ 同阶的部分。

## 商的上界至少为大素数乘对数幂

对 $pW\le K\le n$ 及任意子区间 $I\subset [1,K]$，证明

```math
 \left|\sum_{k\in I}\chi(k)\right|\ll K L^{-j}.
 \qquad (4)
```

直接使用模 $Q$ 的诱导特征。按[第 231 轮](231-smooth-conductor.md)差分三次，取实际移位 $p h_1,p h_2,r h_3$， $1\le h_i\le H$。允许 $r=1$。由 $r\le n^{6/7}/p^3 < n^{3/28}$，最大的边界误差除以 $K$ 后为 $O(pH/K)$。连同零差项为 $O(L^{-8j-8})$。

在模 $p^3$ 的分量上，前两次差分的分式为

```math
 \frac{x(x+p h_1+p h_2)}{(x+p h_1)(x+p h_2)}
 \equiv 1-p^2 h_1 h_2/x^2\bmod p^3
```

其中 $p\nmid x$。本原性给出最后一层的非零系数。再作第三次差分，模 $p$ 的相位成为

```math
 F(x)=a\big((x+y)^{-2}-x^{-2}\big),
 \qquad a\not\equiv0,\qquad y=r h_3\not\equiv0\bmod p.
```

这里 $p>H$，且 $p\nmid r$。模 $r$ 的分量因第三个移位为 $r$ 的倍数而只剩单位条件。所有额外诱导因子也仅产生单位条件。在 $p$ 以外逐素数排掉至多八个互异剩余类，展开为 $n^{o(1)}$ 条公差与 $p$ 互素的等差数列。极点处取零。

对任意线性扭曲 $F(x)+b_0 x$，两个二阶极点均保留，排除常数加上 Artin–Schreier 型函数。由 [Mérai、Shparlinski 与 Winterhof 引理 3.1](https://www.ricam.oeaw.ac.at/files/reports/22/rep22-33.pdf#page=9)，完全和为 $O(\sqrt p)$。在每条等差数列上，仿射代换保持这个性质。完整周期直接求和，余段用模 $p$ 的有限傅里叶展开，归一化的区间系数绝对值和 $O(\log p)$。故三次差分和的绝对值除以 $K$ 至多

```math
 n^{o(1)}(p^{-1/2}+\sqrt p/K)\ll n^{-1/9}.
```

这一步对余段也作了估计，避免了以整个周期长度乘容斥项数。回代并开八次方即得 (4)。

## 各层与交叉项

只需考虑 $e\le n^\eta$，再大的层由第 94 轮已有幂次节省。在这个范围内，标记大于 $e$，第 94 轮式 (3) 可以直接使用。由 $|\beta_e|\le\tau(e)$、 $\log q\le L$ 和两次调和求和，

```math
 |A_e(\chi)|+|C_e(\chi)|\ll Q\tau(e)L^3,\qquad
 |A_e(\chi)-C_e(\chi)|\ll Q\tau(e)L^{3-j}.
```

第二式把 (4) 用在 $B/(eb) < k < K$ 上。两端相乘控制模平方之差，包括交叉项。用 $1/\varphi(Q)\ll L/Q$， $\sum_{e\le n}\tau(e)^2/e\ll L^4$ 和 $|\mathcal S|\ll L^{2T+1}$，总代价为 $O(nL^{2T+12-j})$，小于目标误差。

对 $e>E$ 还需避免使用 $\tau(n)$ 放大。取 $\theta=1/\log L$。有

```math
 \sum_{\substack{e\mid n\\ e>E}}\frac{\tau(e)^2}{e}
 \le E^{-\theta}\prod_{\ell\mid n,\ \ell\ {\rm prime}}
 (1-\ell^{-1+\theta})^{-4}
 \le L^{-4j+o(1)} .
```

第一步用 $\tau(e)^2\le\tau_4(e)$。当 $\ell\le L^2$，有 $\ell^\theta\le\exp(2)$，这些素数的倒数和为 $O(\log\log L)$。例如取 $s=1+1/\log(L^2)$，用 $\sum_{\ell\le L^2}1/\ell\le\exp(1)\log\zeta(s)$ 即可。较大的素因子至多 $O(L)$ 个，各贡献 $O(L^{-2})$。故乘积为 $L^{o(1)}$。由平方的平凡界，这部分总计至多 $nL^{2T+8-4j+o(1)}$。结合上一轮得 (2)。

## 还差什么

在 (1) 中，标记和短除数都被推至较长的范围。商仍可能比 $p$ 小一个固定幂次，无法直接使用上述两个 $p$ 倍移位。仍须估计这些带莫比乌斯权的短商和的合计，或避开对它单独取上界的做法。

[CubicWindow.lean](../lean/CubicWindow.lean) 核验加线性项后的分式、两个极点处分子非零、尺度不等式、平方范数界与部分对数余量。差分、完全和、原权能量和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/CubicWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
