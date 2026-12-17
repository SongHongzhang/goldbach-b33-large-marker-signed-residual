# 指定移位下同一对小模数的原平方

**第 510 轮，2026-12-17。** 回到[第 456 轮式 (1)](456-product-pair.md)。对两份指标取同一对小模数的部分，可以直接得到超过所需的节省。关键是保留列权在平方前的分离形式。此前[按比值取上确界](471-residue-sieve.md)得到的较强目标仍未解决。

## 结论

令 $`q\asymp B^{85}`$ 为素数，$`u,v\asymp L=B^{11}`$ 为互素的平方自由正整数，$`b`$ 是模 $`quv`$ 的任意单位。令

```math
 H=B^{107-s},\quad K=B^{s-16},\qquad 55.99\le s\le56.
```

在 $`0<|h|\le H`$、$`0<|k|,|w|\le K`$ 内取 $`(h,uv)=(k,u)=(w,v)=1`$。可带固定倍数。对模长至多一的任意分离权，令

```math
 F_{uv}(z)=\sum_{h^2kw\equiv z\bmod q}
 \gamma_h\beta_k\eta_w\,
 e_{qu}(-bv/(hk))\,e_{qv}(-bu/(hw)).
```

各权可依赖 $`q,u,v,b`$。对每组参数分别有

```math
 \boxed{\sum_{z\bmod q}|F_{uv}(z)|^2\ll B^{o(1)} H K^3.} \qquad (1)
```

对比自然尺度 $`H^2K^4/q`$，省下 $`HK/q\asymp B^6`$。在第 456 轮未缩短的 $`g=1`$ 情形，第二次平方中同对项的总贡献为

```math
 \frac q{(HK^2 L^2)^2}\sum_{u,v}\sum_z |F_{uv}(z)|^2
 \ll B^{-28+o(1)} .
```

所需指数是严格小于 $`85-2s\ge-27`$。没有对移位或模数取平均。这个结论也允许正负频率。对不同有序对之间的相关尚无这样的估计。

## 让一个列变量只出现一次

固定 $`z`$，对 $`k`$ 用柯西，提出 $`\sum|\beta_k|^2\ll K`$，另一份平方再合计 $`z`$。因两边的 $`k`$ 相同，乘积约束变成 $`h^2w=h'^2w'\bmod q`$，与 $`k`$ 无关。记 $`m=qu`$，

```math
 T(a)=\sum_{0< |k|\le K,\ (k,m)=1}e_m(a/k),
 \qquad C(h,h')=\#\{(w,w'):h^2w=h'^2w'\bmod q\}.
```

可以先合计 $`k`$，再对其余因子取绝对值，得

```math
 \sum_z |F_{uv}(z)|^2
 \ll K\sum_{h,h'} C(h,h')\,|T(-bv(1/h-1/h'))|. \qquad (2)
```

上界中 $`C`$ 可以放宽互素条件。若在比值 $`h'/h`$ 确定后才自由选每个列四元组的权，就不能先提出这个共同的 $`\beta_k`$。

## 短比值用两种高度

写 $`\tau=h'/h\bmod q`$，以 $`d`$ 表示其最短非零整数分数表示的高度，取分子分母绝对值的最大者。令 $`r`$ 为 $`\tau^2=w/w'`$ 的对应高度。因 $`2K^2< q`$，后一比值只有一个既约分数，故 $`C(h,h')\ll K/r`$。

对 $`d\le q/H`$，每个比值至多 $`O(H/d)`$ 个行对。确实固定高度为 $`d`$ 的本原表示 $`a/c`$，则 $`ch'-ah`$ 是 $`q`$ 的倍数，至多 $`O(1+dH/q)`$ 个可能，每个至多 $`O(1+H/d)`$ 组解。取 $`d\asymp D,r\asymp R`$，比值个数至多 $`O(\min(D^2,R^2))`$，因为平方根至多两个。因此各段

```math
 \sum_{h,h'} C(h,h')\ll
 \frac{HK}{DR}\min(D^2,R^2)\ll HK .
```

在 (2) 用 $`|T|\ll K`$，合计足够。这包含 $`h=h'`$。

## 长比值保留倒数差

对 $`d>q/H`$，上述行对计数至多 $`O(H^2/q)`$，因非空时 $`d\ll H`$。按 $`r`$ 分段，每段至多 $`O(R^2)`$ 个比值，每个的 $`C`$ 至多 $`O(K/R)`$。故

```math
 \sum_{\rm long} C(h,h')^2\ll B^{o(1)} H^2K^2/q .
```

记 $`E_X(m)`$ 为四个绝对值不超过 $`X`$ 的非零单位整数满足两对倒数和模 $`m`$ 相等的组数。行倒数差的重数平方和至多 $`E_H(m)`$，乘以单位 $`-bv`$ 不变。完整正交给出 $`\sum_a |T(a)|^4=m E_K(m)`$。对 (2) 先在行对上用柯西，再在频率上用柯西，得长比值贡献至多

```math
 B^{o(1)}K (H^2K^2/q)^{1/2}
 (E_H(m)\,m E_K(m))^{1/4}. \qquad (3)
```

这里需要把[第 440 轮式 (3)](440-double-inverse.md)的范围扩到 $`X\le B^{51.01}`$ 及平方自由的 $`u`$。直接复核如下。对每个非零倒数和 $`a`$ 用抽屉原理取 $`1\le d\le\sqrt{mX}`$，$`r\equiv da\bmod m`$，$`|r|\ll\sqrt{m/X}`$。因 $`d< q`$，若 $`r=0`$，则 $`x+y=0\bmod q`$，只能有 $`x=-y`$，矛盾。于是

```math
 rxy-d(x+y)=zm,\qquad
 (rx-d)(ry-d)=d^2+rzm,\qquad |z|\ll X^{3/2}/\sqrt m .
```

右边非零，否则平方自由性迫使 $`m\mid d`$。约数界给出每个 $`z`$ 的解数至多 $`B^{o(1)}`$。零和至多 $`O(X)`$ 对。以最大非零重数乘总对数，再加零和的平方，得到

```math
 E_X(m)\ll B^{o(1)} X^2(1+X^{3/2}/\sqrt m).
```

(3) 至多 $`B^{168.125+o(1)}`$，而 $`HK^3=B^{59+2s}\ge B^{170.98}`$，证毕。这里只用原平方的权结构，既不需要也没有证明第 509 轮的取样目标。

下一步固定 $`u`$，把 $`v`$ 的和放入平方，检验 $`v/h-v'/h'`$ 的频率重数。在这一步 $`\beta_k`$ 仍可共用。

[ProductSliceB.lean](../lean/ProductSliceB.lean) 的 `B33.bpslic_cancel`、`B33.bpslic_fiber`、`B33.bpslic_height`、`B33.bpslic_lift`、`B33.bpslic_exponents` 核验消去公共因子、倒数纤维分解、两种高度的比较、两次平方界及归一化指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductSliceB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
