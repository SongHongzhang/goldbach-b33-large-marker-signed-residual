# 临界三变量盒只需模单位上的光滑三重和

**第 298 轮，2026-12-16。** [上轮](297-sloped-gate.md)的两条斜边在 $\rho=85/176$ 相交。这里把越过交点的一项充分条件缩到特定形状的三重和。做法是按每个素数恰好整除哪些频率分组，把非单位处的局部因子和频率缩短放在一起估计。以下是纸面归约。**所需的三重和上界仍待证。**

## 一个足够的估计

取固定有理数 $0 < \varepsilon\le10^{-5}$，记 $L=\log(2n)$。令 $r=qj_0$ 平方自由， $q$ 是素数，且

```math
85/176-16\varepsilon\le\log_n q\le85/176+6\varepsilon,
\qquad 1/16-146\varepsilon\le\log_n j_0\le1/16 .
```

长度 $H_i$ 满足

```math
|\log_n H_1-5/22|,\ |\log_n H_2-5/22|,\ |\log_n H_3-2/11|
\le300\varepsilon .
```

写 $e_r(x)=\exp(2\pi\mathrm i x/r)$，沿用[第 75 轮](075-three-boxes.md)的归一化

```math
K_r(z)=\frac1r\sum_{u,v\bmod r}^{*}e_r(u+v+z\overline{uv}) .
```

星号只取单位。设 $V_i$ 在 $[1,2]$ 上紧支光滑，各固定阶导数至多为固定对数幂。需要对每个 $(b,r)=1$ 有某个统一的 $\sigma>0$ 使

```math
\left|\sum_{\substack{t_1,t_2,t_3\ge1\\ (t_1t_2t_3,r)=1}}
K_r(bt_1t_2t_3)\prod_{i=1}^3 V_i(t_i/H_i)\right|
\ll r n^{-\sigma}.
\qquad (\mathrm U)
```

若对某个上述 $\varepsilon$ 成立，则[第 102 轮](102-box-lengths.md)对 $H_1$ 的统一乘积上限可提高至

```math
\boxed{\alpha+\rho\le197/176+\varepsilon .}
```

区域和误差量词仍如上轮。归约不要求对任意三组有界权成立。极限长度约为 $r^{5/12},r^{5/12},r^{1/3}$，保留前两个光滑因子可能很重要。

## 原变量已接近唯一临界盒

记 $S=\alpha+\rho,\ S_0=197/176,\ \rho_0=85/176$。设 $S\le S_0+\varepsilon$。用上轮取 $\delta=\varepsilon$，只余 $F(\rho)-\varepsilon < S$，于是

```math
\rho_0-16\varepsilon < \rho < \rho_0+6\varepsilon,\qquad
|\alpha-7/11|\le17\varepsilon .
```

由于 $S\le9/8-20\varepsilon$，仍能用上轮同一个 $\varepsilon$ 选择短因子、合选子积及双向完成。上轮额外调用 $S\le F(\rho)-20\varepsilon$ 的地方只有三变量分支。该分支左标记的两个自由因子指数 $\lambda\le\omega$ 及短因子指数 $b_0$ 满足

```math
\lambda > 7/16-(S-1+2\varepsilon)-2\varepsilon,\qquad
\alpha=b_0+\lambda+\omega .
```

所以 $b_0<27\varepsilon$，两个自由因子指数均在 $7/22-5\varepsilon$ 与 $7/22+22\varepsilon$ 之间。

按[第 101 轮](101-staged-markers.md)约去与目标的公因子并分盒。写 $N_1,N_2$ 为两枚自由因子的尺度， $K=N_3$ 为自由商尺度， $x=N_1N_2K$。写 $D$ 为 $qj$ 除以 $(qj,n)$ 后的平方自由模数， $a$ 为相应的单位剩余类。公因子删项参数、平滑及截频损失均可取远小于 $\varepsilon$，需要时再小于 $\sigma$。保留 $(qj,n)\le n^\eta$ 后 $q\mid D$。用 $d,c,\kappa$ 记 $D,x,K$ 的指数，有

```math
\begin{gathered}
c\ge1-29\varepsilon,\quad |\kappa-4/11|\le19\varepsilon,\qquad
|\log_n N_i-7/22|\le23\varepsilon\quad(i=1,2),\\ d\le6/11+6\varepsilon .
\end{gathered}
```

若 $d\le6/11-40\varepsilon$，则 $3d+\kappa-2c\le-43\varepsilon$， $2.5d-c-\kappa\le-52\varepsilon$， $1.75d-c<-0.04$。第 102 轮式 (1) 已足够。以下只处理其余的 $D$。

## 按零指标的确切位置分组

对三边分别作泊松，按第 75 轮减去单位平均。任一频率 $h_i=0$ 时两项相消。三者都非零时，平均项直接按 Ramanujan 和的约数界处理。对所余三重和，每个频率满足 $0 < |h_i|\le D n^\eta/N_i$，变换权是三份光滑权的乘积。以 $x/D$ 为尺度，完整指数和的前因子为 $D^{-2}$。

