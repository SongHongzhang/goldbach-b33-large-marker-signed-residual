# 把各层的大值集中到同一份本原特征清单

**第 233 轮，2026-12-16。** [第 232 轮](232-shared-multiplier.md)在导子指数低于 $6/7$ 的范围内只留下一个大素数立方乘小余因子。这里进一步把剩余能量集中到少数本原特征上。清单对给定的 $n$ 只取一次，允许每个入选者自行选择层和频率。以下为纸面推导。

## 结论

固定 $0 < c < 6/7$， $A>0$， $0 < \rho\le 1/100$。记 $L=\log(2n)$， $T=A+24$。在[第 94 轮](094-odd-projection.md)的原权奇能量中，存在一组本原奇特征 $\mathcal S$ 满足

```math
 |\mathcal S|\ll L^{2T+1},\qquad
 f_\psi\mid n,\quad f_\psi\le n^c,\quad
 p^3\mid f_\psi\ \text{ 对某素数 }p>n^{13/48-\rho}
 \quad(\psi\in\mathcal S).
```

将导子不超过 $n^c$ 的部分限制到由 $\mathcal S$ 诱导的特征，误差为 $O_A(nL^{-A})$。这里保留入选本原特征在**所有层的原始系数**，也即

```math
 \mathcal E([1,n^c])=
 \sum_{\psi\in\mathcal S}
 \sum_{\substack{e\mid n,\ Q=n/e\\ f_\psi\mid Q}}
 \frac{2}{\varphi(Q)}|A_e(\psi_Q)|^2+O_A(nL^{-A}),
 \qquad (1)
```

其中 $\psi_Q$ 表示诱导到模 $Q$ 的特征。常数还可依赖固定参数。清单的空缺条件只需对数节省。清单本身未必为空，也没有估计出右侧主和为 $o(n)$。

## 同时大值的见证

沿用第 94 轮式 (3) 的截点分离，取充分小的固定 $0 < \eta < 10^{-4}$，依赖于 $c,\rho$ 和所需的幂次余量。只看 $e\le n^\eta$，写 $b=d/(d,e)$，

```math
 \beta_e(b)=\sum_{\substack{d\le U\\d/(d,e)=b}}\mu(d),\qquad
 |\beta_e(b)|\le\tau(e).
```

对标记素数 $q$、整数 $b$、自由商 $k$ 分别取固定倍比段，尺度为 $Y,Z,K$。前两项用互不重叠的二进区间，标记仍限于原集合 $J$。第三项取固定紧支光滑分割 $w$，支集远离零。令 $X=YZ$。只保留分离前与光滑区域相交的盒，所以 $XK\ll Q$。对 $\chi=\psi_Q$，记

```math
 \begin{aligned}
 P_\chi(s)&=\sum_{q\asymp Y,\ q\in J\ {\rm prime}}
       (\log q)\chi(q)q^{is},\\[2pt]
 M_\chi(t)&=\sum_{b\asymp Z}\beta_e(b)\chi(b)b^{it},\\[2pt]
 V_\chi(t)&=\sum_k w(k/K)\chi(k)k^{it}.
 \end{aligned}
```

这里 $V$ 未除以 $\sqrt K$。两个截点分别作用于 $ebk$ 和 $qbk$，故 $M$ 与 $V$ 必须用同一个频率， $|s|,|t|\le 3 n^{2\eta}$。将绝对值分别除以 $Y L,\ Z\tau(e),\ K$，记所得为 $u_\chi,d_\chi,v_\chi$，都一致有界。

在开头规定的导子范围内，取所有存在一组上述见证且同时满足

```math
 X>n^{5/7},\quad XK\ge n^{99/100},\qquad
 \min(u_\chi,d_\chi,v_\chi)>L^{-T}
 \qquad (2)
```

的本原奇特征作为 $\mathcal S$。三个下界都在**同一盒、同一层**上成立。因 $X\ll n^{35/48}$， $Z\ll n^{1/16}$， (2) 的尺度满足

```math
 K^2\gg n^{2(99/100-35/48)}>n^{0.52},\qquad
 Y\gg n^{5/7-1/16}>n^{0.65}
```

的严格指数余量。以下只用这两条长度界。

## 不同模数和不同频率的行和

对不同本原特征 $\psi_i$，各自选 $Q_i\mid n$ 且 $f_i\mid Q_i$，以及 $|s_i|\le 3 n^{2\eta}$。在尺度 $N$ 的正紧区间上取光滑非负权，覆盖系数支集。用向量 $\psi_{i,Q_i}(m)m^{is_i}$ 乘这个权的平方根。非对角内积用的是模 $[Q_i,Q_j]\mid n$ 的非主特征，因为两个诱导特征相同就会有相同的本原来源。按[第 100 轮式 (5)](100-conductor-moments.md)先对额外单位条件容斥，再按实际导子完成求和，或在无虚幂的区间和上分部求和，得到

