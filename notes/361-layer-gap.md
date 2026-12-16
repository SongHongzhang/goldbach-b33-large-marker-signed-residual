# 分母间隔与小整数比值的贡献

**第 361 轮，2026-12-16。** [上轮](360-character-window.md)的全空间反例集中在坐标零点。对实际向量，两个坐标的既约分母之间有一个很大的空档。在大分母一支，两分母相等或比值的高度很小时，可以从两个不同的变量取得所需正交。以下为纸面估计。

## 两个分支

考察上轮 (1)，保留同类、不交的两组素数。将有限平移还原成两个圆周窗，误差小于任意固定负幂。设层为 $f=Mt$，写

```math
V=tv,\qquad W'=tv',\qquad R=QY/t,\qquad v,v'\asymp R .
```

命中第一端的窗意味着对某个允许分子 $y$ 和既约分数 $c/v$ 有 $|c/v-y/u|\le 1/X$，代表元按此选取。若不相等，则 $v\ge X/(2Q)$。若相等，则 $v=u$，另一分母也只有 $O(Q)$，故必为目标素数 $p$。反向同理。因此只有两种可能。

- 两端完全相等， $v=u,v'=p$， $t\asymp Y$。
- 两端都不相等， $v,v'\ge X/(2Q)$， $t\ll Q^2Y/X$。

现在估计第二支。令 $v=rs,v'=rs'$， $(s,s')=1$。限制 $\max(s,s')\le B^{0.6}$，则**这一部分**对上轮双线性和的贡献为

```math
\boxed{O\left(B^{0.06}QH/X\right).} \qquad (1)
```

这包括 $v=v'$ 的整个部分。第一支的两个素数互异，故不在这里。估计对上轮的特征和实频率一致。

## 提出公因子

固定 $t,s,s'$，写 $d=(r,f)$。由 [Kıral 与 Nakasuji 定理 5.10](https://arxiv.org/pdf/2001.01936#page=21)，辅助单位 $\eta$ 及其逆满足

```math
s'+s\eta\equiv0\pmod{f/d},\qquad
s+s'\eta^{-1}\equiv0\pmod{f/d}.
```

