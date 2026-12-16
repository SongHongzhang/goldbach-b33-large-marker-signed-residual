# 周期列的两种投影

**第 435 轮，2026-12-17。** [上轮式 (3)](434-sparse-class.md)同时利用了频率稀疏和共同左投影的秩。下面用一个周期模型证明，这两个量相乘的代价一般可以达到，至多差对数。模型保留真实的小模数权，把大素数处的二阶和换成有界系数。这里的投影可以自由选择，**没有给出不加投影的配对下界**。

## 命题

取[第 433 轮](433-critical-rows.md)的中心参数、三条光滑边、无窗口约数条件以及任一好素数 $j$。仍在乘积支集外留长度 $\asymp T$ 的一段，窗 $W$ 在这段和全部乘积上为一。记 $\mathcal L=\log B$。任给整数

```math
 B^{5.6}\le d < j,\qquad 1\le m\le B^{10},
```

在上轮只用 $`S_q=\{1,\ldots,\lfloor q/(8m)\rfloor\}`$，取 $\gamma_q=1$。存在系数及秩 $d$ 共同左正交投影 $P$，同时满足

```math
 |g_{qh}|\le1,\qquad |F_q(t)|\le m^{-1/2},\qquad
 \sqrt{\frac{T}{Qj^4}}\,|\mathrm{tr}(U^*P Z')|
 \gg\mathcal L^{-3}\sqrt{\frac{Td}{Qj^3m}}. \qquad (1)
```

因此例如取 $m\le B^{4.9}$、 $d=\lfloor Qj^3m/T\rfloor$ 就可到达临界量级，至多差对数。

## 两个正交系

令 $y_i$ 为 $\overline{c_t}{\bf1}_{t\equiv i\bmod j}$ 的单位化向量， $1\le i\le d$。各向量支集不交。对 [第 432 轮](432-shared-projection.md)的 $U$ 的列 $U_e$，记

```math
 a_{ie}=y_i^*U_e,\qquad b_e^2=\sum_i |a_{ie}|^2
 \gg \frac{d}{j\mathcal L^3}.
```

这是第 433 轮式 (2) 除以 $\sqrt T$ 后平方。该处只需 $d/(\sqrt j\log j)$ 趋于无穷，故这里仍适用。取 $b_e>0$。

在预留段内放 $d$ 个不交整数段，每个长 $Km$，其中 $K\asymp T/(dm)$ 为整数，故 $K\gg B^{91}$。每段分为 $K$ 个连续的长度 $m$ 的块，每个块独立取均匀符号。向量 $x_i$ 在第 $i$ 段上取所在块的符号除以 $\sqrt{Km}$，其余处为零。于是 $x_i,y_i$ 合为正交归一系。令 $P_\pm$ 分别投到 $(y_i\pm x_i)/\sqrt2$ 张成的空间。因 $x_i^* U_e=0$，

```math
 (P_+-P_-)U_e=z_e=\sum_i a_{ie}x_i .
```

## 让两个变换同时有界

设 $e=q\bmod j$， $A_h=\sum_t z_e(t)e(-ht/q)$，暂取 $g^0_{qh}=A_h/(b_e\sqrt m)$，用它形成 $F_q^0$。写 $D_m(h)=\sum_{r=0}^{m-1} e(-hr/q)$。符号正交给出

```math
 \mathbb E|A_h|^2=b_e^2|D_m(h)|^2/m\asymp b_e^2 m,\qquad h\in S_q .
```

最后一步因所有项都在长度不超过 $\pi/4$ 的圆弧内。固定 $t$，将 $F_q^0(t)$ 写成各块符号的线性组合。设第 $i$ 段起点为 $u_i$，这一段贡献的方差为

```math
 \frac{|a_{ie}|^2}{K m^2 q b_e^2}
 \sum_{k=0}^{K-1}\left|
 \sum_{h\in S_q}D_m(h)e(h(t-u_i-km)/q)\right|^2
 \le
 \frac{|a_{ie}|^2(1+K/q)q|S_q|m^2}{K m^2 q b_e^2}.
```

按 $k$ 的完整周期求和，使用 $(q,m)=1$。合计得 $\mathbb E|F_q^0(t)|^2\ll1/m$。

令好事件为所有 $|g^0_{qh}|$ 和 $\sqrt m|F_q^0(t)|$ 均不超过 $C\sqrt{\mathcal L}$。任一实符号和 $\sum u_i\epsilon_i$ 的指数矩至多为 $\exp(\lambda^2\sum u_i^2/2)$，由 $\cosh x\le\exp(x^2/2)$ 逐项相乘即得。分实虚部用指数尾界， $t$ 只需取模 $q$，故选足够大固定 $C$，坏事件概率小于 $B^{-1000}$。

## 配对量级

对两投影的差，未缩放系数给出的第 $q$ 项为非负实数

```math
 z_e^*\Phi_q^0=
 \frac{\sum_{h\in S_q}|A_h|^2}{\sqrt{Qq}\, b_e\sqrt m}.
```

期望 $\asymp b_e/\sqrt m$。因 $|A_h|\ll\sqrt T b_e$，单项至多为 $O(Tb_e/\sqrt m)$，故去掉坏事件后仍保留至少一半期望。对所有素数相加，存在一个好选法达到这个下界。将系数除以 $C\sqrt{\mathcal L}$，得

```math
 |\mathrm{tr}(U^*(P_+-P_-) Z')|
 \gg \frac{Q}{H\mathcal L^3}\sqrt{\frac{d}{jm}} .
```

这里用了 $\gg Q/\mathcal L$ 个素数及 $b_e$ 的下界。两投影至少一个给出一半，乘归一化系数即得 (1)。

这个构造故意把乘积支集外的方向搬到支集内，故对按奇异值指定的投影以及原配对都不能据此下结论。下一步完全撤去投影，利用无窗口约数的支集在原配对上检验频率绝对值估计。

[PeriodicProjection.lean](../lean/PeriodicProjection.lean) 的 `B33.bmdp_reflect`、`B33.bmdp_sign`、`B33.bmdp_flat`、`B33.bmdp_loss`、`B33.bmdp_contribution`、`B33.bmdp_size` 核验投影差、符号二次平均、周期分块的方差上界、去掉坏事件后的余量、归一化和参数范围。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PeriodicProjection.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
