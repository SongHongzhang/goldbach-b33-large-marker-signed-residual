# 把两个固定素数留在谱水平中

**第 158 轮，2026-12-16。** 仍用[第 154 轮式 (1)](154-affine-cross.md)的假设，其范围可取

```math
1\le A\le n^{0.0355}.
```

因此[第 157 轮式 (2)](157-upper-edge.md)可取 $Z=n^{0.0355}$，左商 $t$ 按重数至多有 10 枚素因子。此时 $Z^2>U$，在整体粗数条件下，左除数 $V$ 的素性自动成立。

[同差合计](156-same-difference.md)已覆盖 $A\le n^{0.0263}$。以下只补余下的区间。改回逐对估计，但在平方后仍要求两个外变量是指定的倍数。这样做有两项代价，完成求和时要提出额外的平方根，第二个频率段也增长了。好处是可以在较高水平上用周期权。

## 只计相隔较远的素数

记 $L=\log(2n),\ N=nA$。第 154 轮在 $v$ 上用柯西，保留 $m=n-pv,\ m'=n-qv$。沿用该轮的平滑、对角及删去 $p\mid n$ 的处理。对 $0 < |p-q| < A L^{-B}$，先用两项平方和控制乘积的两倍。每行至多 $2A L^{-B}$ 个邻居，故总代价至多 $nA L^{C-B}$，取 $B$ 足够大。其余每对仍需 $O_J((n/A)L^{-J})$。记 $\delta=q-p$，于是

```math
qm-pm'=\delta n,\qquad L^{-B}\le|\delta|/A\le1,\qquad (pq,\delta n)=1 .
```

密度、大公因子仍按第 154 轮处理。只在计数减密度中按实际原模数的倍比段排列两份，较长的在左，必要时交换 $p,q$ 并改变移位符号。两原模数指数 $a\ge y$，均在 $(0.55955,0.573975]$。第二份内组在 $X$ 带取 $sj$，在 $Y$ 带取 $s$，记其指数为 $u$。按[第 151 轮](151-one-sided.md)，有 $0.19065\le u\le0.21055$ 及 $y-u\le0.373375$，下文略去小损失。

另删第二份内组被 $p$ 整除的项。固定原第二模数 $y_0$，第 154 轮给出计数与密度的绝对和上界 $(n/A)n^{o(1)}/y_0$，合计这些项多省 $1/p$。含 $q$ 者由公因子条件已排除。按[第 93 轮](093-square-windows.md)将内组最大平方约数移到外组。平方根超过 $n^\epsilon$ 时用同一模数上界，合计大平方尾多省 $n^{-\epsilon+o(1)}$。余下先固定平方根，待取得一致节省后把 $\epsilon$ 取到足够小以支付求和。乘积比较在分组前分离。

## 只按活动的内变量计数

固定两放大模数的公因子 $g\mid\delta n$ 及其分配。记 $z=|\delta|n/g,\ N'=N/g$。约去公因子后两个模数为

```math
qx,\quad pwb,\qquad x\asymp P,\ w\asymp W,\ b\asymp U_0,\qquad
H=\frac{pqPWU_0}{N'}.
```

$P,W,U_0,H$ 的指数为 $a,y-u,u,h=a+y-1+\lambda$，其中 $\lambda=\log_n A$。对 $x,w$ 用[第 71 轮](071-paired-factors.md)的柯西，外权平方和至多 $PW$ 乘小损失。平方预算是 $PWU_0^2$，因为 $PWU_0/H=N'/(pq)$。两枚固定素数都没有内变量的求和长度。

取两份 $b_1,b_2$，令 $d=(b_1,b_2)$， $D_i=b_i/d,\ D=U_0/d$。内组平方自由， $(b_i,pq)=1$。通分后

```math
r=q,\quad s=p\,{\rm lcm}(b_1,b_2),\quad F=rs\asymp A^2U_0^2/d,\quad
\Delta=k_1D_2-k_2D_1 .
```

相位为 $e_{sw}(\pm z\Delta\overline{rx})$，条件为 $(rx,sw)=1$。这里 $F$ 平方自由， $D_1\mid F$， $(F,z)$ 仍由两内变量与原移位的小公因子控制。完全碰撞的相对代价为 $H/U_0$。完成 $x$ 后的零频照[第 86 轮](086-asymmetric-markers.md)用 $(\Delta,D_i)=(k_i,D_i)$，可先放掉模数中的固定因子 $p$，得 $H^2/(WU_0)$。两项指数分别至多 $-0.01715,-0.207$。

## 重新计算两段长度

完成 $x$ 后用[第 61 轮式 (1)](061-spectral-average.md)，提出 $P\sqrt r$。记第二频率和差值的长度为 $M,R$，有

```math
\begin{aligned}
M_{\ast}&=Ws/P,\qquad R_{\ast}=HD,\qquad \omega=MR/(M_{\ast}R_{\ast}),\\ M_{\ast}^2/F&\asymp (WU_0/P)^2/d,\qquad R_{\ast}/F\asymp H/(A^2 U_0),\\ X_{\rm Bes}^2&\asymp \omega z/N'=\omega|\delta|/A .
\end{aligned}
```

两长度均至多为相应星号长度乘小损失。最后一式由 $M_{\ast}R_{\ast}N'\asymp (sW)^2r$ 得到，故额外的变换损失至多为对数幂。固定 $d$ 时只有 $O(D^2)$ 组内变量。按第 71 轮的差值重数计算，原谱因子及 $1+H/D$ 以外的尺度为

