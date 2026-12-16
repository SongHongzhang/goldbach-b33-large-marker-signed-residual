# 先按大素数核的乘积分组

**第 456 轮，2026-12-17。** [第 455 轮](455-equal-moduli.md)留下两个不同小模数之间的相关。这里改变[第 449 轮](449-mixed-pairs.md)的第二次平方。在移去大素数二阶和前，把所有给出相同核参数的频率放在一起。这样能估掉大素数处完全同相的项和一批比值较简单的项，代价是出现其他同余碰撞。

## 平方中的新指标

取上轮整除长度 $U=B^s$， $53.3\le s\le56.01$。照旧以 $x,y,t_0$ 表示大素数、小模数和共同乘积尺度的指数，删点和容斥因子指数为 $a,c$。用 $D,J,K$ 表示两次缩短后的外长度、小模数尺度和未缩短的频率长度。省略可任意小的截频损失及倍比常数，则

```math
 D=B^{s-c},\qquad J=B^{y-a-c},\qquad K=B^{s+x+y-t_0}.
```

不同小模数写为 $gu,gv$， $g$ 为最大公因子， $u,v$ 互素。在 $g\asymp B^\gamma$ 的段上令

```math
 L=J/g,\qquad H=qJ^2/(gD),\qquad N=HK^2L^2 .
```

按第 449 轮式 (2) 后的 $A_g$，用 $\omega=(h,k,w,u,v)$ 表示求和指标。 $u,v\asymp L$， $0<|h|\ll H$， $0<|k|,|w|\ll K$，仍保留全部互素条件。截点可以带任意小幂，下文用 $\ll_\circ$ 吸收。写

```math
 W_\omega=\gamma_{uvh}\beta_{gu,k}\overline{\beta_{gv,w}}\thinspace
 e_{qu}(-bv/(ghk))e_{qv}(-bu/(ghw)).
```

此处 $b$ 已包括两次缩短引起的公共单位缩放。对每组固定权 $|W_\omega|\le1$，令以下变量均取值模 $q$。

```math
 z=h^2kw,\qquad A=\frac v{uhk},\qquad C=\frac u{vhw},\qquad
 AC=1/z,\qquad \lambda=A+C .
```

两个显式相位的大素数部分为 $e_q(-b\lambda/g)$。由二阶和界和柯西，

```math
 \left|\frac1N\sum_\omega W_\omega\mathcal K_q(b^2/(g^2 z))\right|^2
 \ll \frac q{N^2}\sum_{z\bmod q}^*
 \left|\sum_{\omega:\,h^2kw=z} W_\omega\right|^2 .
 \qquad (1)
```

原先固定整个 $(h,k,w)$ 才取平方。现在两份指标只须 $z=z'$。在 $(q,g,b)=(71,1,-2),(79,2,3),(101,3,-1)$， $(u,v)$ 为 $(5,7),(5,11)$ 及其交换， $1\le |h|\le9$ 且 $(h,uv)=1$， $1\le k,w\le4$ 上，核对了 2880 项的相位分解、乘积及分组。取其余权为一，分组前后未归一化和的最大绝对差小于 $3\cdot10^{-13}$。

## 哪些项可以直接去掉

