# 每行可重排频率，再逐点指定许多区间

**第 675 轮，2026-12-19。** 在[第 674 轮](674-gcd-square.md)删去模碰撞后的矩阵上，可任意指定第二频率的次序，每行一套。选中的区间则可以逐个第一频率改变。只需控制总段数和总点数，不需要反方向的切片也有界。

## 按总量控制

仍限 $`c_0>0`$。记 $`J_*=K^4/(QH)`$。逐素数在 $`(h,r,b)`$ 里选择集合 $`S`$。每个 $`h`$ 先任意排列 $`b`$ 盒，每个 $`h,r`$ 选择这个次序中的若干区间，令 $`N`$ 为这些切片的区间总数。定义

```math
 \delta=\frac{|S|}{HK^2},\qquad \lambda=\frac N{HK},\qquad
 \mu_q(S)=\frac1{HK^2}\sum_{(h,r,b)\in S}W_h^*(r,b).
```

对 $`1\le J\le K`$ 有

```math
 \boxed{\mu_q(S)\ll_\circ\theta
 \sqrt{(1+J/J_*)(\delta+\lambda/J)} .} \qquad (1)
```

证明如下。按各行的次序，分为长 $`\lceil K/J\rceil`$ 的块，尾块可短。将每个选中区间补到整块，每段增加至多两个块的长度。令 $`B_h`$ 为扩大后的零一矩阵。则 $`\sum_h\|B_h\|_{\rm HS}^2\ll_\circ HK^2(\delta+\lambda/J)`$。右乘投到各块常数空间的正交投影 $`\Pi_h`$ 后，$`B_h\Pi_h=B_h`$。秩至多 $`O_\circ(J)`$，无需各行共用同一个投影。

由非负性和上轮的任意投影界，

```math
 HK^2\mu_q(S)\le\sum_h\langle B_h,W_h^*\Pi_h\rangle_{\rm HS}
 \ll_\circ \sqrt{HK^2(\delta+\lambda/J)}
 \sqrt{Q+HJQ^2/K^4}.
```

除回即得 (1)。即使投影更细，对角部分多出的代价仍是 $`J/J_*`$。取 $`J=J_*`$，就可允许 $`\delta\ll_\circ\rho^2,\ \lambda\ll_\circ J_*\rho^2`$，给出 $`\mu_q(S)\ll_\circ\tau`$。

中心每个 $`h,r`$ 平均可选总长 $`B^{21.6}`$、段数 $`B^{5.6}`$。在全参数窗，两项的指数分别大于 $`21.53,5.57`$。这里可以按 $`h,r`$ 任意选择集合的起点和长度。若每个点采用不同的排列，则整块投影可能因秩过大而失效。若完全不限制段数，可退回[第 637 轮](637-pair-collision.md)的完整四矩，再用柯西。中心允许的任意集合密度为 $`B^{-23.4}`$，比这里的 $`B^{-18.4}`$ 更小。

## 双迹的条件可以单向选择

取整盒作为 $`W_h`$ 中唯一的一块。写 $`a=(h,r,b)`$，以 $`\mu_q(a)`$ 表示单点质量，$`s_q=\sum_a\mu_q(a)`$。对第一份的每个 $`a`$，在第二份中指定一个集合 $`S_a`$。次序也可依赖 $`a`$。记

```math
 \eta_q=\sup_a\left(\delta(S_a)+\lambda(S_a)/J_*\right),\qquad
 U_q=\sum_a\sum_{a'\notin S_a}\mu_q(a)\mu_q(a').
```

上式对所有 $`a`$ 求和，只要求第二点 $`a'\notin S_a`$。允许先选择 $`a`$ 再决定另一份的两个频率哪个用作 $`b`$。当 $`\mathbb E_q\eta_q\ll_\circ\rho^2`$ 时，有充分条件

```math
 \boxed{\mathbb E_q U_q\ll_\circ\tau^2\quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (2)
```

由 (1)，存在 $`C\ll_\circ1`$ 使 $`s_q^2\le U_q+C\theta\sqrt{\eta_q}\,s_q`$。故 $`s_q^2\le2U_q+C^2\theta^2\eta_q`$。按素数合计再开根，得到 $`\mathbb E_q s_q\ll_\circ\tau`$。此时才在一矩加回标记，代价 $`O_\circ(H/Q)`$，再用[第 668 轮](668-gram-mask.md)回代。也可同时移出反向指定的一族条件，分别估计两项代价即可。不需要对反向切片另作假设。

例如用自然次序，可同时排除第二份中两频率之差靠近第一份指定的多个值。每个值的窗口可随第二行、第二份的首频率和第一份全部三元组变化，只要满足 (1) 的总量限制。也可以改用按模素数倒数排列的次序。这时模区间的长度不能直接当成命中的盒内点数。

(2) 左侧待证。下一步在实际倒数相位上用完整加法四矩和素数平均检查命中数。

[RowStripsB.lean](../lean/RowStripsB.lean) 的 `B33.browstrips_block`、`B33.browstrips_cover`、`B33.browstrips_projection`、`B33.browstrips_absorb`、`B33.browstrips_budget`、`B33.browstrips_window` 核验块平均、覆盖代价、投影估计的乘法、二次项吸收、段数归一化与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/RowStripsB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
