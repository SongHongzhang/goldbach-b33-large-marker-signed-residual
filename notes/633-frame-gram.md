# 小模数对内的正交与对间的列内积

**第 633 轮，2026-12-19。** 沿用[上轮](632-partial-mass.md)记号，其中 $`R=gL^2,\ \theta=\sqrt{Q/H}/K`$。对于每个素数与每个 $`h`$，任选左右正交投影，将 $`M_h`$ 换成 $`N_h=D_h M_h D'_h`$。允许其中一侧为恒等。设逐素数

```math
 H^{-1}\sum_h \mathrm{rank}(N_h)\le m .
```

用 $`A_N`$ 表示换核后的模，记 $`\Psi=\sqrt Q/(H^{1/4}K)`$。有

```math
 \boxed{\mathbb E_q A_N^2\ll_\circ
 \sqrt m\,\Psi\left(\frac m{R^2}+\theta\right).} \qquad (1)
```

取 $`m=B^{12.3}`$，两项至多 $`O_\circ(B^{-p-7.5})`$ 与 $`O_\circ(B^{-p-0.09})`$。可逐行任取相应数量的奇异分量，或只对原权作一侧投影后与全核配对。后一种情形用内积把投影移到核上。

## 用余类标记列

对每一允许对 $`(u,v)`$，将第一列按剩余类 $`a\bmod g`$ 分开，

```math
 X_h(k;u,v,a)=\sqrt{g/K}\,{\bf1}_{k\equiv a\bmod g}
 \overline{\beta_{u,k}e_{qu}(-bv/(ghk))}.
```

保留[第 513 轮](513-shift-range.md)的全部单位限制，禁用位置设零。第二列 $`Y_h`$ 用 $`w,v,u,\eta_{v,w}`$ 替换 $`k,u,v,\beta_{u,k}`$，并去掉共轭。于是

```math
 F_h=R^{-1}X_h J_h Y_h^*,\qquad
 J_h=\bigoplus_{u,v}\overline{\gamma_{uvh}D_g(a,a')}.
```

这里 $`D_g`$ 中两频率用余类代入，非单位行列补零。$`J_h`$ 的算子范数至多任意小幂。确实，令 $`V_{t,\xi}=g^{-1/2}\mathcal K_g(t\xi)`$，取单位 $`t`$ 及全部 $`\xi`$。展开局部和，对 $`\xi`$ 正交得到

```math
 (VV^*)_{t,t'}=\frac1g\sum_{r\bmod g}^{*}e_g((t-t')r).
```

这是归一化加法傅里叶矩阵限制到单位行列后的行内积。在展开式中两变量满足 $`t/x=t'/y`$，故可写 $`x=tr,y=t'r`$。所以 $`V`$ 为收缩。每份 $`D_g`$ 只须在两份 $`V`$ 之间插入单位对角，并按 $`a\mapsto b/((qu)^2a)`$ 等置换行。模一直接成立。

## 分开两种格拉姆项

写 $`X_h^*X_h=C_h+E_h`$，第一项只保留同一小模数对。由于每对内余类支撑不交且每类至多 $`O_\circ(K/g)`$ 个点，$`C_h`$ 是算子范数至多任意小幂的对角阵。第二列同样记为 $`C'_h,E'_h`$。令

```math
 e_q^2=H^{-1}\sum_h(\|E_h\|_{\rm HS}^2+\|E'_h\|_{\rm HS}^2).
```

则以上轮的 $`\delta_q`$ 有

```math
 e_q^2\ll_\circ R^2\theta(1+\sqrt{\delta_q}),\qquad
 \mathbb E_q e_q^2\ll_\circ R^2\theta . \qquad (2)
```

在每对内部按 $`a`$ 作酉傅里叶变换，不改变异对块的平方范数。变换后每列缩放为 $`K^{-1/2}`$，只多出 $`e_g(jk)`$。固定两份变换指标，异对内积模平方恰是[第 514 轮](514-scale-window.md)异对证明的单侧短和平方除以 $`K^2`$。列权增加的字符不依赖行与另一分子，限制 $`(h,uv)=1`$ 可在取平方后放宽。该轮按分母对合计后上界为 $`O_\circ(HL^4\theta(1+\sqrt{\delta_q}))`$，再乘 $`g^2`$ 即得。无需把各局部变量假定为独立。

## 投影后的配对

令 $`s_h`$ 是 $`N_h`$ 的奇异值之和，$`f_h=\|N_h\|_{\rm HS}^2`$。由奇异值分解及两倍乘积不超过平方和，

```math
 2 R |\langle F_h,N_h\rangle|\ll_\circ
 \mathrm{tr}((N_h N_h^*)^{1/2}X_h X_h^*)+
 \mathrm{tr}((N_h^* N_h)^{1/2}Y_h Y_h^*).
```

以第一项为例，作极分解 $`X_h=U_h(X_h^*X_h)^{1/2}`$。迹中代入 $`U_h(C_h+E_h)U_h^*`$。对角部分至多 $`O_\circ(s_h)`$，异对部分至多 $`\sqrt{f_h}\|E_h\|_{\rm HS}`$。第二项同理。写 $`f_q=H^{-1}\sum f_h`$，合计有

```math
 A_N^2\ll_\circ f_q(m+e_q^2)/R^2,\qquad
 f_q\ll_\circ \sqrt m\,\Psi . \qquad (3)
```

第一式用 $`s_h\le\sqrt{\mathrm{rank}(N_h)f_h}`$ 和行柯西。第二式用双侧收缩不增加各个奇异值及[第 631 轮](631-dilation-moment.md)的逐素数四次迹。结合 (2) 得 (1)。

中心参数时，整份原权可用的秩上界仍为 $`O(B^{22})`$。下一步只按原权的大奇异值来选投影，保留 (2) 的逐素数波动。

[FrameGramB.lean](../lean/FrameGramB.lean) 的 `B33.bframeg_factor`、`B33.bframeg_fourth`、`B33.bframeg_norm`、`B33.bframeg_mass`、`B33.bframeg_exponents` 核验余类列缩放、二次比较、三项平方、平均秩与指数余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FrameGramB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