```math
 |\text{非对角内积}|\ll (1+|s_i-s_j|) n^{1/2+o(1)}
 \ll n^{0.501}.
```

具体地，无虚幂时本原特征用 Gauss 和展开，非零频率的几何和按调和级数相加，至多损失一个对数。容斥项数至多 $\tau(n)$。虚幂在倍比段上的总变差为 $O(1+|s_i-s_j|)$。若共有 $R$ 个向量，行和与对偶性给出

```math
 \sum_i\left|\sum_m a_m\psi_{i,Q_i}(m)m^{is_i}\right|^2
 \ll (N+Rn^{0.501})\sum_m |a_m|^2 .
 \qquad (3)
```

系数必须相同。按 $Y$ 分组，每个入选本原特征任选一组见证。标记端原系数固定，平方和 $\ll YL^2$，故

```math
 R L^{-2T}\ll \sum_i u_i^2\ll 1+R n^{0.501}/Y .
```

右端第二项可吸收。每个 $Y$ 只有 $O(L^{2T})$ 个入选者，合并所有 $Y$ 得到清单大小。这里没有对层或频率离散化付费。

## 为什么其余特征都可略去

[第 228 轮](228-conductor-split.md)已经对 $X\le n^{5/7}$ 的盒给出幂次节省。对长盒也已处理 $|V_\chi|^2/K\le n^{1/7}$ 以及各大值层的非对角项。对角项的预算为 $X|V_\chi|^2/K\ll XK v_\chi^2$。故若 $XK < n^{99/100}$ 或 $v_\chi\le n^{-1/1000}$，仍有幂次余量。这些估计对任意特征子集成立。在此阶段允许每个导子分别计数、再付 $n^{o(1)}$，先选足够小的 $\eta$。

剩下的盒固定 $e$ 和频率，取所有导子合在一起，仅看 $v_\chi>n^{-1/1000}$ 的 $R$ 个特征。把 $V_\chi$ 平方，长度变为 $K^2$，系数模至多常数乘约数函数。由 $\tau(m)^2\le\tau_4(m)$ 和逐项调和求和，系数平方和 $\ll K^2L^3$。代入 (3) 得

```math
 R n^{-4/1000}\le\sum_\chi v_\chi^4
 \ll L^3(1+R n^{0.501}/K^2).
```

吸收后 $\sum v_\chi^4\ll L^3$， $R\ll n^{4/1000}L^3$。这同一集合上再对素数端用 (3)，有 $\sum u_\chi^2\ll1$。

现在去掉 $\mathcal S$，并已用第 232 轮处理不含上述大素数立方的导子。对每个余下特征，若 $v_\chi\le L^{-T}$，用 $\sum u_\chi^2$ 即可。否则 $u_\chi d_\chi\ll L^{-T}$，留下一份 $u_\chi$ 与 $v_\chi^2$ 用柯西。合并得

```math
 \sum_{\chi\ {\rm remaining}}u_\chi^2 d_\chi^2 v_\chi^2
 \ll L^{-2T}+L^{-T}\left(\sum u_\chi^2\sum v_\chi^4\right)^{1/2}
 \ll L^{3-T}.
```

## 对数损失逐项还原

乘回 $(XK L\tau(e))^2$，再用 $XK\ll Q$ 和 $Q/\varphi(Q)\ll L$。每盒每组频率的能量至多 $O(Q\tau(e)^2 L^{6-T})$。盒数 $O(L^3)$，两个截点的傅里叶变换绝对积分之积 $O(L^2)$。用二范数的三角不等式再平方，损失至多 $O(L^{10})$。最后

```math
 \sum_{e\mid n}Q\tau(e)^2\le n\sum_{e\le n}\frac{\tau_4(e)}e\ll n L^4.
```

合计 $\ll nL^{20-T}$。大公因子尾、光滑化的改变量和频率截断仍用第 94 轮的幂次余量，得到 (1)。这里对已入选者无需从截断后恢复单个系数，只对清单外的能量用三角不等式，再由原始非负和分拆。

若能排除 (2)，或能控制 (1) 中少量特征的合计，便可继续扩大无条件可删范围。即使完全删去这段，导子与 $n$ 同阶时的奇能量和对角量比较依旧没有解决。

## 核验范围

[ExtremeCharacters.lean](../lean/ExtremeCharacters.lean) 核验长度余量、吸收、按小因子分拆的平方和不等式、归一化与对数预算。解析估计、清单和完整命题未形式化。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ExtremeCharacters.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
