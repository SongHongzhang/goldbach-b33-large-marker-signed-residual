# 全部素数共用一次随机平移

**第 547 轮，2026-12-17。** [第 545 轮](545-affine-sample.md)的中位数充分条件可把取样改成如下方式。令 $`D=B^{29.9}`$，对同一盒内全部素数共用一个奇素数 $`P\asymp Q/D`$，令 $`M=P^2`$。只随机选一次均匀的 $`b\bmod M`$。每个行对都可事先单独指定一个模 $`q`$ 非零斜率 $`c`$。

## 两个集合

记 $`T_q=\lfloor M/q\rfloor`$，$`T=\max_q T_q`$，空盒忽略。由 $`\log_B Q=x`$，有 $`T\asymp B^{x-59.8}\ll\sqrt P`$。按[第 546 轮](546-quadratic-digits.md)删除短差端点，余集 $`G_0`$ 满足 $`g=|G_0|\sim P`$，不同点圆周距离至少 $`2T`$。记

```math
 S_j=G_0+jT+[0,T_q),\quad j=0,1,\qquad
 u(t)=\left\lfloor M[ct]_q/q\right\rfloor.
```

这里和式中的区间取整数点。给相位 $`t`$ 的两侧权为

```math
 H_j(t)=\frac M{gT_q}{\bf1}_{u(t)+b\in S_j}.
```

两个集合不交，各含 $`gT_q`$ 点。按 $`[ct]_q`$ 排列，$`u(t)`$ 包括回绕在内的相邻间距至少为 $`T_q`$。故对每个平移，每侧至多 $`g`$ 个不同相位入选，位置仍可能重复。补权约为 $`D`$，单点均值一。

## 方差没有取整损失

对一行上任意相位系数 $`z(t)`$ 以及任一侧，令 $`I=jT+[0,T_q)`$。采用模 $`M`$ 的未归一傅里叶和。则

```math
 {\bf E}_b\left|\sum_t z(t)(H_j(t)-1)\right|^2
 =\frac1{(gT_q)^2}\sum_{h\ne0}
 |\widehat{{\bf1}_{G_0}}(h)|^2
 |\widehat{{\bf1}_I}(h)|^2
 \left|\sum_t z(t)e_M(hu(t))\right|^2 .
```

第一个平方至多 $`O(P\log^2 P)`$。其余两项合计放宽到所有频率，正交给出 $`MT_q\sum_t|z(t)|^2`$，因为各段 $`u(t)+I`$ 不交。因此方差至多

```math
 O\left(\frac{MP\log^2P}{g^2T_q}\sum_t |z(t)|^2\right)
 \ll_\circ D\sum_t|z(t)|^2 .
```

对总和及各频率应用此式，再对行求和，不要求不同行的误差独立。第 545 轮的中位数结论原样成立，两组用 $`H_0,H_1`$。如果斜率随原权变化，须在取样以前对每份原权规定好斜率，随后把同一规则放进该轮的上确界。

用 $`(P,q)=(17,89),(23,157),(31,239),(41,431),(47,449)`$，每次只用一个素数，取 $`c=1`$，$`z(t)=[t^2+3t+1]_{17}-8`$，遍历所有平移。两组不交、均值无偏、两侧方差相等均作精确核对。实测方差除以 $`\sum_t |z(t)|^2`$ 介于 6.37 与 14.15 之间。

剩余问题是两组间的带符号相关。下一步让斜率吸收相位中的公共单位，检查两个显式指数能否同时换成高位数字上的字符。

[BinRotateB.lean](../lean/BinRotateB.lean) 的 `B33.bbinrot_step`、`B33.bbinrot_card`、`B33.bbinrot_second`、`B33.bbinrot_size` 核验相邻格点间距、补权与方差尺度、网格参数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BinRotateB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
