# 原素数标记的导子与共同分母范围

**第 140 轮，2026-12-16。** 取固定实数

```math
0.4618 < s\le\frac{93}{169}=0.55029585\ldots,\qquad
0 < c < \min(1,2-2s).
\qquad (1)
```

在[第 76 轮](076-full-threshold.md)的右侧保留原素数标记和完整的莫比乌斯除数。令 $L=\log(2n),\ U=\lfloor n^{1/16}\rfloor,\ B=\lfloor n^{1/3}\rfloor$，取任意 $|a_q|\le L^K$， $K$ 固定。写

```math
P(m)=\sum_{\substack{q\mid m,\ q\ {\rm prime}\\n^{0.4618} < q\le n^s,\ m/q>B}}
a_q\sum_{\substack{j\mid m/q\\j\le U}}\mu(j),\qquad
P_z(m)=\mathbf1_{1\le m < n,\ m\le z}P(m).
```

对任意整数 $n\le N\le4n$ 及 $0\le z\le n$，将 $P_z$ 模 $N$ 延拓。对每个 $e\mid N,\ e < N$ 记 $Q=N/e$。以下两个界均为纸面估计，对每个固定 $J>0$ 一致成立，

```math
\sum_{e\mid N,\ e < N}\frac1{\varphi(Q)}
\sum_{\substack{\chi\bmod Q\\ f_\chi\le n^c}}
\left|\sum_{1\le m < Q}P_z(em)\chi(m)\right|^2
\ll_J nL^{-J},
\qquad (2)
```

```math
\frac1N\sum_{\substack{0\le k < N\\ N/(k,N)\le n^c}}
\left|\sum_m P_z(m)\exp(2\pi\mathrm i km/N)\right|^2
\ll_J nL^{-J}.
\qquad (3)
```

式 (3) 内和取一个完整周期。式 (2) 的非主特征部分有固定幂次节省。这里没有使用 GRH。

## 改进频率对的平方和

保留[第 138 轮](138-pooled-shifts.md)的非零移位合并。该轮第一频率与移位乘积长度为 $T$，两份内组除去公因子后，乘积各在尺度 $D$。记 $R_{d_1,d_2}(\nu)$ 为

```math
|t_1 d_2-t_2 d_1|=\nu,\qquad
0 < |t_i|\ll_\circ T,\qquad d_i\asymp D,\quad (d_1,d_2)=1
```

的频率对数。仍以 $\ll_\circ$ 吸收 $n^{O(\eta)+\epsilon}$。对非零差段 $\nu\sim V$ 有

```math
\sum_{d_1,d_2}\sum_{\nu\sim V}R_{d_1,d_2}(\nu)^2
\ll_\circ D^2 T^2\frac{V}{TD}(1+T/D).
\qquad (4)
```

当 $T\le D$，用[第 65 轮式 (5)](065-row-spectrum.md)即可。当 $T>D$，对每个有符号差值，解沿步长 $(d_1,d_2)$ 排列，至多 $O_\circ(1+T/D)$ 个。直接按差值数目求平方和，得到 $O_\circ(D^2V(1+T/D)^2)$，此时 $1+T/D\le2T/D$，便有 (4)。固定两个公因子后，恢复内变量只花约数级代价。

所以第 138 轮式 (3) 末尾的指数 $3/2$ 可换为 $1$。具体地，来自频率对平方和的因子变为 $(1+T/D)^{1/2}$。提出两个公因子乘积的平方根后，公因子求和只会更小。来自谱大筛的 $(1+T/(AB))^{1/2}$ 仍完整保留，此处 $A,B$ 指两个内组尺度。

## 从原标记到方差

按[第 95 轮](095-frequency-layers.md)处理主特征。该证明只在互素莫比乌斯和之后对标记取绝对值，故 $a_q$ 可任取。大 $e>n^\eta$ 按全能量处理。原商下端也可先删，受影响的整数不超过 $n^{s+1/3}$，由正交得到幂次节省。

对 $e\le n^\eta$， $q>e$，约化模数为 $x=qj'$， $j'=j/(j,e)$，先限 $(x,Q)=1$。对 $1 < f\le n^{3/4}$，用[第 136 轮](136-right-conductor.md)的两组四次矩。上端如第 95 轮合成一个前缀。所得平方和指数至多

```math
\frac{\max(3/4,2s+1/8)+3/4}2 < 0.988 .
```

