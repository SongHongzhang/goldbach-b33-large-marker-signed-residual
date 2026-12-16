# 移线前删去整条未扭曲项

**第 394 轮，2026-12-17。** 回到[第 390 轮](390-far-gamma.md)的原谱。将两处 $b_j$ 都换成[第 391 轮](391-cubic-twist.md)的非平凡特征和，保留 $u/(u-1)$，记所得为 $\mathcal A^\circ$。则对该轮规定的输入和 $m=i+j$ 有

```math
(L/R_1)^m|\mathcal A-\mathcal A^\circ|
\ll B^{-34.86} QH/X .\qquad (1)
```

这一步在全谱配对中进行。它允许在扭曲级数上移线时从一开始就避开未扭曲部分的极点。没有对[第 392 轮](392-gauss-cube.md)的短级数单独作小量估计。

## 保留非零分数，改变中心相位

偶投影需要删掉的乘数为

```math
\frac u{u-1}1_{u\nmid U}-1
=-\frac{u1_{u\mid U}-1}{u-1}
=-\frac1{u-1}\sum_{c=1}^{u-1}e_u(-cU).
```

这对应[第 377 轮](377-wide-shift.md)的 $a=0$。仍有 $U=n+k$，仍用原来的正平移长度。先拿走外面的 $-1/(u-1)$。令 $Z^0$ 为[第 380 轮](380-shift-gram.md)的单个端点改用这一窗所得向量，权为任意 $\gamma_u$。则

```math
\int |Z^0|^2d\varpi\ll (Q/N)\sum_u|\gamma_u|^2 .\qquad (2)
```

对角仍由分数间隔控制，每个素数有 $u-1$ 个模为一的系数。短元消失，长元命中的分母仍为 $fu,fp$， $f=Mh$。原因是每处分数中心只换单位模系数，精确命中后两个大指标相位都变成零。用[第 353 轮第一行公式](353-fine-weyl.md)在换元前的形式，辅助解仍由两个小指标唯一确定。小指标符号至多改变单位的正负。两个普通和变为

```math
S(0,\pm p\bar f;u),\qquad S(0,\pm u\bar f;p).
```

当 $u\ne p$ 时均为 $-1$。当 $u=p$ 时均为 $u-1$，所以整层此时可达 $f(u-1)^2$。第 380 轮的实积分不变，由该轮分母和支集估计，每对不同素数至多花 $O(\log B/(MQ^2L))$，同一素数至多花 $O(\log B/(ML))$。相对于 (2) 右边，只需比较

```math
\frac{N\log B}{MQL}\left(1+\frac H{Q^2}\right)
\ll B^{176+10.41-74.6997-84.9999-27}\log B
\ll B^{-0.28}.
```

## 在取绝对值前恢复角积分变量

(2) 对任意固定光滑窗及其导数都成立，故[第 381 轮](381-wall-moments.md)的算子迭代给出联合矩上界。由[第 386 轮](386-root-modes.md)的同端插值，带 $\Delta^k$ 的每个零阶次序范数均为 $O(\sqrt{Q/N}\lVert\gamma\rVert_2)$，并允许固定根矩。该证明只用系数绝对和与同端矩的上界，不用异端公式或频率消去。

具体地，将第 390 轮的 $\mathcal M_J$ 还原成[第 389 轮](389-angle-slice.md)的判别式幂和角傅里叶积分，令 $\tau=T+3s$。在 $|s|\le B^{\delta/3}$ 且 $W(T/L)\ne0$ 处，仍有 $\varpi\in\mathcal S_\tau$。把 $(-4x^2)^{2k}$ 换回 $\Delta^{2k}$ 所需的比值有界，远根近似与原 Gamma 系数之比也有界。故在固定 $\tau$ 上按[第 388 轮](388-radial-match.md)式 (1) 分成两个端点，用同端范数和柯西。这里保留移动后的 $W(T/L)$，不要求零相位窗满足原来的符号消去。其余 $s$ 由第 389 轮沿差方向分部的证明任意次幂压低，系数绝对和界仍适用。

于是两端原权时的绝对上界尺度为 $LQH/N$，其中 $L$ 来自 $\tau$ 积分长度。每换入一次所删项， $\gamma_u=-\alpha_u/(u-1)$ 或相应的另一端权，范数多省一个 $Q$。展开差后每项至少换入一次，且必有 $m\le1$。写 $r=\log_B R$，放大后相对于 $QH/X$ 的最大指数至多

```math
27-84.9999-0.07-r+m(27-r)\le-34.8699 .
```

这就给出 (1)。剩余本原部分仍需异端抵消。下一步在完整谱上明确其对偶指标和算术权。

[LocalDual.lean](../lean/LocalDual.lean) 的 `B33.pw_zero`、`B33.pw_same`、`B33.pw_split`、`B33.pw_scale`、`B33.pw_diag`、`B33.pw_budget` 核验零相位窗、同素数界、差的展开、权及两处余量。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/LocalDual.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
