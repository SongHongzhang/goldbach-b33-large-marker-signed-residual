# 从完整同余计数得到没有互素限制的频率

**第 176 轮，2026-12-16。** 回到[第 170 轮](170-full-center.md)减去密度的那一步。直接对同余类作有限傅里叶展开，频率可遍历区间内全部正整数。再用[上一轮](175-smooth-window.md)两种内组的估计，可以给右侧短因子加一个随位置移动的下端。以下只处理较远区 $S_1$ 的单素数左列，保留 $S_0$ 和其他区域。

## 整数计数上的新限制

用[第 164 轮](164-signed-endpoint.md)的 $M_P-N_P$ 和[第 159 轮](159-projected-bands.md)合并版两条带。写 $q=rR$， $p,r,V,W$ 为素数。这里 $a,b$ 回到短莫比乌斯除数的含义。记 $L=\log n$， $T=\exp((\log L)^2)$， $[z]=\log_n z$， $S=[R]$，并记

```math
\begin{aligned}
h&=[pq]-7/8,\quad d=1/16-[V],\quad e=1/16-[W],\quad m=\max(d,e),\\  \sigma&=d+e+m,\quad B=[b],\quad t=d+e-B,\quad 0\le B\le e .
\end{aligned}
```

沿用上一轮的短组参数 $u$ 和长组指数 $U_1$。

| 带 | $u$ | $U_1=u+1/16-\sigma$ |
| --- | --- | --- |
| $X$ | $S+1/16+m$ | $S+1/8-d-e$ |
| $Y$ | $S+d+e$ | $S+1/16-m$ |

对任意固定 $0 < \eta < 0.00001$，在 $M_P,N_P$ 中同时加上

```math
\boxed{\displaystyle
u\le h+\eta,\qquad B\ge 1-h-3U_1+d+e-2\eta .}
\qquad (1)
```

则 $S_1=M_P-N_P+o(n)$ 仍成立。保留原粗数左商、 $V\le U/T$、符号 $c_q\mu(b)$ 及标记对数。新下端可能大于零。两个计数必须一起改动，单独的基准不再直接使用第 164 轮的积分。

例如取 $[p]=0.5755,[q]=0.5095,d=e=0.001,S=0.1406$，余因子为单枚 $X$。有 $h=0.21$， $u=0.2041$， $U_1=0.2636$。第 159 轮的合并版下端为 $0.1406$，该点正好在开区间边界。把 $S$ 增至 $0.1407$，便进入该带，且 (1) 要求 $B\ge0.0009-2\eta$。这是长度算例。

## 先在同余类上去掉零频

取上述任意一组附加比较或其补集。这些比较不看左商。按[第 161 轮](161-short-modulus.md)在长短差上将左粗数指示换成 $C_T$，写出 $a\le T$ 的和。按第 170 轮可要求 $pVqW$ 平方自由。取

```math
s=apV,\quad s'=bqW,\quad g=(a,b)=(s,s').
```

