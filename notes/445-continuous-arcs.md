# 从离散投影改为连续有理频率窗

**第 445 轮，2026-12-17。** [上轮](444-beyond-band.md)用一个小平移绕开了固定包络。下面改为扣去整个连续频带，并扩大允许的分母范围。关键是保留第二次平方产生的两个小素数，用它们平均倒数能量。

## 可同时扣除的频带

取[第 443 轮](443-numerator-spread.md)未筛选的光滑三边 $c_t$， $T=B^{112}$，正号变换为 $C(\alpha)$。写 $Q=B^{85},J=B^{11}/2$， $q\sim Q,j\in(J,2J]$ 都是素数， $b$ 为共同单位，记

```math
 S_{qj}(v)=\sum_t v(t)K_j^*(bt/q^3)K_q(bt/j^3).
```

取固定光滑函数 $\psi$ 在 $[-1,1]$ 上为一，在 $[-2,2]$ 外为零。令 $D=B^{53}$， $Z=B^z$， $z=0.04$。在圆上取

```math
 M(\alpha)=\sum_{d\le D}\sum_{a\bmod d}^*
 \sum_{\ell\in\mathbb Z}\psi\left(\frac T Z(\alpha-a/d-\ell)\right).
```

令 $v$ 为 $MC$ 的逆变换。则有纸面上界

```math
 \boxed{\frac1{Q^2J^2}\sum_{q,j}|S_{qj}(v)|\ll B^{-0.05}.} \qquad (1)
```

各窗不交，因为 $4ZD^2 < T$。余下的 $c-v$ 在每个中心两侧宽度 $Z/T$ 内的变换严格为零。以下 $\ll_\circ$ 吸收 $B^{o(1)}$。

## 分子间的偏差

在 $a/d+y/T$ 处， $|y|\le 2Z$，先对既约分子取平均，记为 $m_d(y)$。对于差值，[第 443 轮式 (1)](443-numerator-spread.md)的方差界改成 $\ll_\circ dT Z^6$。具体地，在该轮三维变换中，权另乘 $\mathrm e(yx_1x_2x_3/T)$，无量纲导数每阶至多多付 $O(Z)$，变换本身仍有界。各频率截点乘上 $Z$，乘积长度增加到 $Z^3 f^3/P$（这里 $P$ 是该轮分组后的长度积， $f$ 为导子）。乘法正交于是给出

```math
 \ll_\circ f(PZ^3+f^2 Z^6)\ll fTZ^6 B^{o(1)} .
```

由连续 Parseval，分子差对应的整数向量平方长度至多 $\ll_\circ D^2 Z^7$。变换可逐次分部积分， $|t|>TB^{0.01}$ 的尾部任意次幂小，因原支集在 $[1,8T]$ 且窗宽至少 $1/T$，平均项也是同样支集频率的线性组合乘窗。用第 443 轮式 (4) 的迹估计，相对代价 $\ll_\circ D Z^{7/2}/(\sqrt Q J)=B^{-0.36+o(1)}$。

## 平均值的真实权

令 $a_d(y)=T^{-1}\sum_t c_t R_d(t)\mathrm e(yt/T)$，故 $m_d(y)=Ta_d(y)/\varphi(d)$。展开 $R_d$，提出 $u\mid t$，平均项的逆变换成为

```math
 \sum_{\substack{u\le D\\u\mid t}}\int_{\mathbb R} F_u(y)\mathrm e(-yt/T)\,dy,
 \qquad
 F_u(y)=\psi(y/Z)\sum_{\substack{d\le D\\u\mid d}}
       \frac{u\mu(d/u)}{\varphi(d)} a_d(y).
```

各固定阶 $F_u^{(i)}\ll_\circ 1$，由 $t/T\le 8$ 和[第 442 轮](442-ramanujan-family.md)的约数及调和和计算可知。这里不要求 $u$ 之间的光滑性。

在 $t=um$ 上作[第 441 轮](441-prime-pair-phase.md)的单边变换。若 $j\mid u$ 则原配对为零。其余令 $R=qj$，逐 $u$ 主项为

