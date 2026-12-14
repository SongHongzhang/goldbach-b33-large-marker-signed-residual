# 真实素数对在全部短商子区间上的共同例外集

**第 34 轮，2026-12-14。** [上轮](033-matched-rows.md)构造的矩阵可以在每个偶数上产生负偏差。对于真实素数，同一段上的各个方程用的是同一批素数。利用这一点，可以同时估计所有商区间和除数截点。下面的例外集仍不能排空。

## 允许的权

取大整数 $N$， $L=\log(2N)$， $B_*=\lfloor(2N)^{1/3}\rfloor$。预先固定两组复系数 $\alpha_{a,d},\gamma_{b,j}$，对 $d\mid a,j\mid b$ 分别有

```math
|\alpha_{a,d}|\le \tau(a)^K,\qquad |\gamma_{b,j}|\le\tau(b)^K .
```

固定 $K\ge0$。设 $a,b\le B_*$，左侧只取 $a\ge N^{0.06}$，右侧允许 $b=1$。用任意四个区间定义

```math
u_a=\mathbf1_{a\in I}\sum_{d\mid a,\ d\in D}\alpha_{a,d},\qquad
v_b=\mathbf1_{b\in J}\sum_{j\mid b,\ j\in H}\gamma_{b,j}.
```

用[第 31 轮](031-local-model.md)的 $T,S,E$，显式写出对 $n$ 的依赖。对任意固定 $A>0$，除去 $[N,2N]$ 内至多 $O_{A,K}(NL^{-A})$ 个整数，其余整数同时满足

```math
\sup_{I,D,J,H}
\left|\sum_{a,b}u_a v_b E(a,b;n)\right|\le N L^{-A},
\qquad
E(a,b;n)=T(a,b;n)-\frac{nS(a,b;n)}{ab}.
\qquad (1)
```

例外集可以依赖预先指定的系数。区间可以逐个 $n$ 选择。特别地，取两组系数为相应除数的莫比乌斯函数，便包含随 $n$ 变化的 $U$、 $B$，以及第 31 轮两条边和内部各自的偏差。普通素数对 $a=b=1$ 不在本估计范围内。

## 先统一处理小分母

记 $e(t)=\exp(2\pi i t)$，用

```math
P_u(\theta)=\sum_a u_a\sum_{\substack{ap\le2N\\p\ {\rm prime}}}(\log p)e(ap\theta)
```

及右侧的 $P_v$。它们乘积的第 $n$ 个傅里叶系数就是加权的真实素数对和。令 $R=L^F$， $F$ 稍后选定。在圆周上取互不相交的弧 $\theta=c/r+\beta$， $(c,r)=1$， $r\le R$， $|\beta|\le R/N$。沿用第 31 轮的 $h_r(a)=c_r(a)/\varphi(r)$。令

```math
V(\beta)=\int_0^{2N}e(x\beta)\,dx,\qquad
M_u(r)=\sum_a\frac{u_a}{a}h_r(a).
```

对任意 $G>0$，弧上一致有

```math
P_u(c/r+\beta)=V(\beta) M_u(r)+O_{G,F,K}(NL^{-G}).
\qquad (2)
```

事实上，按[第 13 轮式 (2)](013-both-signs.md)证明中的小模素数估计展开单位类上的 $e(cap/r)$。主系数是单位平均 $h_r(a)$，这里允许 $(a,r)>1$。对 $p$ 的前缀，低于 $N^{1/3}$ 的部分可平凡估计，高于此点时可取任意对数节省，因为 $r\le L^F$。乘以 $e(ap\beta)$ 分部求和至多损失 $O(1+R)$。对 $a$ 合计只需 $\sum_{a\le B_*}\tau(a)^{K+1}/a\ll_K L^{O_K(1)}$，见[第 8 轮](008-one-small-modulus.md)。右侧同理。

对所有 $r$ 都有

```math
\sum_a\frac{|u_a h_r(a)|}{a}\ll_K L^C\frac{\tau(r)^C}r
\qquad (3)
```

其中 $C=C(K)$ 可增大。用第 31 轮式 (3) 展开分子，令 $a=ej$，应用 $\tau(ej)\le\tau(e)\tau(j)$ 即可。由 (2)，弧上乘积的系数等于

```math
\sum_{r\le R} c_r(n)M_u(r)M_v(r)
\int_{-R/N}^{R/N}V(\beta)^2e(-n\beta)\,d\beta
+O(NL^{-2A-2}),
```

其中 $G$ 在 $F$ 之后选定，总弧长 $O(R^3/N)$。将积分延至实轴，得到 $n$，单个积分误差 $\ll N/R$。把级数补全后恰好给出 (1) 的比较项。两处延长的误差按 (3) 被与区间选择无关的量控制，其在 $[N,2N]$ 上的绝对和至多为

