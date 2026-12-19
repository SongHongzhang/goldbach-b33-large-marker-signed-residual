# 双频率矩阵在原权列空间中的平方质量

**第 632 轮，2026-12-19。** 沿用[第 631 轮](631-dilation-moment.md)的归一化矩阵 $`M_h`$ 和参数。令 $`R=gL^2,\ \theta=\sqrt{Q/H}/K`$。用[第 517 轮](517-integer-row.md)的实际小模数和定义

```math
 F_h(k,w)=\overline{P_q(h,k,w)}/(K L^2).
```

采用内积 $`\langle F,M\rangle=\sum\overline F M`$，于是[第 514 轮](514-scale-window.md)的 $`A`$ 为 $`H^{-1}\sum_h\langle F_h,M_h\rangle`$ 的模。每个小模数对和[第 513 轮](513-shift-range.md)的每个局部变量只给一个外积，所以 $`\mathrm{rank} F_h\ll R`$。

## 允许选择依赖所有原权

逐素数、逐行取正交投影 $`D_h`$，令

```math
 f_q=H^{-1}\sum_h\|D_h M_h\|_{\rm HS}^2,\qquad
 A_D=\left|H^{-1}\sum_h\langle F_h,D_h M_h\rangle\right|.
```

写 $`\mathbb E_q`$ 为素数和除以 $`Q`$。由二阶和界 $`f_q\ll_\circ 1`$。有

```math
 \boxed{\mathbb E_q A_D^2\ll_\circ
 (R^{-1}+\theta)\mathbb E_q f_q+
 H^{-1/2}(\mathbb E_q f_q)^{1/2}.} \qquad (1)
```

特别地，取 $`D_h`$ 为 $`F_h`$ 列空间上的投影，有 $`A_D=A`$。这时只需 $`\mathbb E_q f_q\ll_\circ B^{-5.1}`$，右侧就达 $`O_\circ(B^{-p-0.07})`$。较强的充分条件是把投影质量换成前 $`O(R)`$ 个奇异值的平方和。也可在右边再投影到 $`F_h^*`$ 的列空间，仍保持配对。

为证明 (1)，令 $`\delta_q`$ 计整个有符号短盒上四个倒数两两相加模 $`q`$ 相等但有理不等的组数，再除以 $`K^2`$。清分母后，非零整数只有约数级个可用素因子，故 $`\mathbb E_q\delta_q\ll_\circ K^2/Q`$。第 514 轮每个完整模数 $`m`$ 都含 $`q`$，因而其倒数能量至多 $`O_\circ(K^2(1+\delta_q))`$，包括有理等式。保留该轮最后一次素数平均以前的界，得

```math
 a_q=H^{-1}\sum_h\|F_h\|_{\rm HS}^2
 \ll_\circ R^{-1}+\theta(1+\sqrt{\delta_q}).
```

逐素数柯西给 $`A_D^2\le a_q f_q`$。最后一项用 $`f_q^2\ll_\circ f_q`$ 和 $`\theta K/\sqrt Q=H^{-1/2}`$ 即得 (1)。这里必须处理两因子的相关性。

## 总秩上限

若逐素数有 $`\sum_h\mathrm{rank}D_h\le Hr`$，投影和迹柯西给

```math
 f_q\le\sqrt{r}\left(H^{-1}\sum_h\|M_h\|_4^4\right)^{1/2}
 \ll_\circ \sqrt r\,\sqrt Q/(H^{1/4}K).
```

此界逐素数一致，故可直接乘 $`\mathbb E_q a_q`$，不需要 (1) 的第二项。取 $`r=B^{10}`$，得到 $`\mathbb E_q A_D^2\ll_\circ B^{-p-0.23}`$。同理适用于右投影。矩阵 $`F_h`$ 的秩上界在中心是 $`O(B^{22})`$，仍有缺口。

## 双坐标柯西的限制

满盒下，[上轮](631-dilation-moment.md)的两个因子即使删掉 $`x=y`$，仍有

```math
 \sum_{x\ne y}T(x,y)^2\gg HK^2,\qquad
 \sum_{x\ne y}|C(x,y)|^4\gg q^2K^2.
```

第一式因命中数为整数。第二式先展开 $`\sum |C|^2`$，每对列给实数的平方，仅保留同列，由[第 630 轮](630-kernel-isometry.md)的核平方总和得下界 $`\gg Kq^2`$。删去对角至多损失 $`O(qK^2)`$。再用柯西即得下界。所以上轮两侧范数的指数都已达到，若要继续改善必须利用联合信息或改变估计。

还可核对满盒的总质量。令 $`m(x)`$ 计 $`h^2k=x`$，则 $`m(x)\ll K`$，$`\sum m^2\ll HK^2`$。第 630 轮的乘法变换界给出

```math
 \sum_x\left|\sum_w (|\mathcal K_q(c_0/(xw))|^2-1)\right|^2
 \ll q K
```

（只取单位坐标）。故核平方合计与项数的相对误差至多 $`O_\circ(\sqrt{Q/(HK)})`$，其中 $`x-d-\kappa<-0.89`$，此处 $`x`$ 恢复表示参数指数。中心满盒中平均秩 $`B^{10}`$ 的投影只能回收趋零的比例。下一步用实际列向量之间的内积代替单纯的秩上限。

[PartialMassB.lean](../lean/PartialMassB.lean) 的 `B33.bpartm_loss`、`B33.bpartm_weight`、`B33.bpartm_ratio`、`B33.bpartm_full`、`B33.bpartm_low` 核验逐素数误差的平均、加权平方比较、总质量误差与两组指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PartialMassB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
