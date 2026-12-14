# 标记可以换成两个素数的乘积

**第 70 轮，2026-12-14。** [第 69 轮](069-twin-marker.md)留下的两个自由因子各有一个大素因子，其余部分可以与 $\mu_2$ 作完整卷积。精确说，这是在加权和中作替换，误差用第 69 轮的第二类估计控制。下面先给中心化的版本。

## 可以只换一侧

沿用第 69 轮的 $\Omega,\sigma,b,t,R,L$ 与式 (2) 的 $E(x,s)$。令 $\mathbf1_{\mathbb P}$ 为素数指示，记

```math
P(m)=\mathbf1_{\mathbb P}(m)\log m,\qquad
S_t(m)=\frac{\log m}2
\sum_{\substack{uv=m\\u,v>n^t}}\mathbf1_{\mathbb P}(u)\mathbf1_{\mathbb P}(v).
```

右式计有序对，两个素数相等时只计一次。任取支于 $d,j\le U$ 的除数权 $A(d),B(j)$ 和对侧标记权 $C(p)$，各受对应整数的约数函数与 $L$ 的固定次幂控制。对某个 $\delta>0$，有纸面估计

```math
\sum_{(p,q)\in\Omega}\sum_{d,j}
C(p) A(d) B(j) \big(P(q)+S_t(q)\big) E(pd,qj)
\ll n^{1-\delta}.
\qquad (1)
```

这里 $\eta$ 取充分小的正常数，对侧标记可取合数。交换左右同样成立。若 $A,B$ 分别取第 69 轮的 $f$，密度的合计有任意对数节省。设 $Q$ 和 $Z_{pq}$ 如该轮， $B_0=\lfloor n^{1/3}\rfloor$，则对任意固定 $J>0$，

```math
\sum_{\substack{(p,q)\in\Omega\\p,q\ {\rm prime}}} Z_{pq}
=\sum_{(p,q)\in\Omega} S_t(p)S_t(q)
\sum_{\substack{ph+qk=n\\h,k>B_0}} Q(h)Q(k)
+O_J(n L^{-J}).
\qquad (2)
```

只换一侧时前面有负号，另一侧保留 $P$。这是同一个相关的两种等价表示。两式均未确定它的符号。

## 找到第一个过界的素因子

在 (1) 内，按第 69 轮将 $P(q)$ 换成 $-(\log q)D_t(q)/2$。该轮对计数减密度的所有删项均节省固定幂次，使用 $f$ 的特殊性质只在消去完整密度时需要，此处一直保留 $E$。写 $q=cuv$， $u,v>n^t$。

从小到大排列 $u$ 的所有素因子，计入重数。在乘积第一次达到 $n^b$ 处取素数 $r$，令 $a$ 是它之前的乘积， $w$ 是之后的乘积。等价地，

```math
u=arw,\qquad a < n^b\le ar,\qquad
P^+(a)\le r\le P^-(w).
```

约定 $P^+(1)=1,\ P^-(1)=+\infty$。即使 $r$ 在两侧又出现，这个切分仍唯一。分三种情况。

1. 若 $ar\le n^t$，取 $ar$ 作第 69 轮式 (3) 第一段的子积。
2. 若 $ar>n^t$ 且 $r\le n^t$，则 $r>n^{t-b}>n^b$，取 $r$ 作该子积。
3. 余下 $r>n^t$，此时 $w=1$，因为 $w>1$ 会使 $u\ge r^2>n^{2t}$，而 $u < n^{\sigma-t}$。

前两种对中心化和的贡献均省固定幂次。为检查第二类估计的适用性，先按以上顺序写出互不重叠的区域。两个素因子比较分别只涉及 $P^+(a),r$ 及 $r,P^-(w)$，按[第 60 轮](060-swap-means.md)在整数间隙分离， $w=1$ 时省略后一项。其余约束都是固定个数的乘积区间。合并到内外两组的表示数为约数级， $\log q$ 可按乘积分拆。分配 $j$ 后仍满足第 69 轮式 (4)。对 $v$ 再做一次，先前保留的 $r>n^t$ 及相应短变量都可放在原权内。该证明也适用于交换两侧之后的合数标记。

## 全部短变量相消

令 $\pi_t(m)=\mathbf1_{\mathbb P}(m)\mathbf1_{m>n^t}$， $\star$ 为狄利克雷卷积。固定两个留下的素数 $r,s>n^t$ 后，余下的三个乘数满足

```math
q=caa'rs,\qquad caa' < n^{\sigma-2t} < n^b.
```

反过来任一这样的分解都有 $a,a' < n^b$，所以 $r,s$ 是相应有序素因子列的首次过界者，且 $ar,a's>n^t$。没有遗漏任何短除数。短因子求和时被乘的 $E(pd,qj)$、区域和 $\log q$ 全都只看 $q$ 的值。因此第 69 轮的 $D_t$ 留下的部分在上述范围内恰等于

```math
\mu_2\star(\mathbf1\star\pi_t)\star(\mathbf1\star\pi_t)
=\pi_t\star\pi_t.
```

这证明 (1)。将 (1) 用于两侧，按第 69 轮消去完整密度并恢复商下截点，即得 (2)。也可直接用于[第 67 轮](067-double-tail.md)的两侧大素因子限制，先把两条除数指数在 $0.0614$ 两侧切段，便有独立除数权。这时仍须保留密度，且换向后的公因子是 $(pd,qj)$。

## 核验范围

[PrimeCrossing.lean](../lean/PrimeCrossing.lean) 的 `B33.crossing_exists` 和 `B33.crossing_unique` 检查整数列表首次过界的存在唯一性，`B33.prime_crossing` 检查三种指数分支，`B33.remove_short` 在实值算术函数上核验短卷积消去。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimeCrossing.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。(1) 的解析估计及 (2) 未形式化，完整冻结题未证。