```math
\ll_K N^2 L^{2C}
\left(\frac1R\sum_{r\le R}\frac{\tau(r)^{2C+1}}{r^2}
+\sum_{r>R}\frac{\tau(r)^{2C+1}}{r^2}\right)
\ll_K N^2 L^{2C}R^{-1/2}.
\qquad (4)
```

这里用 $\sum_{n\le2N}|c_r(n)|\le 2N\tau(r)$ 和标准约数界。于是没有对不同主弧近似逐一取例外集的损失。

## 弧外先对分块合计平方

将每个坐标补零至同一二次幂，按反复对半划分得到各层。固定四个坐标的层数。用 $i$ 标记左边两个坐标的分块对，用 $j$ 标记右边的分块对。对应系数为 $u_{i,a},v_{j,b}$。每个除数在本层只出现一次，故

```math
\sum_i|u_{i,a}|\le\tau(a)^{K+1},\qquad
\sum_j|v_{j,b}|\le\tau(b)^{K+1}.
```

设 $\Omega$ 是弧外部分。关键是把每块的上确界平方加起来仍有

```math
\sum_i\sup_{\theta\in\Omega}|P_{u_i}(\theta)|^2\ll_K N^2L^{C'}/R .
\qquad (5)
```

确实，先去掉 $ap\le N^{0.9}$ 的部分，所有 $i$ 的绝对质量合计 $\ll_K N^{0.9}L^{O_K(1)}$。其余固定 $X < a\le2X$，置 $Y=N/X$。即使 $p$ 没有另作倍比分块，也有 $p\le 2Y$。对 $a$ 作柯西，第一因子为 $\sum_{X < a\le2X}|u_{i,a}|^2$。第二因子放宽到整个块，固定 $p,p'$ 后由 $N^{0.9}< ap,ap'\le2N$ 截出的 $a$ 为一个区间。由几何和，第二因子至多为常数乘

```math
YL^2\left(X+\sum_{1\le h\le 2Y}\min(X,\Vert h\theta\Vert^{-1})\right)
\ll XY^2L^3(1/Y+1/X+1/r+r/N).
```

这里取 Dirichlet 逼近的分母 $R < r\le N/R$，按[第 13 轮](013-both-signs.md)的间距估计。因 $X\gg N^{0.06},Y\gg N^{2/3}$，括号为 $O(1/R)$。此界对每块单独选择的相位也有效。现在才对 $i$ 求和，第一因子合计 $\ll_K XL^{O_K(1)}$。合并 $O(L)$ 个倍比块即证 (5)。

对右边只需

```math
\sum_j\int_0^1 |P_{v_j}|^2\ll_K NL^{C'}.
```

由正交性，在频率 $m$ 先把所有块的系数模长相加，上界为 $L\sum_{b\mid m}\tau(b)^{K+1}\le L\tau(m)^{K+2}$。再平方求和即可。这里 $C'$ 只依赖 $K$。

## 恢复所有移动区间

令 $Z_{ij}(n)$ 为 $\mathbf1_\Omega P_{u_i}P_{v_j}$ 的第 $n$ 个傅里叶系数。由 Bessel 不等式与 (5)，

```math
\sum_n\sum_{i,j}|Z_{ij}(n)|^2
\le\left(\sum_i\sup_{\Omega}|P_{u_i}|^2\right)
\left(\sum_j\int_0^1|P_{v_j}|^2\right)
\ll_K N^3 L^{2C'}/R .
```

任意区间可按极大的二进制子区间拆分，每层至多两块，因为相邻两兄弟若都被包含就应合并。每个四维矩形因此由 $O(L^4)$ 块组成，所有层数组合也只有 $O(L^4)$ 种。对选中块用柯西，再对全部层数求和，弧外系数的上确界平方和至多为 $O_K(N^3 L^{2C'+8}/R)$。结合 (4) 的一次矩，先取 $F>10(A+C+C'+3)$，再取充分大的 $G$，即得 (1)。

## 两种应用

- 对第 31 轮内部或任一条边再截任意商子区间，真实带符号和与其比较项的差在共同例外集外任意次对数小。由该轮式 (7)，这些区域的比较项本身也任意次对数小。
- 对[第 32 轮](032-recursive-signs.md)的各对符号族，固定系数为 $d=1,j=1$ 处相应的集合指示，其余为零。合并四个例外集，便知几乎所有偶数上，内部的实际正部和负部绝对量均 $\gg n\mathfrak S(n)L^{2\eta}$。它们需要互相抵消。这里没有给出每个偶数上的分布保证。

## 严格核验范围

[BoxEnergy.lean](../lean/BoxEnergy.lean) 中 `B33.partition_energy`、`B33.shared_inner`、`B33.box_bessel` 核验固定层的系数平方界、共享第二因子时的柯西估计及合计各块的有限不等式。恢复区间也可用[第 14 轮](014-moving-cutoffs.md)的 `B33.selected_bessel`。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BoxEnergy.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍是纸面推导。