有解就有 $(ss',f/d)=1$。故 $\eta$ 限于模 $f/d$ 的一个类，提升至模 $f$ 时至多有 $d$ 个单位。这些条件在固定 $d$ 后与 $r$ 无关。

令 $E=C QR/X$，取固定的 $C$ 足够大。只需 $E\ge1$，且 $E\ll B^{10.39}$。第一端误差为

```math
e=uc-yv,\qquad 0 < |e|\le E .
```

因 $|e| < u$，必有 $u\nmid v$，且 $(e,v)=1$。反过来，给定这样的 $e$ 及 $u\nmid v$，模 $u$ 的 $y=-e/v$ 唯一非零，继而 $c$ 唯一，窗函数决定是否计入。写 $b_\eta=(s'+s\eta)/(f/d)$。该端在求和中的相位为

```math
e_v(-ac)\,e_v\left(\frac{v'+v\eta}{fc}\right)
=e_u(ae/v)\,e\left(\frac{-ae}{uv}\right)
 e_{ds}(b_\eta u/e).
```

第二因子的分子先整除 $f$ 再乘 $c$ 的模逆。等式由 $c/v=y/u+e/(uv)$、 $(v'+v\eta)/f=(r/d)b_\eta$ 和 $uc\equiv e\bmod v$ 得到。最后一项不再含 $r$。另一端交换 $s,s'$ 和素数，换用 $\eta^{-1}$ 并反转大指标符号。

## 一端的平方和

记 $A_u(r,\eta)$ 为上式乘 $\psi(Xe/(uv))$ 后对允许 $e$ 的和， $u\mid v$ 时置零。所需的关键界为

```math
\sum_{\substack{r\asymp R/s\\(r,f)=d}}
\sum_{\eta}|A_u(r,\eta)|^2
\ll B^{0.14+o(1)}(R/s)E . \qquad (2)
```

**当 $d\ge E$**，固定 $r$，写 $\eta=\eta_0+kf/d$，最后一项多出 $e_d(ku/e)$。在平方和中补齐 $k\bmod d$ 的全部值，允许非单位提升，因为第一端的表达式不使用 $\eta^{-1}$。正交只留下模 $d$ 相同的 $e$，每类至多三个。所得为 $O(dE)$。 $r$ 是 $d$ 的倍数，至多 $O(R/(sd))$ 个，得到 (2)。

**当 $d < E$**，固定一个提升，改写 $r=dm$， $m\asymp L=R/(sd)$。此时

```math
L\gg X/(sQ)\gg Q .
```

保留 $(e,ds)=1$，将 $(e,m)=1$ 用莫比乌斯反演展开。对整除 $m$ 的指标 $\ell\le E$ 用柯西，代价 $B^{o(1)}$。于是只需对每个 $\ell$ 在 $\ell\mid m$ 上估计限制 $\ell\mid e$ 的平方和。平方非负，去掉 $(r,f)=d$ 的剩余限制，仍用原来固定的相位公式，保留 $u\nmid m$。

先去掉随 $m$ 缓变的两个因子

```math
e(-ae/(udms))\psi(Xe/(udms)).
```

在尺度 $m/L$ 上，它们的乘积及一阶导数为 $O(1+|a|/X)=O(B^{0.07})$。对每个 $e$ 将乘积写成区间左端值加导数积分，积分内限制 $m/L$ 大于积分变量。用二范数三角不等式，复原这些因子至多在平方和上损失 $O(B^{0.14})$。此步允许每个 $e$ 的导数不同。

对任意这样的子区间，令 $m=\ell n$。剩下的变相位为 $e_u(ae/(ds\ell n))$。因 $u$ 为允许素数， $a,ds\ell$ 都是模 $u$ 单位，且各 $e$ 模 $u$ 互异。按长度 $u$ 分段，补齐 $n$ 的非零类，取逆后再补上零类做正交。故对任意有界固定系数，平方和至多为

```math
O\left((L/\ell+Q)E/\ell\right).
```

对 $\ell$ 合计为 $O(LE\log(2E))$。复原缓变因子、柯西的约数损失以及至多 $d$ 个提升，即得 (2)。第二端完全相同，因为取逆在辅助单位解集之间为双射。

## 合计

每端至多有 $O(H)$ 个素数。对各端使用二范数三角不等式，两端在 $(r,\eta)$ 上用柯西。特征与实频率因子绝对值均为一。分层公式给出因子 $Mt$，除以 $M^2VW'$ 后为 $O(1/(MtR^2))$。对固定 $t,s,s'$，再合计 $d\mid f$，所得至多

```math
B^{0.14+o(1)}
\frac{H^2(R/s)(QR/X)}{MtR^2}
=B^{0.14+o(1)}\frac{QH}{X}\frac{H}{Mst}.
```

用 $s'\asymp s$，求和 $1/s$ 的总代价为 $O(B^{0.6})$，对 $t$ 只多对数。中心 $H/M$ 的指数为 $-0.7$。在整个邻域 $0.14+0.6+\log_B(H/M)<0.05$，故 (1) 成立。

这只估计了大分母支中约分后比值很简单的部分。余下的高比值部分和精确命中的素数支还要合计。下一步可检查小 $d$ 时能否在多个 $s$ 上保留同一个 $r$ 的正交，或回到特征和实频率的平均。

[LayerGap.lean](../lean/LayerGap.lean) 的 `B33.lg_fraction`、`B33.lg_small`、`B33.lg_shift`、`B33.lg_unit`、`B33.lg_lift`、`B33.lg_phase`、`B33.lg_orth`、`B33.lg_total`、`B33.lg_budget` 核验分数差、整数间隔、单位换元、提升相位、平方和中的标量界、归一化及指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LayerGap.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。两种正交与解析估计未形式化，完整命题未证。
