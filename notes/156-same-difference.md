# 在外组柯西之前合计同差素数对

**第 156 轮，2026-12-16。** [第 154 轮式 (1)](154-affine-cross.md)的范围可以扩大到 $1\le A\le n^{0.0263}$。这里扩大的是对所有素数的双线性估计，未扩大该轮逐对的式 (2)。因此[左商分解](155-rough-left.md)中可取 $Z=n^{0.0263}$，粗数部分 $t$ 按重数至多含 14 枚素因子。上端修正仍保留。

## 先把两个窗变成一个窗

沿用第 154 轮的右列、系数和二范数假设， $L=\log(2n)$， $N=nA$。先照该轮平滑两个窗，删 $p\mid n$ 的素数并另计相同素数。对不同的 $p,q\in[A,2A]$，固定

```math
\Delta=q-p,\qquad z=\Delta n,\qquad d=\Delta/A .
```

仍有 $(pq,z)=1$。在 $qm-pm'=z$ 上，写 $x=qm/N,\ r=p/A$。两窗分别以 $m/n=x/(r+d)$ 和 $m'/n=(x-d)/r$ 为自变量。在 $r$ 和 $r+d$ 上各乘一个支于 $(1/2,3)$、在 $[1,2]$ 上为一的光滑截点。此时对 $r$ 作周期为四的傅里叶展开，乘积窗写成

```math
\sum_{\nu\in\mathbb Z}F_{\nu,d}(x)e^{2\pi\mathrm i\nu p/(4A)},\qquad
\|F_{\nu,d}^{(k)}\|_\infty\ll_k L^{C_k}(1+|\nu|)^{-2}.
```

支集在固定紧集内，导数界只需在 $r$ 上分部积分两次。各式在 $|d|\le1$ 一致。以后固定一项，把指数因子放在外权。谱估计所用的有限阶导数对 $\nu$ 可绝对合计。

## 合并时需要保留的条件

密度仍用原窗逐对估计。第 154 轮的推导未用到 $A$ 的旧上端，对每对给 $O_J((n/A)L^{-J})$。以下只计计数减密度。

记两个原模数为 $x_0,w_0b_0$，第二侧内组 $b_0$ 在 $X$ 带取 $sj$，在 $Y$ 带取 $s$。先对右列的乘积限制按[第 60 轮](060-swap-means.md)分离，固定相交的倍比块。还可在平方前将两带分开。按第 154 轮的大公因子估计，分别删去 $x_0,w_0,b_0$ 中任一与 $z$ 的公因子超过 $n^\eta$ 的部分。每个被删模数与 $z$ 的公因子都超过该阈值，故仍只损失 $(n/A)n^{-\eta+o(1)}$ 每对。这里 $n/(Ax_0)$ 和 $n/(Aw_0b_0)$ 都远大于一。

固定 $g=(qx_0,pw_0b_0)\mid z$， $g\le n^\eta$。令 $g_1=(w_0,g),\ g_2=g/g_1$。因 $(g,pq)=1$，可写

```math
X'=qx_0/g,\qquad W'=pw_0/g_1,\qquad b=b_0/g_2,\qquad (X',W'b)=1 .
```

分配条件只要求 $g\mid x_0$、上述 $g_1$ 的定义和 $g_2\mid b_0$，再保留最后的互素条件。内变量和外变量的删项各自独立。第一泊松后，频率 $k$ 的相位和变换自变量分别为

```math
e_{W'b}\big((z/g)k\overline{X'}\big),\qquad
\frac{k(N/g)}{X'W'b}.
```

两者均不再用到单独的 $p,q$。这使不同素数对可以共用一个内和。记 $X',W',b$ 的尺度为 $P,W,U_0$， $H=PWU_0/(N/g)$。外权允许同时依赖 $X',W'$。每对外变量上，因 $q\mid X',p\mid W'$，恢复所有原因子的代价为 $n^{o(1)}$。而支集大小至多

```math
\ll\sum_{q-p=\Delta}\frac Pq\frac Wp\ll PW/A.
```

这里没有对素数差的分布作假设。

## 一次柯西省下的长度

提出 $1/H$，用[第 65 轮式 (4)](065-row-spectrum.md)的联合柯西。第一因子用刚才的支集，第二因子才放宽到全体外变量。若第二因子的平方至多为 $PWU_0^2 n^E$，则固定差值的贡献至多为

```math
\frac1H\sqrt{\frac{PW}A}\sqrt{PWU_0^2 n^E}
\ll N A^{-1/2}n^{E/2}.
```

以上略去 $n^{O(\eta)+o(1)}$ 和谱估计的任意小次幂。共有 $O(A)$ 种差值，故只需 $E+\lambda$ 严格小于零且有固定余量， $\lambda=\log_n A$。

原模数指数为 $a,y\le0.573975$， $u=\log_n U_0$。按[第 151 轮](151-one-sided.md)有 $y-u\le0.373375$， $u\le0.21055$，略去小损失。第二次完成的水平与 $z/g$ 的公因子至多 $n^{2\eta}$，因为两份 $b_0$ 都已各自删过。从而[第 71 轮](071-paired-factors.md)的碰撞、[第 86 轮](086-asymmetric-markers.md)的零频和[第 141 轮](141-period-reflection.md)的非零频与第 154 轮相同。置 $h=a+y+\lambda-1$， $\beta=\log_n|z|\in[1,1+\lambda]$，三项加上 $\lambda$ 后分别至多

```math
\begin{aligned}
h-u+\lambda &\le -0.05265+2\lambda\le -0.00005,\\ 2h-y &\le -0.22,\\ \frac{\max(a,y)+y}2+1.5u-1+
\frac{7\beta}{128}+\frac{(\beta/2-2u)_+}{4}
+\frac{7(1+\lambda-\beta)}{64}+\lambda
&\le -0.0357875+1.1796875\lambda\le -0.00476.
\end{aligned}
```

取损失远小于余量，非对角合计为 $O_J(nA L^{-J})$。按第 154 轮在 $v$ 上的柯西开平方即可。最后， $15(0.0263)>1-0.56955-0.05255$，给出开头的素因子个数。下一步单独估计 $s>1$ 的上端修正。

## 核验范围

[SameDifference.lean](../lean/SameDifference.lean) 核验共同窗换元、模逆同余、支集求和不等式、三项指数、平方预算和因子个数。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SameDifference.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