对每个素数 $p\mid D$，记 $m_p$ 为 $p$ 整除的频率个数。令

```math
k=\prod_{m_p>0}p,\qquad r=D/k,\qquad
e_i=(D,h_i),\qquad E=e_1e_2e_3 .
```

此处各乘积只涉及 $D$ 的素因子。若 $m_p>0$，用其中一个零指标消去乘积条件，另外两个变量独立，故局部完整和恰为

```math
(-1)^{3-m_p}(p-1)^{m_p-1}.
```

所有这类局部因子的绝对值之积至多 $E/k$。在 $r$ 上合并其余因子得到 $r K_r(a\overline{k}^3 h_1h_2h_3)$，其中逆元取模 $r$。因此在固定零指标分组内，归一化前因子至多

```math
\frac{rE}{D^2k}=\frac E{Dk^2} . \qquad (1)
```

注意模数上只要有一处非单位频率就已计入 $k$，即使该处局部完整和为一。令 $h_i=e_i u_i$，则剩余限制是 $(u_i,r)=1$ 及 $(u_i,k/e_i)=1$。后者用容斥，写 $u_i=f_i t_i$， $f_i\mid k/e_i$。于是 $e_i f_i\mid k$，系数至多一。取绝对值分离符号时把符号并入 $b$，此时

```math
b\equiv\pm a\overline{k}^3 E f_1f_2f_3\pmod r,\qquad (b,r)=1 .
```

容斥与零指标分组总数为 $D^{o(1)}$，没有把 $r$ 上的单位条件去掉。

## 大的非单位部分与过短的频率都能处理

对 $|t_i|$ 作光滑倍比切分，令 $M=H_1 H_2,\ N=H_3,\ Y=MN$。用 $\ll_\circ$ 吸收 $n^{O(\eta)+o(1)}$ 和可任意小的正幂。按第 75 轮式 (3) 后的相关估计，不要求第三边最短，三重和至多

```math
\ll_\circ M\sqrt N+\sqrt{YN}\,r^{1/4}+Yr^{-1/4}.
\qquad (2)
```

两份单位限制可在 $t_1t_2$ 上合并，另留 $t_3$ 的单位限制。模一时只用平凡的 $Y$。由 $H_i\ll_\circ D/(N_i e_i)$，乘回 (1) 后三项分别至多

```math
\begin{aligned}
&\frac{D^{3/2}\sqrt K}{x}\frac{\sqrt{e_3}}{k^2}
\le\frac{D^{3/2}\sqrt K}{x}k^{-3/2},\\ &\frac{D^{5/4}}{\sqrt{xK}}\frac{\sqrt{e_1e_2}}{k^{9/4}}
\le\frac{D^{5/4}}{\sqrt{xK}}k^{-5/4},\\ &\frac{D^{7/4}}x k^{-7/4}.
\end{aligned}
```

三个不含 $k$ 的因子指数至多 $47.5\varepsilon,\ 31.5\varepsilon,\ -0.04$。因此 $k\ge n^{100\varepsilon}$ 时有固定幂次节省。又若任意一边满足

```math
H_i < \frac{D}{N_i e_i f_i} n^{-120\varepsilon},
```

则 (2) 的前两项都至少再省 $n^{60\varepsilon}$。所以这些段也已处理。选取截频和分部积分的小参数时，将倍比端点的常数吸收在任意小的指数损失内。

## 所余恰为所列范围的子族

余下 $k < n^{100\varepsilon} < q$，故 $q\mid r$， $j_0=r/q\mid j$。由 $d>6/11-40\varepsilon$ 和 $\rho\le85/176+6\varepsilon$ 得 $\log_n j_0\ge1/16-146\varepsilon$。每个频率尺度满足

```math
\log_n H_i=d-\log_n N_i-\log_n(e_i f_i)-\theta_i,\qquad
-\varepsilon\le\theta_i\le120\varepsilon .
```

由 $e_i f_i\le k$ 即得开头三个窗口。频率权可用光滑倍比单位分解，标准化后的导数只涉及变换函数及其对数导数，按原窗的导数界和分部积分只花固定次对数。用光滑截断并将最后一段的固定倍数放入 $\eta$ 的余量。故若 (U) 成立，乘回 (1) 只需注意

```math
\frac E{Dk^2}r=\frac E{k^3}\le1 .
```

每个原盒即有相对固定幂次节省，第 101 轮的边带、单位平均还原和模数合计照用。这里给出了足够的逐模条件，未排除利用模数间抵消的更弱条件。

[UnitBoxes.lean](../lean/UnitBoxes.lean) 的 `B33.unit_corner`、`B33.unit_excess`、`B33.unit_losses`、`B33.unit_shorten`、`B33.unit_support`、`B33.unit_ratio` 核验临界区域、三个指数、非单位损失、截短预算、频率窗口和最后归一化。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/UnitBoxes.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析归约未形式化。下一步检验把前两边合为任意有界系数是否会破坏 (U)，并找出须保留的光滑结构。