```math
\frac{\sqrt{rM_{\ast}}D^2H}{WU_0^2}
\asymp\frac{HAU_0}{\sqrt{PW}}d^{-5/2}.
\qquad (1)
```

因 $M_{\ast}^2/F\ll1$， $R_{\ast}/F$ 省固定幂次，在[第 92 轮式 (2)](092-periodic-difference.md)中以 (1) 替换原尺度，只须再付 $z^{7/128}(1+\sqrt z/F)^{1/4}$ 和变换损失。提出 $d^{1/4}$ 后把 $d^{-9/4}$ 放宽到 $d^{-2}$。记 $\ll_\circ$ 允许小损失，所得上界为

```math
\ll_\circ n^E d^{-2}(1+H/D)\omega^{25/64},\qquad
E=(a+y)/2+u-0.8203125+1.6796875\lambda .
\qquad (2)
```

确实 $2u+2\lambda\le0.4921$，故四次根可用正分支。下文只沿用[第 97 轮](097-signed-transform.md)的证明，不能直接套用其结论中的长度。

## 大公因子与补零

由长度有

```math
E+h-u\le-0.0032,\qquad E-h/2\le-0.067,\qquad E-25h/64\le-0.047 .
```

若 $d\ge n^{u-h-0.001}$，用 $d^{-1}(1+H/D)\ll_\circ n^{h-u+0.001}$，其余 $1/d$ 调和求和。现在 $D\gg_\circ H n^{0.001}$。保持 $k_1\ne0$，只在第二非零频中补入 $k_2=0$，用光滑频率截点。补入的差值为 $k_1D_2\ne0$，每组二范数至多 $\ll_\circ\sqrt{H R/R_{\ast}}$，故可由 (2) 中的 $E-h/2$ 扣回。对非例外谱的 $R < D_1$ 段有 $\omega\ll_\circ n^{-h}$，由最后一项支付。

其余照第 97 轮取 $H'=H n^{2\eta}$， $R_0=H'D$，先留下例外谱。将 $k_2$ 写成 $(k_1D_2-\Delta)/D_1$。周期权的模数仍是 $D_1$，归一化二范数至多 $\ll_\circ\sqrt{H'/D}$，傅里叶系数绝对和有界。此处第一变换的自变量为 $k_i N'/(pqxwb_i)$，第二变换的自变量为 $mP/(sw)$。二者在相应尺度上光滑。正负差值在零两侧共用同一个光滑振幅， $z/N'$ 只改变贝塞尔参数的正比例常数，故第 97 轮的首项抵消、移线和短对偶段处理不变。特别是[第 91 轮](091-twist-energy.md)中按分母 $q_0\mid D_1$ 变换时，若原段为 $T_0\ll R_0$，则对偶段与分母之比为 $F/T_0\gg_\circ D/H$，足够支付短段。实参数长段用 $R$ 代替 $R_0$。全纯及连续谱直接用该轮两端二次矩。

## 分开移位中的两个因子

在第 91 轮的合乘大筛前，单指标为 $a_0\mid z$。令 $a_n=(a_0,n)$， $a_\delta=a_0/a_n$。由 $a_0\mid |\delta|n$，即使 $g\nmid n$ 也有 $a_\delta\mid |\delta|$。在新水平 $L_f$ 上按[第 90 轮](090-shift-absorption.md)的 Hecke 反演，

```math
\lambda_f(a_0)=\sum_{\substack{j\mid(a_n,a_\delta)\\(j,L_f)=1}}
\mu(j)\lambda_f(a_n/j)\lambda_f(a_\delta/j).
```

后一个因子用第 61 轮的 Kim–Sarnak 界，前一个用未缩放单指标二次矩， $(F,a_n/j)\le(F,z)$。因此第 97 轮最后的单指标因子可用

```math
A^{7/64}\left(1+\frac{\sqrt n}F\right)^{1/2}
```

控制。合乘的两个长度未变。代入 (1)，对 $d$ 求和前，相对上界为

```math
\ll_\circ \frac{HAU_0}{\sqrt{PW}}d^{-5/2}
A^{7/64}\left(1+\frac{d\sqrt n}{A^2U_0^2}\right)^{1/2}
\left(1+\sqrt{M_{\ast}/H}\right).
```

提出 $d^{1/2}$ 后余下 $d^{-2}$ 可求和。 $M_{\ast}/H\ll_\circ n^{1+u-2a}$，且 $1+u-2a\ge0.0427$。所以指数至多

```math
\begin{aligned}
&h+\lambda+u-(a+y-u)/2+7\lambda/64\\ &\qquad{}+(1/2-2u-2\lambda)/2+(1+u-2a)/2\\ &=u-1/4+(y-a)/2+1.109375\lambda\le-0.000067.
\end{aligned}
```

把各项小损失取得足够小，就得到远离对角的逐对估计。合计并按第 154 轮开平方。代入[左商分解](155-rough-left.md)，第 157 轮的筛法仍适用，因为左侧粗数条件更强。最后 $11(0.0355)>1-0.56955-0.05255$。这未给右商上的截断和提供符号。

## 核验范围

[FixedLevel.lean](../lean/FixedLevel.lean) 核验单指标分拆、周期整除、尺度恒等式、两种谱预算、各项余量和粗数因子个数。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FixedLevel.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
