# 平顶窗的中心相位分离四种有限和

**第 369 轮，2026-12-16。** [上轮](368-ratio-probe.md)在整个迹公式中固定了模数比值。现在把一个常数相位放在每个分数中心。这样既能保留平顶，又能控制有限和中的两个符号。以下是纸面归约。

## 两个端点

把平移重新编号为 $U=n+k,V_0=n+l$，仍取 $|k|,|l|\le K$。沿用[第 360 轮](360-character-window.md)的 $X,K$ 与两组不交素数。取光滑偶窗 $\psi$，支集在 $(-1,1)$，零附近恒为一。对 $a=\pm1$ 置

```math
\begin{aligned}
C_u^a(x)&=\sum_{y=1}^{u-1} e((a-1)ny/u)\,\psi_X(x-y/u),\\[2pt]
b_u^a(k)&=\frac{\widehat\psi(k/X)}X
\left(u1_{u\mid k-(a-1)n}-1\right).
\end{aligned}
```

$\psi_X$ 是 $\psi(Xx)$ 的周期化， $e(x)=\exp(2\pi i x)$。第二行即第一行的傅里叶系数。另一端用 $p,b,l$。中心相位的绝对值为一。各窗仍不相交，故每类带原权或单位模扭曲的向量平方范数仍为 $O(QH/X)$。这也适用于半和与半差。

固定 $u,p$，令 $\mathcal A_m^{a,b}$ 为上轮 $\mathcal A_m$ 乘 $b_u^a(k)b_p^b(l)$ 再对截断平移求和。以下可用固定测试函数，或支集在 $[B^{-0.1},B^{40}]^2$ 内、各固定阶对数导数一致有界的测试函数族。 $B=n^{1/176}$。上轮仍先固定 $n$ 再取极限。

## 为什么可以删除系数里的平移

写 $f=Mh$， $D_1=fu,D_2=fp$。令

```math
U_\circ=\frac{nu}{fp^2},\qquad V_\circ=\frac{np}{fu^2}.
```

系数自变量是 $U_\circ(1+l/n),V_\circ(1+k/n)$。支集界给出 $hu,hp\ll B^{0.2}n/M < B^{102}$，对整个泰勒线段也成立。按[细分层公式](https://arxiv.org/pdf/2001.01936#page=21)，层 $Mj$（此处 $j\mid h$ 为临时层号）的大指标坐标 $x,z$ 的既约分母是 $hu/j,hp/j$。由[第 365 轮](365-weyl-sign.md)的记号，平移给出 $e(tkx+slz)$。故还原时用 $C_u^a(tx),C_p^b(sz)$。

每个 $tx$ 与所有 $y/u$ 同属间距 $1/(hu)$ 的网格。 $1/X$ 比间距小，因此每个点都在平台内或支集外，另一端同理。两端所有正阶导数都为零。零阶要有贡献必须 $j=h$，因为命中时既约分母分别为 $u,p$。

这里还需保证能把泰勒展开做得足够长。对 $m\le2$，驻点系数只取[二次相位坐标](366-twisted-kernel.md)下至多四阶导数。在原点，测试函数的第二组自变量为 $V/(v_0d),U/(u_0d)$，其中 $U,V$ 暂指两个自变量， $d=\sqrt{1+w^2}$。故在有贡献处 $u_0,v_0,d,U,V$ 及其倒数均有固定幂界， $w$ 的积分长度也只有固定幂。原振荡相位在原点为零。取完横向导数以后，只剩有限个外部幂因子、关于 $w,d$ 的有理式及测试函数导数。具体地，逆变换的有限阶导数只用 $w,d,1/d$ 的多项式，原分母在零点均为 $d^2$。再对 $U,V$ 作对数微分只改变常数或测试函数导数阶数，**幂界的次数不随微分阶数增加**。

因此把系数展开至总次数 $N-1$，余项合计为 $O_N(B^C(K/n)^N)$， $C$ 与 $N$ 无关。所有有限和长度、层数、平移数和权均已用固定幂粗界。 $K/n\le B^{-0.02}$。对每个多项式项延拓平移到全体整数， $K/X\gg B^{0.05}$ 和快速衰减使带任意固定幂的尾部可忽略。正次幂即窗的正阶导数乘常数，全部消失。先定所需误差再选 $N$，总误差可达任意固定负幂。

## 对完整公式作投影

在留下的层， $h\ll B^{17}$， $(up,f)=1$。中心相位乘原相位变成

```math
e(tnx+snz)e((a-1)ntx+(b-1)nsz)=e(atnx+bsnz).
```

记 $S_{s,t}^{*}=f\sqrt{up} \mathcal K_u(tnp/f)\mathcal K_p(snu/f)$，见[第 353 轮](353-fine-weyl.md)。对任意固定 $A>0$，

```math
\mathcal A_m^{a,b}=
\sum_h\frac{1}{f^2up}\sum_{s,t=\pm1}
c_{m;s,t}(U_\circ,V_\circ) S_{bs,at}^{*}+O_A(B^{-A}).
```

令 $\chi(s,t)$ 依次为 $1,s,t,st$。对左侧取 $\frac14\sum_{a,b}\chi(b,a)\mathcal A_m^{a,b}$。在右侧重编号后，每个 $h$ 的分子成为

```math
\boxed{\left(\frac14\sum_{s,t}\chi(s,t)c_{m;s,t}\right)
\left(\sum_{s,t}\chi(s,t)S_{s,t}^{*}\right).}
```

由[第 366 轮](366-twisted-kernel.md)和[第 367 轮](367-sign-product.md)，依次取 $m=0,1,1,2$ 时，第一括号分别为

```math
C_0,\qquad 4\pi^2 i U_\circ C_0,\qquad
-4\pi^2 i V_\circ C_0,\qquad (2\pi)^4 T.
```

例如最后一项用两端半差窗，二阶其余系数自动消去。这个操作改变了有限和，故不受固定测试函数全域共同首项消去的限制。若能把四种权调成同一个目标权，则用 $(1+\sigma s)(1-\sigma t)/4$ 即可取出所需的一项。还须合成这些实权并控制相应的谱平均。下一步检验沿射线的两个积分反演。

[SignWindow.lean](../lean/SignWindow.lean) 的 `B33.sw_grid`、`B33.sw_layer`、`B33.sw_phase`、`B33.sw_shift`、`B33.sw_four`、`B33.sw_project`、`B33.sw_single`、`B33.sw_gaps` 核验网格、层号、两处相位、傅里叶平移、四项重排、符号恢复、一次系数和指数间隙。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SignWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
