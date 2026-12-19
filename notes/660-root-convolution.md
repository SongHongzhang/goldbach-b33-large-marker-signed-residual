# 偶特征的两条平方根与矩形的内层卷积

**第 660 轮，2026-12-19。** 保留[第 659 轮](659-rectangle-characters.md)式 (1) 的外层集合和权。对每个素数和[第 658 轮](658-rectangle-modulation.md)选中的每个第一频率对 $`k,k'`$，任意指定一批内层特征，在卷积中删掉**任一位置命中**的项。指定集合不随外层特征变化。下表给出可取的个数上界，向下取整。主特征和二次特征可同时包含在内。

| 依据 | 短版 | 长版 |
| --- | --- | --- |
| 逐素数，任意相容关系 | $`B^{10.32}`$ | $`B^{13.15}`$ |
| 素数平均，原分组 | $`B^{20.99}`$ | $`B^{23.42}`$ |

## 保留第二盒的一对频率

令 $`N=q-1`$，在非零元上定义

```math
 f(z)=\mathcal K_q(z/k)\mathcal K_q(z/k'),\qquad
 A_\lambda=\sum_z\bar\lambda(z)f(z),\qquad
 H_{\lambda\mu}=\sum_{w,v\ {\rm compatible}}\bar\lambda(w)\bar\mu(v).
```

两项系数都依赖第一对。按[第 655 轮](655-block-commutator.md)的异列计算，记 $`a=1/k,b=1/k'`$。对非主特征有

```math
 A_\lambda=\frac{\tau(\bar\lambda)^2}{q}
 \sum_u\lambda(a+(b-a)u)\bar\lambda(u(1-u)),\qquad
 |A_\lambda|\le 2\sqrt q.
```

主特征由[完整正交](651-mid-orth.md)给出 $`A_1=-1-1/q`$，因为 $`k\ne k'`$。

特征群循环，偶特征恰有两条平方根 $`\psi,\psi\eta`$，其中 $`\eta`$ 为二次特征。令 $`z=t^{-2}`$，则 $`\chi(t)=\bar\psi(z)`$，原像数为 $`1+\eta(z)`$。于是每个矩形贡献两份 $`\sum_z\bar\psi(z) f(z/w) f(z/v)`$，分别用两根。插入 $`f(z/w)=N^{-1}\sum_\lambda A_\lambda\lambda(z)\bar\lambda(w)`$，对 $`z`$ 正交得到

```math
 T_\chi=\frac1{q N K^3}
 \sum_{k,k'}\ \sum_{(\lambda\mu)^2=\chi}
 A_\lambda A_\mu H_{\lambda\mu}. \qquad (1)
```

每个有序对只计一次。以下把删除部分记为 $`D_\chi`$。中段仍按原 $`T_\chi`$ 选取，待证的单侧上界为

```math
 \mathbb E_q\Re\left(\frac q{QNR}\sum_{\chi\in\mathcal C_q}
 \tau(\bar\chi)\chi(\alpha)S_\chi(T_\chi-D_\chi)\right)
 \ll_\circ B^{-27}.
```

## 每个内层位置的代价

先删第一位置命中的项，再删第二位置命中且第一位置未命中的项。设指定个数至多 $`E`$。固定第一对与 $`\lambda`$，对每个 $`\chi`$ 至多有两个 $`\mu`$。将相容 $`w`$ 上的 $`\bar\lambda(w)`$ 之和写作 $`B_\lambda(v)`$。用柯西，再补全 $`\mu`$，得

```math
 \sum_\chi\left|\sum_{\mu:(\lambda\mu)^2=\chi}
 A_\lambda A_\mu H_{\lambda\mu}\right|^2
 \ll q^2\sum_\mu |H_{\lambda\mu}|^2
 =q^2 N\sum_v |B_\lambda(v)|^2 .
```

交换两位置时，被限的另一特征也能在平方后补全。按 $`\lambda`$ 和第一对用三角不等式，得

```math
 \|D\|_2\ll_\circ\frac1{K\sqrt Q}
 \max_{k,k'}\sum_{\lambda\ {\rm selected}}\|B_\lambda\|_2 ,
```

取两个方向较大者。只用 $`|B_\lambda(v)|\ll_\circ K`$ 即得 $`E\sqrt{K/Q}`$。由于 $`\sum_\chi|S_\chi|^2\ll QR`$，回代所付绝对代价至多常数乘 $`\mathbb E_q\|D\|_2/\sqrt R`$。特别地，两个特殊特征已经足够小。

对各 $`v`$，由 $`K^2=o(q)`$ 和整数乘积约数界，$`\sum_\lambda|B_\lambda(v)|^4\ll_\circ QK^2`$。对 $`v`$ 用柯西，得 $`\sum_\lambda\|B_\lambda\|_2^4\ll_\circ QK^4`$。赫尔德给出回代代价 $`O_\circ(E^{3/4}Q^{-1/4}R^{-1/2})`$，只需 $`3\log_B E\le x+2r-108`$。

## 共用一个区间最大值

原盒是有符号倍比段，固定 $`v`$ 后只删常数个冲突组。故 $`B_\lambda(v)`$ 由常数个区间和组成。取统一盒 $`0 < |w|\le K_0\ll_\circ K`$，令 $`Y_\lambda`$ 为其内单个整数区间的特征和模长的最大值。对任一固定区间 $`I`$，[第 654 轮](654-ratio-sieve.md)的分数采样给出

```math
 \mathbb E_q\sum_{\lambda\ne1}\left|\sum_{w\in I}\lambda(w)\right|^8
 \ll_\circ Q |I|^4 .
```

四个数的乘积频率至多 $`K_0^4=o(Q^2)`$，系数平方和至多 $`O_\circ(|I|^4)`$。正负分开建二分树，每个区间每层至多用两个节点。将八次方放入各节点只损失对数幂，每层长度四次方的和至多 $`O(K_0^4)`$。于是 $`\mathbb E_q\sum_{\lambda\ne1}Y_\lambda^8\ll_\circ QK^4`$，允许逐素数选择倍比段和分组。

主特征单独估计。其余用 $`\|B_\lambda\|_2\ll_\circ\sqrt K Y_\lambda`$ 后对特征和素数用赫尔德。代价为

```math
 O_\circ\left(\sqrt{K/(QR)}+ E^{7/8}Q^{-3/8}R^{-1/2}\right).
```

第二项只需 $`7\log_B E\le3x+4r-216`$，即得表中结果。下一步在选外层中段之前，先对内特征投影，用费耶尔权下的非负平方估计投影损失。

[RootFoldB.lean](../lean/RootFoldB.lean) 的 `B33.brootfold_fibre`、`B33.brootfold_split`、`B33.brootfold_moment`、`B33.brootfold_eight`、`B33.brootfold_window` 核验原像权展开、逆相位相消、四矩与八矩归一化及两版全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RootFoldB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