```math
 \frac T{u\sqrt R}\sum_{(k,R)=1} F_u(kT/(uR))\mathcal K_R(bu/k).
```

用带 $e_R(-km)$ 的完整和得到此符号。大素数的零频消失，小素数删原点的误差每个 $u$ 为 $O_\circ(Z\sqrt R j^{-3/2})$。无非零频率时该项也为零。主项逐个 $u$ 至多 $\ll_\circ Z\sqrt R$。因此 $u\le B^{47}$ 直接相加相对指数至多 $-0.96$，余段补入 $j\mid u$ 的完整二阶和至多花相对量 $B^{53-48+z-11+o(1)}$。

## 只分离一个实变量

设 $u\asymp U=B^s$， $47\le s\le53$， $K=UqJZ/T\asymp B^{s-16+z}$。在共同固定区间上展开

```math
 (U/u) F_u((U/u)Z x),\qquad x=kJ/(Kj).
```

区间取得足够大以包含支集并留出空白，求和仍限制在 $|k|\ll K$，使代入的 $x$ 都在一个周期内。傅里叶系数有统一上界 $\ll_\circ (1+|\ell|/Z)^{-2}$，由两次分部积分即得。每个频率给出公共 $u$ 权和依赖 $j,k$ 的内权。因此相对第 441 轮式 (2) 的归一化只付

```math
 B^{s-48+2z+o(1)} .
```

一个 $Z$ 来自频率长度，另一个来自系数和。

## 平均两个小素数的倒数能量

按第 441 轮从式 (2) 推到式 (4)，现在 $H=qJ^2/U$。在 $j\ne i$ 时仍有 $HJ^2\ll B^{82}$，故交叉乘积能提升为整数等式。可是 $K^3$ 可能大于 $qji$。记 $E_K(m)$ 为[第 440 轮](440-double-inverse.md)的倒数四次能量，允许截点乘固定常数。我们只需

```math
 \frac1{J^2}\sum_{j\ne i} E_K(qji)\ll_\circ K^2 . \qquad (2)
```

写 $\Delta=(x_1+x_2)x_3x_4-(x_3+x_4)x_1x_2$。零差由整数双曲线给出 $\ll_\circ K^2$。若 $\Delta\ne0$ 且 $q\mid\Delta$，则 $|\Delta|\ll K^3$，至多常数对 $j,i$ 整除它。模 $q$ 的能量由第 440 轮式 (3) 至多为

```math
 \ll_\circ K^2(1+K^{3/2}/\sqrt q).
```

该轮证明对单素数同样成立，逼近分母小于 $q$。此处 $1.5(37.04)-42.5 < 22$，故除以 $J^2$ 后得到 (2)。能量上界不含任何频率权，平均前先去掉权的模长，按 $j,i$ 对能量的平方根用柯西即可。

于是第 441 轮式 (4) 中 $A^2$ 的三部分指数至多为

```math
 5-s/2-z,\qquad
 (96+8-(107-s)-11)/2-(s-16+z)-11,\qquad -22 .
```

中项用模 $qj$ 的单独能量，损失 $1.5(37.04)-48 < 8$。第一项最大。两处开平方后，非对角主项相对指数至多

```math
 s-48+2z+\frac{53.5-s+(5-s/2-z)/2}{2}
 =-20+3s/8+7z/4\le-0.055.
```

第一次平方的同素数项相对指数至多 $s-48+2z-11/2\le-0.42$，完整相关常数误差更小。吸收小幂损失即得 (1)。

连续频带总测度至多 $O(B^{-5.96})$。这里的结论是对频带中带权和的估计，仍须研究频带外的配对。

[ContinuousArcs.lean](../lean/ContinuousArcs.lean) 的 `B33.bcarz_scale`、`B33.bcarz_range`、`B33.bcarz_pair`、`B33.bcarz_triangle`、`B33.bcarz_tail`、`B33.bcarz_cut` 核验两次开方、活动区间、互素整除、权上界传播、三维变换损失和截点。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ContinuousArcs.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