把 $N_P-M_P$ 的系数写为 $(\log p)(\log q)c_q\mu(a)\mu(b)$。短支在原权合计后可改为完整密度 $ng\mathbf1_{g\mid n}/(ss')$，误差为 $o(n)$。完整支在 $g\nmid n$ 时为空。余下置

```math
x=s/g,\qquad y=s'/g,\qquad z=n/g,\qquad M=xy,\qquad H=M/z .
```

令原左加数为 $g i$，则 $0 < i < z$ 且 $i\equiv x\bar x z\bmod M$，其中 $\bar x$ 取模 $y$。密度恰为 $z/M$。

可先加 $(s,n),(s',n)\le B_0=\exp(L^{1/2})$。以左侧为例，固定 $s$ 后实际计数按 $s$ 的倍数及另一侧约数界至多为 $n^{1+o(1)}/s$，但这里需要对数精度。为此先将所有 $(s,n)>B_0$ 的整除指示按 $l\mid n,l>B_0$ 放大。对每个左加数 $v$，两侧连权至多为

```math
\ll L^2\tau(v)\tau(n-v)\sum_{\substack{l\mid n\\l>B_0}}\mathbf1_{l\mid v}.
```

每个 $s,s'$ 的表示数有界。末和至多为 $\tau(v)$，对 $v$ 的一次和至多为 $n\sum_{l\mid n,l>B_0}1/l$。按[第 173 轮](173-short-sines.md)用两个平方根和约数矩即可。密度用 $g\le T$ 后同样的尾和乘 $nTL^{O(1)}$，仍省任意次对数。另一侧对称。

按[第 172 轮](172-endpoint-sines.md)在 $i$ 上用半权平移和 $j=\lceil L\rceil$ 次独立平移，后者各在 $[-b_z,b_z]$ 上均匀取整数， $b_z=\lfloor z/L^{100}\rfloor$。记单次后者的特征函数为 $\Phi_z$，采用 $e(v)=\exp(2\pi\mathrm i v)$。原左加数只在长度 $O(nL^{-99})$ 的两个端段改变权，偏移后仍以完整的 $s,s'$ 作整除检测。对非例外点用上述两侧的约数矩。原加数为零或 $n$ 时，另一侧的模数须整除 $n$，已被公因子限制排除。

对模 $M$ 的同余指示按全部剩余类展开。零频给出 $z/M$，其余按正负配对。于是计数减密度可替为

```math
\sum_{1\le k\le H L^{102}}
\frac{\Phi_z(k/M)^j}{\pi k}
\left(\sin\frac{2\pi zk\bar y}{x}+\sin\frac{2\pi zk\bar x}{y}\right).
\qquad (2)
```

这里没有 $(k,M)=1$。若 $M$ 为偶数，半周期项由半权平移消去。截频和余切近似按第 172 轮， $z\ge n/T$，且 $1/M=g^2/(ss')$，故余切近似的总误差至多 $T^2 n^{0.2105+o(1)}$。这里的 (2) 对应 $N_P-M_P$，换回 $S_1$ 要加负号。

## 短因子如何影响频率

固定 $g$，令 $a'=a/g,b'=b/g$，按 $1\le g\le T$ 合计只花 $n^{o(1)}$。在 (2) 中按上一轮方式光滑处理上端并切倍比段，尺度为 $K$，记 $\xi=[K]$。取以下实际内组。

| 带 | 短组乘积 | 长组乘积 |
| --- | --- | --- |
| $X$ | $Ra'b'\max(V,W)$ | $RVW$ |
| $Y$ | $Ra'b'$ | $R\min(V,W)$ |

在两侧保留各自的因子。与上一轮的长度对应为

```math
[H]=h-t+o(1),\qquad [\text{短组}]=u-t+o(1),\qquad
[x]-[y]=v-d+e-B+o(1),\quad v=[p]-[q].
```

实际 $\log_n z=1+o(1)$。因 $[a],[g]=o(1)$，这等同于上一轮取 $t_x=d,t_y=e-B$，把该轮的原频率指数改为 $\xi+t$。所有误差远小于固定余量。固定 $g$ 后由完整 $a,b$ 各自读出莫比乌斯权与平方自由条件。两侧之间仅需 $(x,y)=1$ 及可分离的位置比较。两种内组各侧与 $n$ 的公因子至多 $B_0$，长组内每枚素数均不整除 $n$。 $z$ 在每组求和中固定， $\Phi_z$ 的导数界一致。这样可以直接使用上一轮的平方证明。

具体地，短组控制 $\xi < u-t-\eta$。其余段 $\xi+t\ge u-\eta$，长组有

```math
U_1-(v-d+e-B)-\xi\le-0.00004.
```

故由上一轮的长组估计，只需留下

```math
\xi\ge u-t-\eta,\qquad
(h-t-1+3U_1)/2-57(h-t-\xi)/64\ge-\eta .
\qquad (3)
```

要推出硬比较 (1)，在其补集上直接用更小的段余量 $\eta/2$。因 $\xi\le h-t+o(1)$，没有段留下。于是可在 (1) 内恢复原长短差，并按第 161 轮逆向恢复粗数商。这里所有临时公因子限制也已去掉。

## 同时衡量两端

令 $P=\xi-u+t$， $Q=h-t-\xi$。由 (3) 和 $U_1=u+1/16-\sigma$，

```math
3\sigma+t+3P+\frac{153}{32}Q\le4(h-13/64)+2\eta .
```

其中 $P\ge-\eta,\ Q\ge-o(1)$。由此 $\xi\ge13/64+3(\sigma-t)/4-5\eta/4-o(1)$。此时 $\sigma-t=m+B\ge0$。直接在整数计数上，(1) 也蕴含

```math
\max(7d+3e,4d+6e)\le4(h-13/64)+5\eta .
```

这两条限制同时保留了左短截点只有次幂以下长度和右短因子不超过 $U/W$ 的信息。

## 核验范围

[FreeFrequencies.lean](../lean/FreeFrequencies.lean) 核验缩放、密度、同余类、模数差、频率与位置限制。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/FreeFrequencies.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。有限傅里叶展开的误差与谱估计未形式化，完整冻结下界仍未证。