余下 $M=f>n^{3/4}$ 用[第 137 轮](137-shift-variance.md)的单位条件容斥。令 $d\mid Q$， $(d,f)=1$，大 $d>n^\eta$ 仍可按全能量删去。设 $N_1=Q/d,\ R=N_1/M,\ \tau=\log_n R$。因此

```math
1-c-2\eta\le\tau\le1/4+O(1/\log n).
```

第 137 轮方差的周期长度换成 $N_1$。实际序列在 $Z=\lfloor\min(n-1,z)/(ed)\rfloor$ 后置零，且 $Z\le N_1$。因 $x$ 与 $Q$ 互素，除去 $d$ 仍不改变除数权。对差 $lM>0$ 用 $(lM,Z]$ 代替原区间，空区间直接计零。三角密度长度变为 $(Z-|lM|)_+$。用该轮三角和不等式时把长度换为 $Z$，归一化仍为 $M/N_1$，给出的主项是

```math
\frac{Z^2}{N_1}\left|\sum_x a'_x/x\right|^2 ,
```

其中 $a'_x$ 为合并后的权。误差仍至多 $M n^{o(1)}$，取整总和误差至多 $n^{s+1/16+o(1)}$。这恰与减去常数投影匹配。平滑的端宽按 $N_1n^{-\eta}$ 取，窄区间可略，第一频率的尺度仍由 $N_1$ 决定。

## 两个完整除数作内组

依第 138 轮，先删两份模数间超过 $n^\eta$ 的公因子。小公因子完全落在两份 $j'$ 中。取两份约化除数为内组，两个标记为外组。令 $a,y$ 为两份模数指数， $u$ 是内组指数之和， $v$ 是第二份的内组指数， $h=a+y-1$。略去倍比误差，有

```math
a,y\le s+1/16,\qquad u\le1/8,\qquad v\le1/16,\qquad h-u\le2s-1.
```

第一泊松截频范围若不含非零整数，直接结束。否则用第 138 轮的合并。碰撞指数 $h-u-\tau$ 由 (1) 省固定幂次，第二次零频为 $2h-y+v < -0.099$。用 (4) 和 $M\le4n^{1-\tau}$，非零频相对指数为

```math
\begin{aligned}
&h+u-(a+y-u)/2-\tau+(y-a)_+/2
 +7(1-\tau)/128+((1-\tau)/2-2u)_+/4 +(h+\tau-u)_+\\ &=\frac{\max(a,y)+y}2+u-0.8203125-\frac{151}{128}\tau+(h+\tau-u)_+ .
\end{aligned}
```

当最后的正部为零时，直接代入 $s+1/16$ 与 $1/8$ 即有余量。否则上界为

```math
s+1/16+1/8-0.8203125+2s-1-\frac{23}{128}\tau
=\frac{169s-93}{64}-\frac{23}{128}(\tau-(2s-1)).
```

即使 $s=93/169$，右侧也有固定负余量。先根据 (1) 选择小损失。零差由 $M\le n^c$ 控制，故方差足够小。按第 137 轮恢复非主特征即得 (2)，然后用第 95 轮的子空间包含得到 (3)。

## 对固定移位能删去什么

在[三个区域](../plans/proof-plan.md)中按标记大小排序，取较小的标记为 $q$。给定固定有限个乘积比较，先按[第 60 轮](060-swap-means.md)分离，只向标记加有界相位。取 $N=n$，用 (2) 或 (3) 和另一侧的全能量作柯西，得到下表。两种删法各自成立，不能把两个投影的余项直接相加。

| 保留原素数权的范围 | 可删导子或共同网格约化分母不超过 $n^c$ |
| --- | --- |
| 整个 $H_1$ | 任意固定 $0 < c < 1$ |
| 整个 $H_2$ | 任意固定 $0 < c < 0.9532$ |
| $H_3$ 中 $\rho\le93/169$ | 任意固定 $0 < c < 152/169$ |

较远区改权后，[第 139 轮](139-prime-inside.md)和第 137 轮的特殊门槛仍可分别使用。这里的能量界没有估计剩余大导子的相位，尤其没有给出 $n=2p$ 时导子 $p,2p$ 的带符号合计下界。

## 核验范围

[MarkerVariance.lean](../lean/MarkerVariance.lean) 核验频率重数的平方求和预算、谱指数改写、覆盖条件、有理端点及四次矩范围。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/MarkerVariance.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
