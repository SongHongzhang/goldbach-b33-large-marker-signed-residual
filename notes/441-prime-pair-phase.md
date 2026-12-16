# 两个小素数在大素数处同时消去

**第 441 轮，2026-12-17。** [第 439 轮式 (4)](439-outer-prime.md)成立，可取 $\delta=1$。不必拆素数权。这里证明下面更一般的纸面估计，随后说明它能删去哪个投影。

令 $B=n^{1/176}$， $T=B^{112}$， $D=B^{50.5}$， $J=B^{11}/2$， $q\asymp B^{85}$ 为固定素数。取任意一批素数 $J < j\le 2J$， $b$ 为同一个与 $q$ 和所有 $j$ 互素的整数。取任意公共权 $|\alpha_d|\le B^{o(1)}$，支于 $D\le d\le 2D$。令 $w$ 为[第 438 轮](438-window-projection.md)的包络， $K_j^*$ 在非单位上取零，大素数核在零处取 $1/q$。则

```math
 \boxed{\sum_j\left|\sum_d\alpha_d
 \sum_{m\in\mathbb Z}w(dm/T) K_j^*(bdm/q^3)K_q(bdm/j^3)\right|
 \ll qJ^2 B^{-1}.} \qquad (1)
```

## 只变换一条边

写 $\mathcal K_p(z)=p^{-1/2}\sum_x^* e_p(x+z/x)$，在零点也按此定义。使用[第 336 轮所引的素模 Weil 界](336-fiber-sieve.md)（[Harcos 定理 1](https://users.renyi.hu/~gharcos/weil.pdf#page=1)，零参数直接计算），有 $|\mathcal K_p|\le 2$。合数模取相同定义。记 $K=B^{34.5}$。按 $m$ 泊松，对 $(d,j)=1$ 用[第 437 轮](437-signed-window.md)的局部变换，取实变换参数为负频率，即完整和用 $e_{qj}(-km)$。主项为

```math
 \frac{T}{d\sqrt{qj}}\sum_{(k,qj)=1}
 \widehat w\left(-\frac{kT}{dqj}\right)
 \mathcal K_{qj}(bd/k).
```

$q$ 处零频消失， $j$ 处删原点使归一化局部变换减去 $j^{-3/2}$，在 $j\mid k$ 时仅此修正存留。故还有 $O(\sqrt{qj} j^{-3/2})$ 误差。确实 $|k|\ll K\asymp dqj/T$。当 $j\mid d$ 时原项为零，可在主项中按完整二阶和补齐，按 $d$ 的个数最多引入 $O(D\sqrt{qj}/j)$ 的逐模误差。这些误差均满足 (1)。

以 $d/D$ 为自变量，将光滑权连同 $D/d$ 在较大固定区间内加窗展开为傅里叶级数。各阶导数在 $|k|\ll K$ 上一致有界，绝对系数和可用共同可和包络控制。固定展开频率，依赖 $j,k$ 的系数与逐模相位一同放入 $\beta_{jk}$。只需对两组模长不超过一的权证明

```math
 S=\sum_d\alpha_d\sum_{j,k}\beta_{jk}\mathcal K_{qj}(bd/k),
 \qquad \frac{|S|}{DJK}\ll B^{-3.5625+o(1)} . \qquad (2)
```

这里 $0 < |k|\ll K$， $(k,j)=1$。从 (2) 到 (1) 的尺度损失为 $D/\sqrt{qJ}\asymp B^{2.5}$。

## 对公共权使用柯西

对 $d$ 用柯西，以固定非负光滑紧支的 $W(d/D)$ 放宽第二份平方， $W$ 在 $[1,2]$ 上至少为一。第一份平方至多 $O(D)$。展开第二份时 $j=l$ 的项只用平凡界，对 (2) 左边平方的贡献为 $O(1/J)$。

设 $j\ne l$，两频率为 $k,v$。对 $d$ 作模 $P=qjl$ 的泊松，令 $H=qJ^2/D\asymp B^{56.5}$。带 $e_P(hd)$ 的完整相关是

```math
 C=\sum_{d\bmod P}\mathcal K_{qj}(bd/k)
                 \overline{\mathcal K_{ql}(bd/v)} e_P(hd).
```

在 $j,l$ 处的单个二阶和零频为零，故 $(h,jl)>1$ 时 $C=0$，包括 $h=0$。截到 $|h|\le HB^\eta < q$，尾项由任意阶分部积分忽略， $\eta>0$ 可任意小。其余频率满足

```math
 \frac C{\sqrt P}=
 \mathcal K_q\left(\frac{b^2}{h^2kv}\right)
 e_{qj}\left(-\frac{bl}{hk}\right)
 e_{ql}\left(-\frac{bj}{hv}\right)
 +O(q^{-1/2}). \qquad (3)
```

为核对符号，令 $a=b/(j^2k)$， $c=b/(l^2v)$， $t=h/(jl)$ 取模 $q$。展开两份二阶和，正交强迫 $a/x-c/y+t=0$。代入 $y=cx/(a+tx)$，置 $z=a+tx$，则

```math
 x-y=(z-a-c+ca/z)/t.
```

$z$ 走遍除 $0,a$ 之外的数。因此局部相关为 $\sqrt q e_q(-(a+c)/t)\mathcal K_q(ac/t^2)-1$。两枚小素数恰在 $ac/t^2$ 中消失。小素数处的二阶和为实数，取共轭不改变它。变换给出 $\sqrt j e_j(-bl/(qhk))$ 和 $\sqrt l e_l(-bj/(qhv))$。合并三处即得 (3)。四组三素数模数上直接计算 2982 个组合，含小素数处的零频，计入 $-1$ 的修正后最大绝对偏差小于 $10^{-13}$。

## 再平方，保留两个相位

在 (3) 中补上 $(h,jl)=1$ 指标，取 $0 < |h|\le HB^\eta$。下文 $\ll_\eta$ 省略 $B^{O(\eta)+o(1)}$。在 $h/H$ 上分离 $\widehat W(hD/P)$，例如在长 $O(B^\eta)$ 的区间加窗展开，积分两次给出至多 $O(B^{2\eta})$ 的公共绝对系数和界。于是

```math
 \frac{|S|^2}{(DJK)^2}
 \ll_\eta J^{-1}+\frac{\sqrt q J}D(q^{-1/2}+A),
```

其中 $A$ 是下式在模长不超过一的 $\gamma_{jl},u_h$ 上的上确界

```math
 \frac1{HK^2}\left|\sum_{h,k,v}u_h\mathcal K_q(b^2/(h^2kv))
 \frac1{J^2}\sum_{j\ne l}
 \gamma_{jl}\beta_{jk}\overline{\beta_{lv}}
 e_{qj}(-bl/(hk))e_{ql}(-bj/(hv))\right|.
```

系数 $D/P$ 与 $\sqrt P$ 相乘后，频率长度 $H$ 给出上述 $\sqrt q J/D$。互素条件始终保留，非法分式连同该项省去。

对 $h,k,v$ 用柯西，去掉与内和无关的二阶和。将内和平方，记另一对为 $i,r$。两个相位的差分别只依赖 $k$ 或 $v$。先在两频率上分别求和，再对外层取绝对值，用 $2|ab|\le |a|^2+|b|^2$。交换两列，两个上界相同。于是

```math
 A^2\ll_\eta\frac1{HJ^4}\sum_{j,l,i,r,h}
 \frac1{K^2}\left|\sum_{(k,ji)=1}\beta_{jk}\overline{\beta_{ik}}
 e_{qji}\left(-\frac{b(li-rj)}{hk}\right)\right|^2. \qquad (4)
```

这里 $j\ne i$ 时按所写， $j=i$ 时用 $e_{qj}(-b(l-r)/(hk))$。这是分数在共同分母上的相减，两个原逆元都可从共同模数的逆元约化得到。取模平方后可把 $h$ 的限制放宽为只与 $qji$ 互素。

## 不同小素数给出的分数

固定 $j\ne i$，写 $N=qji$， $\Delta=li-rj$。对每个 $\Delta$，先模 $j$ 求 $l$，再求 $r$，至多常数个解。且 $\Delta=0$ 需要 $j\mid l$，已由 $j\ne l$ 排除。令 $\nu(x)$ 数 $\Delta/h\equiv x\bmod N$ 的表示， $0 < |\Delta|\ll J^2$。则

```math
 \sum_x\nu(x)^2\ll_\eta HJ^2 .
```

确实 $HJ^2B^\eta=o(N)$，交叉乘积相等是整数等式。先取一个非零交叉乘积，再用两次约数界。

另一方面，对任意模长不超过一的固定 $c_k$，有

```math
 \sum_{x\bmod N}\left|\sum_{(k,N)=1}c_k e_N(bx/k)\right|^4
 \ll_\eta N K^2 .
```

正交给出四个倒数的能量。因 $K^3=o(N)$，清分母后也是整数等式。和为零的两对最多 $O(K^2)$ 组。固定一对的非零有理和 $a/d$，另一对满足 $(ax-d)(ay-d)=d^2$，故只有约数级选择。此处 $c_k=\beta_{jk}\overline{\beta_{ik}}$ 与 $l,r,h$ 无关。两界相乘开根后，(4) 中不同小素数部分至多为

```math
 \ll_\eta \frac1K\sqrt{\frac{qJ^2}{HJ^2}}
 \ll B^{-20.25}.
```

若 $j=i$ 且 $l\ne r$，改用 $N=qj$，差 $l-r$ 长 $O(J)$，每个差至多 $O(J)$ 个表示。对去重的差用同样的交叉积证明，碰撞界换成 $HJ$。用[上轮式 (3)](440-double-inverse.md)代替整数倒数能量，代价增加 $B^{3.75+o(1)}$。算入 $j=i$ 的比例，此部至多为

```math
 \ll_\eta \frac1{JK}\sqrt{\frac{qJ B^{3.75}}{HJ}}
 \ll B^{-29.375}.
```

最后 $j=i,l=r$ 的比例至多 $O(J^{-2})$。所以 $A\ll B^{-10.125+o(1)}$。因 $\sqrt q J/D\asymp B^3$，即得 (2)。

## 投影结论

取 $\alpha_d$ 为素数上的 $d/(d-1)$，即得第 439 轮式 (4)。乘回第 438 轮的 $a_e$ 只增加 $B^{o(1)}$，常数项按该轮带限性为零。因此能把该单素数族与原窗口族的正交投影一起扣掉。此处用到固定 $b$ 和中心素数 $j$ 的平均。未控制剩余向量，也没有把长度 $D$ 的任意权换成原题长度 $B^{72}$ 的两边合积。下一步检验只改变分母而保持无交支集时，哪些新方向还会造成绝对和下界。

[PrimePairPhase.lean](../lean/PrimePairPhase.lean) 的 `B33.bpphz_pole`、`B33.bpphz_cancel`、`B33.bpphz_delta`、`B33.bpphz_hyperbola`、`B33.bpphz_lift`、`B33.bpphz_fourth`、`B33.bpphz_budget` 核验极点换元、两处小模数消去、差分子重排、整数双曲线、同余提升、平方合并和指数。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/PrimePairPhase.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
