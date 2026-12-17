# 两个二次系数消去共同图点的高峰

**第 549 轮，2026-12-17。** 用[第 547 轮](547-shared-rotation.md)的细网格 $`M=P^2`$，$`T_q=\lfloor M/q\rfloor`$，$`T=\max_q T_q`$。记平移为 $`\tau`$。原来两侧用同一集合平移 $`T`$，若两个网格位置相差恰为 $`T`$，两侧同时命中的补权乘积平均为 $`M/(gT_q)\asymp B^{29.9}`$。这给出了整张网格上的高峰，并未断言实际位置一定命中。不同图点之间则由非零差重数二得到常数上界。为统一处理，改变第二侧的二次系数。

## 每个差至多四种表示

取两组点

```math
 G_a=\{iP+[ai^2]_P:0\le i < P\},\qquad a=1,2 .
```

[第 546 轮](546-quadratic-digits.md)的傅里叶界和单组非零差界对两组都成立。固定一个跨组差 $`d`$，若 $`jP+[2j^2]_P-(iP+[i^2]_P)=d\bmod M`$，借位情况给出至多两个 $`h=j-i\bmod P`$。每个 $`h`$ 下有

```math
 2(i+h)^2-i^2=d\pmod P.
```

这是首一二次式，至多两根，包括 $`h=0`$。因此连同零差在内，每个差至多有四种表示。

在两组内及跨组删除圆周距离小于 $`T`$ 的不同标记点的所有端点，同一位置不同组也删去。每组至多删 $`O(T)`$ 点。余集 $`G'_a`$ 的大小 $`g_a\sim P`$。令

```math
 S_a=G'_a+[0,T_q),\qquad
 H_a(t)=\frac M{g_a T_q}{\bf1}_{u(t)+\tau\in S_a}.
```

各小段互不交叠，单侧方差和[第 548 轮](548-high-character.md)的字符替换仍适用。固定 $`t,t'`$，每对段内偏移对应至多四对图点，每对至多一个平移。因此

```math
 {\bf E}_\tau H_1(t)H_2(t')
 \le\frac{M^2}{g_1g_2T_q^2}\frac{4T_q^2}M
 =\frac{4M}{g_1g_2}\ll1 .
```

在 $`(P,q)=(17,89),(23,157),(31,239),(41,431),(47,449),(79,1117),(131,2957)`$ 上遍历全部差。未删点的跨组最大重数均为四。删除后两组小段不交，全部跨组差的重数均不超过 $`4T_q^2`$。

## 高位差

仍令 $`D=B^{29.9}`$。每对行可在平移前指定至多 $`B^{0.04}`$ 个 $`j-i\bmod P`$。只要命中其中一个 $`h`$，就有

```math
 \left\|\frac{[ct']_q-[ct]_q}{q}-\frac hP\right\|\ll 1/P ,
```

这里范数为到最近整数的距离，$`c`$ 是两侧共用的非零斜率。因而可能的原相位差只有 $`O(DB^{0.04})`$ 种。对这些位置先逐项取模再平均平移，用上面的常数界和[第 544 轮](544-phase-mass.md)的重数二矩。除以 $`\mathcal B`$ 后指数为

```math
 2p+29.9+0.04-\kappa-4\ell < -0.02 .
```

这里用该轮证明中的未取整余量。特别可移出全部 $`i=j`$。若用于中位数充分条件，则先在交叉和里删掉上述部分，对删后上确界定义事件。误差在固定原权下取全平移平均即可。

剩余异高位之间的带符号相关未解。下一步检查能否把上确界放到平移平均外，保留两组图点的差值计数。

[ColRatioB.lean](../lean/ColRatioB.lean) 的 `B33.bcolrat_roots`、`B33.bcolrat_shared`、`B33.bcolrat_cross`、`B33.bcolrat_width`、`B33.bcolrat_range` 核验二次方程根的限制、同图与异图的补权比较、高位误差及删项预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ColRatioB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
