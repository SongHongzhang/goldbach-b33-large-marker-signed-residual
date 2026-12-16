# 正负移位的公因子和唯一比值

**第 240 轮，2026-12-16。** [上一轮](239-prefix-collisions.md)把临界大值问题换成三个正整数的乘积计数。这里证明，固定四个因子后，即使先剔除几类特殊解，再对内层的计数差取绝对值，仍会超过允许的误差。

## 两种移位

令 $f\to\infty$， $H=f^{7/18+o(1)}$， $X=H^3$， $Q=X/f=f^{1/6+o(1)}$。六个因子 $a,b,c,d,e,z$ 各自是 $[1,H]$ 中与 $f$ 互素的整数，记 $m=abc,\ m'=dez$。正号计数 $C_+$ 对应 $m-m'=hf$，负号计数 $C_-$ 对应 $m+m'=hf$。上轮反射差平方和是 $2(C_+-C_-)$。前者的移位 $h$ 有正有负，若只取正移位，非对角部分须乘二。后者计全部有序对且 $h>0$。

固定 $0 < \kappa < 1/6$，令 $Y=f^\kappa$。在两侧删去下列任一情形，合计损失至多 $XQ f^{-\kappa+o(1)}$。

- $|h| < Q/Y$，包括零移位。
- $(m,m')\ge Y$。
- 有整数 $t\ge Y$ 满足 $t^2\mid h$。
- 至少一个因子不超过 $H/Y$。

确实，每个移位有至多 $X f^{o(1)}$ 个解，先取 $m$ 再用三重约数界即可。最后一类用较小那一侧的 $X/Y$ 替代 $X$，移位总数是 $O(Q)$。其余只计 $0 < |h|\le 2Q$。因 $(m,f)=1$，两种符号都有 $(m,m')=(m,h)$。对每个 $h$ 枚举 $g\mid h,\ g\ge Y$，要求 $g\mid m$ 至多余 $X/g$ 个 $m$。平方因子一类的非零移位总数至多 $4Q\sum_{t\ge Y}t^{-2}\ll Q/Y$。

## 同一组四因子不能同时出现两种符号

固定 $A=ab,\ B=de$。设 $Ac\equiv Bz\bmod f$。若还有 $Au\equiv Bv\bmod f$，交叉相乘并消去单位 $A$ 得 $f\mid cv-uz$，而 $cv+uz\le 2H^2 < f$，故 $cv=uz$。两个负号解用 $-B$ 代替 $B$。若第二个解满足 $Au\equiv-Bv\bmod f$，就要求 $f\mid cv+uz$，与严格正性矛盾。

所以有解时只有一个符号和一条射线。约分为 $c/z=r/s$ 后，所有未作额外删减的解是

```math
 (c,z)=(jr,js),\qquad 1\le j\le H/\max(r,s),\quad (j,f)=1.
```

这里 $r,s$ 与 $f$ 都互素，原解的公因子也是单位，故可逆向约去。上节删减后还要对 $j$ 施加相应限制，特别是 $j < Y$。

## 外层绝对值的下界

记删减后的内层解数为 $c_\pm(a,b,d,e)$。两者的乘积恒为零，故

```math
 \sum_{a,b,d,e}|c_+-c_-|
 =\sum_{a,b,d,e}(c_++c_-)
 \ge XQ f^{-o(1)}.
```

最后一步只用正号侧。设 $U=\sum_{j\le H, (j,f)=1}1=H\varphi(f)/f+O(\tau(f))=H f^{-o(1)}$。删减前按乘积的单位类用柯西，有 $C_+\ge U^6/\varphi(f)=XQ f^{-o(1)}$。所删项的上界小一个固定幂次，故下界仍成立。特别地，删去特殊解后仍至少有 $XQ f^{-\kappa-o(1)}$ 组四因子贡献正号。

所求是**合并四因子以后**的差有幂次节省。下一步改看同一组特征上短和平方的多组倍数，检验它们是否能共同给出超过允许规模的三次迹。

## 核验范围

[SignedRays.lean](../lean/SignedRays.lean) 核验整数交叉消元、同号唯一性、异号排斥、公因子整除等价与内层绝对值恒等式。计数估计和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignedRays.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
