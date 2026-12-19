# 在实际复合模数上分离两行的相位

**第 678 轮，2026-12-19。** 保留[第 640 轮](640-row-lift.md)的有限列权。两行共用同一小分母，因此在模大素数上知道相位的位置，还不足以按正确的尺度数行。下面在复合模数上先移出行数过多的小段，再展开行平均的平方。

## 结论与归一化

沿用[第 677 轮](677-residue-strips.md)的同余、单位、实际列盒与高度条件，仅考虑 $`c_0>2\gamma`$。记

```math
 m=qu,\quad X=\alpha(1/r-1/r')\bmod m,\quad
 s_h=\text{模 }m\text{ 下 } X/h\text{ 的中心代表}.
```

先移出同频率及 $`h\mid A(r'-r)`$ 的异频率行。仍有 $`(h,m)=1`$，不要求 $`X`$ 为单位。写 $`Z_h=P(s_h)T_h(r,r')`$，在未启用或已移出的位置取零。这里 $`P`$ 是第 640 轮中有正有负的分段线性权，支撑在 $`|s_h| < q/2`$ 内，$`T_h`$ 是上轮的归一两核相关。此时 $`s_h`$ 也恰为模 $`q`$ 的中心代表。

令 $`\mathcal E`$ 表示合计 $`q,u,r,r'`$ 再除以 $`QLK^2`$，限于允许的同余异对。原频率权与 $`m/(RL)`$ 留在行和外面，$`R`$ 为第 640 轮的整数段长。这些系数至多任意小幂，且 $`\mathcal E 1\ll_\circ1/g`$。按[第 639 轮](639-row-degree.md)作柯西，余下单侧平方的贡献至多任意小幂乘

```math
 \left(\frac1g\mathcal E\left|H^{-1}\sum_h Z_h\right|^2\right)^{1/2}.
```

在下文规定的两项预处理后，可再逐组 $`q,u,r,r'`$ 指定有向行对关系 $`\mathcal D`$。固定第一行，要求第二行的相位落在至多 $`O_\circ(g^3B^{5.5})`$ 段、总长至多 $`O_\circ(qg^2\rho)`$ 的区间内。固定第二行，第一行也满足相同要求。区间可逐行变化。则

```math
 \boxed{\frac1g\mathcal E H^{-2}
 \sum_{(h,l)\notin\mathcal D} Z_h Z_l
 \ll_\circ B^{-2p-0.20}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

例如可移出 $`s_l-s_h`$ 在模 $`q`$ 上接近任意一批指定值的行对，特别是循环距离至多 $`qg^2\rho`$ 的近对。中心距离指数为 $`75.8`$。余下的带符号上界尚未证明。

## 平方前的两项预处理

对给定的 $`q,u,r,r'`$，有贡献的行至多 $`O_\circ(H/L)`$ 个。事实上 $`h s_h=X\bmod m`$，左侧为绝对值至多 $`O_\circ(Hq)`$ 的非零整数，故只有 $`O_\circ(H/L)`$ 个可能值，每值用有符号约数计行。

把预处理移出的位置数除以 $`QHK^2`$ 记作 $`\delta`$，这里位置含 $`u`$，分母没有 $`L`$。给定 $`q,h,r,r'`$，由第 640 轮的非零整除式，允许的小分母只有约数级个。所以上轮式 (3) 给出

```math
 \mathcal E H^{-1}\sum_h |Z_h|^2
 \ll_\circ (Q/K^3+\theta/g)/L\ll_\circ \theta/(gL).
```

由柯西，移出部分在平方前的代价为 $`O_\circ(\sqrt{\delta\theta/g}/L)`$，只须 $`\delta\ll_\circ g\rho`$。

第一项预处理移出所有模 $`m`$ 给出同一 $`X`$ 而有理倒数差不同的频率对。去掉公共单位后，清分母的非零整数差必须被 $`qu`$ 整除。放宽到统一的四个频率盒，每组至多有约数级个 $`q,u`$，故被移出的外层组至多 $`O_\circ(K^4)`$。用每组的行数界，

```math
 \delta_1\ll_\circ K^2/(QL).
```

