# 较大内部公因子可以整段估计

**第 514 轮，2026-12-17。** [第 513 轮](513-shift-range.md)保留了内部公因子上的完整和。现在改用[第 449 轮](449-mixed-pairs.md)的第二次平方，同时保留大素数平均。两次缩短也能计入条件。

## 结论

沿用上轮全部范围，但去掉 $`\gamma\le5.3`$ 的限制，仍取 $`\ell=y-a-c-\gamma\ge0`$。记 $`D=B^{s-c}`$ 为外长度，$`D_g`$ 为上轮的局部平均。考虑第一次平方后实际出现的量

```math
 A=\frac1{HK^2L^2}\left|
 \sum_{h,k,w,u,v}
 \mathcal K_q\!\left(\frac{b^2}{g^2h^2kw}\right)
 \gamma_{uvh}\beta_{u,k}\eta_{v,w}D_g
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw))\right|.
```

上轮的分离权逐 $`q`$ 可选，公共单位 $`b`$ 仍须在同一个 $`q`$ 的和内共用。对每个固定 $`g`$，

```math
 \boxed{\frac1Q\sum_{q\asymp Q} A^2
 \ll B^{o(1)}
 \left(\frac1{gL^2}+\frac{\sqrt{Q/H}}K\right).} \qquad (1)
```

大模数只取素数，分母不随子集改变。允许截频损失 $`B^{O(\eta)}`$。若

```math
 6a+4c+\gamma\ge5.1,
```

则 (1) 至多 $`B^{-p-0.07+o(1)}`$，其中 $`p=2s-x-8a-6c-2\gamma`$。这部分不再区分第二次平方里两对小模数是否共用某一项。

## 同对项保留局部平方

对 $`h,k,w`$ 同时用柯西，按第 449 轮的二阶和界移出大素数核。须估计

```math
 \frac1{HK^2L^4}\sum_{h,k,w}
 \left|\sum_{u,v}\gamma_{uvh}\beta_{u,k}\eta_{v,w}D_g
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw))\right|^2 .
```

第二份小模数对记为 $`(i,r)`$。同对时先取 $`|D_g|^2`$，用上轮的完整正交，因 $`H\gg g`$，合计 $`h`$ 至多 $`B^{o(1)}H/g`$。同对数为 $`O(L^2)`$，得到第一项。

## 异对项只需大素数平均

展开两份 $`D_g`$，固定两份局部变量 $`\xi,\xi'`$。关于 $`k`$ 的两份局部权各自只依赖对应的 $`u,i`$ 及公共参数，不含 $`h,v,r`$。关于 $`w`$ 同理。先分开求和，再用两倍乘积至多为平方和。两侧估计相同。写

```math
 t=(u,i),\qquad m=qui/t,\qquad \Delta=(vi-ru)/t .
```

因 $`(v,u)=(r,i)=1`$，异对必有 $`\Delta\ne0`$。要估计的 $`k`$ 侧为

```math
 \frac1{HL^4 K^2}\sum_{u,i,v,r,h}
 \left|\sum_{(k,gui)=1} c_k e_m(-b\Delta/(ghk))\right|^2 ,
```

其中 $`c_k`$ 含两份列权，固定 $`q,g,u,i,\xi,\xi'`$ 后不再改变，模长至多 $`B^{o(1)}`$。可以放宽 $`h`$ 到模 $`m`$ 的单位，无须与 $`g`$ 互素。

固定 $`u,i`$，令 $`R=L^2/t`$。每个 $`0<|\Delta|\ll R`$ 至多有 $`O(t)`$ 个分子对，按模 $`u/t`$ 解 $`v`$ 即可。因 $`HR\ll HL^2=o(Q)`$，两份 $`\Delta/h`$ 的模碰撞给出整数交叉积相等，碰撞数至多 $`B^{o(1)}HR`$。按该频率用柯西，完整四次矩由 $`m E_K(m) B^{o(1)}`$ 控制。仍以 $`E_K`$ 表示无权倒数能量，故在 $`u,i`$ 平均以前、除以 $`HL^2 K^2`$ 后为

```math
 \ll B^{o(1)}
 \frac{t\sqrt{HR}\sqrt{m E_K(m)}}{HL^2 K^2}
 \asymp B^{o(1)}\frac{\sqrt{Q/H}}K
 \left(\frac{E_K(m)}{K^2}\right)^{1/2}.
```

对固定的 $`u,i`$，有

```math
 \frac1Q\sum_{q\asymp Q} E_K(qui/t)
 \ll B^{o(1)}(K^2+K^4/Q)\ll B^{o(1)}K^2 .
```

确实清分母的整数差非零时只须它被 $`q`$ 整除，零差用[第 511 轮式 (3)](511-shared-factor.md)的有理等式计数。这里 $`2\kappa< x-4`$。再用柯西并按 $`L^2`$ 归一合计 $`u,i`$，两份局部变量用原平均，即得 (1)。这一步不需要逐模控制全部倒数能量。

在 $`(q,g)=(43,5),(59,6),(71,7)`$ 上取不超过 13 的合格平方自由小因子，以 $`b=1`$ 核对相位作差和最小公分母，共 34705 组，偏差均小于 $`10^{-12}`$。还核对了 $`k=w=1`$ 时完整 $`h`$ 平方和的正交恒等式。只作有限检验。

## 接回第一次平方

(1) 两项的指数加上 $`p`$ 分别为

```math
 d_0=2s-x-2y-6a-4c-\gamma,\qquad
 d_1=3s/2-2x-2y+t_0-7a-11c/2-3\gamma/2 .
```

当 $`6a+4c+\gamma\ge5.1`$ 时，$`d_0< -0.07`$，$`d_1< -1.9`$。第 449 轮式 (2) 中使用实际局部平均，先按 $`q`$ 用柯西，再用该段 $`\sum g^{-2}\ll B^{-\gamma}`$。与[第 456 轮](456-product-pair.md)相同，公共指数与外因子合计为

```math
 s-(x+y)/2-3(a+c)/2+
 (x/2+y-a-s-\gamma)/2=p/4 .
```

因此 (1) 的指数只需除以四再加 $`p/4`$，有严格余量。原 $`q^{-1/2}`$ 误差也足够，因为 $`p< 28`$。

其余段必有 $`\gamma< 5.1`$ 和 $`\ell>5.8`$。这时改用乘积平方，第 513 轮移出至少一个跨对公因子大于 $`LB^{-0.1}`$ 的配对。两种第二次平方分段使用，不把它们各自的对角删项叠加。余下仍须在乘积平方中估计四个值互异且跨对公因子均小的相关。下一步检验能否只取四个互不相交的小模数集合，同时保持原分离权和指定移位。

[ScaleWindowB.lean](../lean/ScaleWindowB.lean) 的 `B33.bscali_diff`、`B33.bscali_cost`、`B33.bscali_weil`、`B33.bscali_power`、`B33.bscali_window` 核验最小公分母、计数归一化、平方平均、回代等式和参数窗口。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ScaleWindowB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
