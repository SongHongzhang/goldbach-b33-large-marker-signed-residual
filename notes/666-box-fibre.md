# 两侧卷积后的复平方与原频率的乘积比

**第 666 轮，2026-12-19。** [第 665 轮](665-orbit-mellin.md)在特征群上变换。现在先在矩阵两侧合并盒权。合计全部特征商后，回到原频率中两个对边乘积的比值。中心尺度下，每行可任意指定 $`\lfloor B^{52}\rfloor`$ 个这样的比值移出。它们是域元素，与前面筛选的特征商不同。

## 两侧相同的和

沿用[第 663 轮](663-phase-loop.md)。不加任何筛选，固定 $`t=\alpha^2/h^2`$。对任意实盒权 $`a`$ 及其变换 $`W`$，记

```math
 c_\xi(p)=\sum_{kw=p}a(k)a(w)\xi(w),\qquad
 J_\xi(Y)=\sum_A G(A/Y)W(A)W(A/\xi)A(t).
```

在固定 $`\xi=Y/Z`$ 的和里，第二行积 $`B'`$ 换成 $`\xi B'`$。总积的取值带出 $`\bar\xi(t)`$，余下两侧相同。故[第 662 轮](662-two-box-truncation.md)的四次式为

```math
 V_h(a)=\frac{q^2}{N^4}\sum_\xi\bar\xi(t)
 \sum_Y G(Y)G(Y/\xi)J_\xi(Y)^2.
```

这里是复平方。因 $`W(A)W(A/\xi)=\sum_p c_\xi(p)\bar A(p)`$，由核反演，

```math
 J_\xi(Y)=\frac N{\sqrt q}\sum_p c_\xi(p)\mathcal K_q(t/p)Y(t/p).
```

用上轮的四阶扭曲得到

```math
 V_h(a)=\frac q{N^2}\sum_{\xi,p,p'}\bar\xi(t)c_\xi(p)c_\xi(p')
 \mathcal K_q(t/p)\mathcal K_q(t/p') C_\xi(t^2/(pp')).
```

展开 $`p=kw,p'=k'v`$。对 $`\xi`$ 正交，上轮 $`C_\xi`$ 的第二个公式中只留 $`z=t/(wv)`$。另一实核的自变量是 $`t/(kk')`$，常数恰消去。交换 $`k',v`$ 的名字，四个分母变成 $`kw,k'v,kv,k'w`$。这一重排可带任意只依赖 $`p,p'`$ 的筛。对[第 663 轮](663-phase-loop.md)同样的六个素数和实验截断盒，遍历 94 个非零 $`t`$，两式与直接四核和的偏差除以一与直接值模长的较大者，均小于 $`3\cdot10^{-14}`$。

## 原盒上的独立充分条件

现在取覆盖两盒的同一原指示 $`f`$，直接使用实际行。允许频率范围放大任意小幂，仍有 $`K_0^2=o(q)`$。设

```math
 s_1=\frac{kw}{k'v},\quad s_2=\frac{kv}{k'w},\qquad
 M_0=\frac{Q^2}{HK} B^{-27}.
```

逐素数逐行各选两批非零元，每批大小至多 $`M_0`$。在 $`V_h(f)`$ 中只留两个比值各自避开所选集合的项，记作 $`V_h^\circ`$。则有纸面归约

```math
 \boxed{\mathbb E_q\sum_{h\ {\rm actual}} V_h^\circ
 \ll_\circ Q K^3 B^{-27}
 \quad\Longrightarrow\quad
 \mathbb E_q A_{\rm orig}^2\ll_\circ B^{-p-0.10}.} \qquad (1)
```

此处右侧的 $`p`$ 为[第 513 轮](513-shift-range.md)的指数。左侧未证。此条件从原盒直接推出局部结论，不把截断余项估计用于被筛选的四次式，也不叠加第 664 轮的商对限制。

对角 $`kw=k'v`$ 可提升为整数等式，约数界只给 $`O_\circ(K^2)`$ 个位置。任意比值的合计可用八矩。令 $`n(s)`$ 计 $`s_1=s`$ 的个数，$`m=\sum f`$。由帕塞瓦尔及第 662 轮的 $`D_q`$，

```math
 \sum_s |n(s)-m^4/N|^2
 =N^{-1}\sum_{\chi\ne1}|\widehat f(\chi)|^8\ll D_q K^4 .
```

$`s_2`$ 有同一分布。每个核的模长至多二。按绝对值合计两批的并集，利用 $`\mathbb E_q D_q\ll_\circ1`$，代价至多

```math
 O_\circ\left(H M_0 K^4/Q+H\sqrt{M_0}K^2\right)
 \ll_\circ QK^3 B^{-27}.
```

第二项与预算之比的平方为 $`HB^{27}/K^3`$，在全窗小于一。这里素数平均在原尺度上使用，未截断原盒，无需用 $`D_q^{-1}`$ 修复截断损失。

加回两批后，对原盒非负四次迹用[第 638 轮](638-packed-rows.md)的小分母合计及[第 662 轮末节](662-two-box-truncation.md)的子矩阵比较。对素数再用柯西，得到

```math
 \mathbb E_q A_{\rm orig}^2\ll_\circ
 K^{-1}+H^{-1}+\frac{\sqrt{QK^3 B^{-27}}}{L\sqrt{HK^4}}.
```

按[第 658 轮](658-rectangle-modulation.md)的全窗指数即得 (1)。下一步将任意集合换成乘法群的循环区间，检查两个比值的共同扭曲能否用一个非负平方控制。

[BoxFibreB.lean](../lean/BoxFibreB.lean) 的 `B33.bboxfibre_square`、`B33.bboxfibre_pair`、`B33.bboxfibre_phase`、`B33.bboxfibre_cost`、`B33.bboxfibre_window` 核验第二侧换元、复平方合并、核自变量、计数代价与全窗指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BoxFibreB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