其余位置给定 $`q,u,X`$ 至多有约数级个频率对，因为有理倒数差相等且非零，用[第 636 轮](636-numerator-pairs.md)的因式分解即可。

## 先对全部剩余类求和

置 $`\sigma=\rho B^{-5.5}/g`$。将 $`|s| < q/2`$ 分为 $`O(1/\sigma)`$ 段，每段至多 $`\lceil q\sigma\rceil`$ 个点，只有末段可短。固定一段，取其中一个点 $`a`$。对所有 $`X\bmod m`$，令 $`N(X)`$ 数落在此段的行，放宽到统一行盒中与 $`m`$ 互素的行。取 $`T=\lfloor m/(10q\sigma)\rfloor\asymp L/\sigma`$。用

```math
 f(y)=T^{-2}\left|\sum_{j=1}^T e_m(j(y-a))\right|^2
```

支配这段的指示乘一个正常数，因为段内各项实部均有正常数下界。设行盒有 $`H_0`$ 个合格行。写

```math
 \sum_h f(X/h)=H_0/T+G(X),\qquad
 G(X)=\sum_h\sum_{0 < |j| < T}\frac{T-|j|}{T^2}e_m(-ja)e_m(jX/h).
```

完整正交要求 $`jl=j'h\bmod m`$。因 $`HT=o(Q)`$，此为整数等式。按非零乘积的分解数，碰撞至多 $`O_\circ(HT)`$。因此

```math
 \sum_{X\bmod m}|G(X)|^2\ll_\circ mH/T .
```

第二项预处理在每段移出 $`N(X)>C(H+H_0)/T`$ 时落入该段的所有行，$`C`$ 为足够大的固定常数。此时 $`N(X)\ll |G(X)|`$，所以该段移出行数按全部 $`X`$ 合计至多 $`O_\circ(m)`$。先前已控制每个 $`X`$ 的频率对重数。合计所有段与两种模数，得

```math
 \delta_2\ll_\circ QL^2/(HK^2\sigma).
```

全窗写 $`w=\log_B\sigma=-c_0-5.5-\gamma`$，有

```math
 \max(2\kappa-x-\ell,\ x+2\ell-d-2\kappa-w)<\gamma-c_0,\qquad
 d+\ell-w < x,\quad x+w>0,\quad d+w-\ell>0 .
```

故两项预处理都在预算内。中心两项指数分别为 $`-16,-9.3`$，要求至多 $`-9.2`$。

## 在保留集上展开

每段余下的行数至多 $`O_\circ(H\sigma/L)`$。把指定区间向外补到完整段，最多命中 $`O_\circ(g^2\rho/\sigma+g^3B^{5.5})`$ 段。故入度、出度至多 $`O_\circ(Hg^2\rho/L)`$。用端点平方的均值支配乘积，(1) 左侧归一化下，关系内的绝对代价至多

```math
 O_\circ\left(\frac1g\frac{g^2\rho}L\frac{\theta}{gL}\right)
 =O_\circ(\theta\rho/L^2)=O_\circ(B^{-2p-0.20}).
```

这证明了充分性。先移出重段再展开，避免了逐行直接对最坏频率对作假设。

有限核对取 $`(q,u,H,T)=(113,6,8,6),(193,10,9,10),(257,15,7,16)`$，中心分别取 $`0,\lfloor q/7\rfloor,-\lfloor q/6\rfloor`$，行取绝对值至多 $`H`$ 的单位。对全部 19,389 个位置比较几何和与频率合并式，含 10,269 个非单位位置，最大偏差小于 $`6\cdot10^{-15}`$。九次完整二矩与正交式的偏差均小于 $`10^{-8}`$。只核有限等式。

下一步回到两项预处理之前，利用 $`P`$ 的总和为零，检验能否在真实两核相关中整批移出预先给定的行方向。

[RowCellsB.lean](../lean/RowCellsB.lean) 的 `B33.browcells_heavy`、`B33.browcells_count`、`B33.browcells_lift`、`B33.browcells_degree`、`B33.browcells_window` 核验重段的逐项与合计界、短乘积同余提升、行对度数代价及全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowCellsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
