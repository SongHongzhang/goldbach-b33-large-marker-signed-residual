# 全部异频率上的有理相位比值

**第 541 轮，2026-12-17。** [第 540 轮](540-phase-disjoint.md)在形成矩形以前逐频率删项，邻频的数量受短和二矩限制。现在只改[第 534 轮](534-weighted-rectangle.md)式 (1) 已展开的异频率部分。取该轮记号，沿用第 540 轮的删项和 $`M=B^{30}`$，暂不用第 535 轮的补权。

对每个 $`s=(u,v,i,j)`$ 和每对 $`k\ne l`$，预先指定至多 $`J=B^{26.8}`$ 个非零有理数 $`\delta`$，高度至多为 $`B`$ 的固定幂。表须先于 $`q,h,h',w,w'`$。在模 $`q`$ 下，命中任一

```math
 \Phi_s(k)=\delta\Phi_{s'}(l)
```

的项，逐项取模后总贡献为 $`O_\circ(\mathcal B B^{-0.14})`$。若既约分子或分母被 $`q`$ 整除，交叉乘法不会命中，因为两参数都非零。这里和下文 $`\ll_\circ`$ 允许任意小的幂损失。

## 非零差

写 $`x=v/u,y=j/i`$，第二处两分数为 $`z,t`$。置 $`c=\delta k/l,\ d_1=\delta`$，令

```math
 E_x=x-cz+(k/w)(1/x-d_1/z),\qquad
 E_y=y-ct+(k/w')(1/y-d_1/t).
```

由相位等式有 $`h'E_x=h E_y`$，继而 $`wE_x^2=w'E_y^2\bmod q`$。若最后一式的有理差非零，给定两处四元组、频率、表中元素和列对后，清分母确定至多约数级个素数。由[第 539 轮](539-lattice-cut-row.md)的行格界，每个素数至多有两个方向，每方向付 $`O_\circ(H/M)`$。用 $`W\ge1`$，除以 $`\mathcal B=K^4 H^2 L^8 B^{-2p}/Q^2`$ 后至多付

```math
 O_\circ\left(\frac{J L^8 K^4 H}{Q^2M\mathcal B}\right)
 =O_\circ(B^{2p+26.8-d-30}).
```

若有理差为零，因 $`w/w'`$ 不能是有理平方，只可能 $`E_x=E_y=0`$。

## 两个线性式

先取 $`cd_1\ne1`$。写 $`c=A/B_1,\ d_1=C/D_1,\ z=r/s_0`$，分数均既约。置

```math
 N=Aur-B_1vs_0,\qquad N'=D_1ur-Cvs_0 .
```

有 $`wv rD_1N=k B_1u s_0N'`$。两式不能同时为零，故均非零。模 $`r`$ 约去 $`s_0^2`$，再用 $`AN'-D_1N=(B_1D_1-AC)vs_0`$，得到

```math
 r\mid kB_1uCv,\qquad
 N\mid kB_1u(B_1D_1-AC)v(Au)^2 .
```

第二式先以 $`s_0^2`$ 代末因子，再用 $`Au`$ 是 $`N,s_0`$ 的整数线性组合。两个被除数非零，至多约数级种 $`r,N`$，随之确定 $`s_0,w`$。另一侧同理。给定 $`h,h'`$ 后以非零行乘积差确定 $`q`$。归一后至多付

```math
 O_\circ(J K^2 L^4 H^2/(Q^2\mathcal B))
 =O_\circ(B^{2p+26.8-2\kappa-4\ell}).
```

表还可以依赖第二处的一个分数。这样多付 $`O(L^2)`$，该侧列变量仍唯一。

## 平方比值

若 $`cd_1=1`$，则 $`l=\delta^2 k`$。两个频率同号且绝对值的平方自由核相同。核为 $`m`$ 时至多 $`O(K/m)`$ 对，故共 $`O_\circ(K)`$ 对，每对至多两个比值。此时

```math
 w x z E_x=(z-d_1x)(k-cwxz).
```

给定列对后两侧分别至多两个解，连同 $`s`$ 共付 $`O_\circ(K^3L^4)`$。照旧按行乘积差确定素数，归一后为 $`O_\circ(B^{2p-\kappa-4\ell})`$。三支指数依次小于 $`-0.14,-43,-29`$，增加一个分数的第二支仍小于 $`-21`$。

以上只移出异频率矩形的一部分，剩余带符号相关未解。下一步在两侧同时为零时先消去比值，考察允许比值表再依赖哪些变量。

[PhaseRatioB.lean](../lean/PhaseRatioB.lean) 的 `B33.bphrat_cut`、`B33.bphrat_line`、`B33.bphrat_split`、`B33.bphrat_range` 核验两次整除、平方退化的因式分解及全参数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PhaseRatioB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