令 $\mathrm{ht}(h'/h)$ 为模 $q$ 的比值表示成非零整数之比时，分子和分母绝对值的最大者的最小可能值。分母须可逆。记

```math
 p=2s-x-8a-6c-2\gamma .
```

在 (1) 右侧展开的平方中，以下任一类的**绝对值合计**乘回 $q/N^2$ 后均为 $\ll B^{-p-0.98}$，取充分小的截频损失。

- $\lambda'-\lambda$ 属于预先选定的不超过 $B^{12}$ 个剩余类，包括可选的零类。
- $\mathrm{ht}(h'/h)\le B^{18}$。
- 若另有 $(u',v')=(u,v)$，上述两项的上限分别可以放宽至 $B^{12}L^2$ 和 $B^{26}L$，允许固定倍数。

在这些陈述中，差集也可在固定第一份指标和第二份小模数对后选定，但必须先于 $h',k',w'$ 的选择。由此在中心 $s=56$ 且 $a=c=\gamma=0$ 时，原来第二次平方中相同的 $(h,k,w)$ 全部落入可估范围。只有这部分的估计，不能推出 (1) 右侧整体变小。

## 乘积和相位共同固定时

固定第一份指标和 $u',v'$。若还固定 $\lambda'$，则 $A',C'$ 为多项式 $X^2-\lambda'X+1/z$ 的两根，至多两个有序对。对每对， $h'k'$ 的非零剩余类已定。长 $O(HK)$ 的范围至多有 $O(1+HK/q)$ 个整数代表。每个代表只有约数级个有符号分解，再由 $z$ 确定 $w'$，因 $K\ll B^{40.1}< q/2$ 至多一个。

所以允许 $P$ 种相位差时，归一化平方中的贡献至多

```math
 \ll_\circ\frac{q}{N^2} N L^2P(1+HK/q)
 = P\left(\frac q{HK^2}+\frac1K\right). \qquad (2)
```

若要求相同小模数对，再除以 $L^2$。这里没有要求两份 $h$ 相同。

## 频率比值的短表示

给定 $1\le R\le H$，满足高度限制 $\mathrm{ht}(h'/h)\le R$ 的整数对至多

```math
 \ll_\circ HR+H^2R^2/q . \qquad (3)
```

确实取既约比 $b_1/b_2$， $\max(|b_1|,|b_2|)\asymp M$。写 $b_2 h'-b_1 h=lq$，则 $l$ 有 $O(1+MH/q)$ 种，每个 $l$ 至多有 $O(1+H/M)$ 个解，因为同一条直线上的解按本原方向排列。乘 $O(M^2)$ 个比值再按 $M\le R$ 合计。这里容许绕模的非零 $l$。

固定 $h,h',k,w$，则 $k'w'$ 的剩余类已定，且 $K^2=o(q)$，故只有约数级个可能的 $k',w'$。把 (3) 乘 $K^2 L^4$ 及 $q/N^2$，得到

```math
 \ll_\circ \frac{qR}{HK^2}+\frac{R^2}{K^2}. \qquad (4)
```

相同小模数对时仍可除以 $L^2$。 $H/L=qJ/D$ 的指数至少 $84.99999-56.01$，故 $R=B^{26}L$ 也可用。

## 需要的量级

第 451 轮的公共指数为 $s-(x+y)/2-3(a+c)/2$。第一次平方后，第 449 轮式 (2) 中 $g$ 段的 $\sum g^{-2}\ll B^{-\gamma}$，另有 $\sqrt q J/D$。开方后与公共指数相加恰为 $p/4$。因此 (1) 右侧须压到 $B^{-p}$ 以下才有余量。

记 $h_0=x+2y-2a-c-\gamma-s$， $k_0=s+x+y-t_0$， $l_0=y-a-c-\gamma$，分别为 $H,K,L$ 的指数。 (2)、(4) 的各项指数加 $p$ 后，上界可取

```math
 \begin{gathered}
 p+12-k_0,\quad p+x+18-h_0-2k_0,\quad p+36-2k_0,
 \\ p+x+26-l_0-h_0-2k_0,\qquad p+52-2k_0 .
 \end{gathered}
```

第二项也控制 (2) 中含 $q$ 的项。代入第 451 轮的邻域界和 $a,c,\gamma\ge0$，均小于 $-0.98$ 且有严格余量。

在中心 $s=56,a=c=\gamma=0$ 时 $H,K,L$ 的指数为 $51,40,11$， $p=27$。余下的平方仍需 $\ll B^{-27-\delta}$ 的估计，其中 $\delta>0$。下一步检验剩下的同余碰撞能否先对两个 $h$ 的比值取平均，同时保留两侧的小模数相位。

[ProductPair.lean](../lean/ProductPair.lean) 的 `B33.bpprz_pair`、`B33.bpprz_phase`、`B33.bpprz_cost`、`B33.bpprz_range`、`B33.bpprz_budget` 核验固定和积时有序对的两种可能、相位乘积、比值计数归一化、尺度和五个指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductPair.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
