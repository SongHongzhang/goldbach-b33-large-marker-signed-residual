# 高乘积区里的整行抵消与短距离配对

**第 49 轮，2026-12-14。** [上轮](048-moving-short.md)的估计有两种用法。保留完整莫比乌斯和，可以扩大[第 47 轮](047-row-intervals.md)控制的区域。只用非零频的幂次节省，还可以在更大的区域构造大量正负配对。第二个结论允许两种符号的总质量相差很大。

## 逐行抵消到哪里

用第 47 轮的记号， $X=n^{7/16}$， $U=\lfloor n^{1/16}\rfloor$， $B=\lfloor n^{1/3}\rfloor$， $L=\log(2n)$， $C(u)=\sum_{d\mid u,\ d\le U}\mu(d)$，对素数 $p>q>X$ 取

```math
Z_{pq}=(\log p)(\log q)\sum_{\substack{pu+qv=n\\u,v>B}} C(u)C(v),
\qquad \alpha=\log_n p,\quad\rho=\log_n q.
```

记 $D(\rho)=\max(0,2\rho-15/16)$。固定 $\varepsilon>0$，以 $\mathcal D_\varepsilon$ 表示下列区域，

```math
\rho\le19/40,\quad
\frac52(\alpha+D(\rho))+\rho\le\frac{31}{16}-\varepsilon,\quad
\alpha+D(\rho)+\frac{11}4\rho\le\frac{59}{32}-\varepsilon .
```

对任意固定 $A>0$ 和充分大的整数 $n$ 有纸面估计

```math
\sum_p\max_I\left|\sum_{\substack{q\in I\\(p,q)\in\mathcal D_\varepsilon}}Z_{pq}\right|
\ll_{A,\varepsilon} nL^{-A}.
\qquad (1)
```

这里 $I$ 是任意实区间。特别地，对任意固定 $\delta>0$，下列条件足以落在此区域中，

```math
\rho\le19/40-\delta,\qquad
\alpha+\rho\le 1+\min(3/128,15\delta/4)-\varepsilon.
\qquad (2)
```

这是把 $D$ 的两个分支分别代入得到的。例如 $q\le n^{0.474}$ 时，可取 $pq\le n^{1.003}$。当 $\rho\ge15/32$ 时，第二条斜线给出的 $\alpha+\rho$ 上界恰为 $1+(15/4)(19/40-\rho)-\varepsilon$，故这条路线到 $19/40$ 处已不能越过 $pq=n$。

### 让左截点随右标记变化

取 $0 < e < \min(0.001,\varepsilon/30)$。在 $\rho$ 上分成长度至多 $e$ 的有限段，每段上端记为 $\sigma$，取 $\ell=D(\sigma)+e$。左商展开为 $u=dk$， $d\mid u$ 对应 $\mu(d)$。当 $d\ge n^\ell$ 时，用上轮式 (1)，其中 $t=d,m=pk$，短段上端取 $1/16$。对每个 $p$，区域与所选区间的交仍为区间。照第 47 轮分别用几何和分离这个区间与 $dk>B$，将最外层的行相位放在 $p$ 上。右素数权仍不依赖右除数，因而满足上轮的要求。

余下 $d < n^\ell$ 时令 $x=pd$。有 $\ell\le D(\rho)+3e$。按第 47 轮取倍比块， $a,\rho_0,j$ 依次为 $x,q$ 和右除数的尺度指数。向下切分到相应端点，给 $O(1/L)$ 留出余量，得到

```math
\frac7{16}\le\rho_0\le\frac{19}{40},\quad j\le\frac1{16},\quad
\frac52a+\rho_0\le\frac{31}{16}-2e,\quad
a+\frac{11}4\rho_0\le\frac{59}{32}-2e.
```

在[第 26 轮](026-shift-divisor.md)的计数与比较项中同时分解 $\Lambda(q)$，Vaughan 截点用 $n^b$， $b=\max(0.01,a+\rho_0-1+e)$。有 $a\le0.6$， $4b < 7/16$。第一类保留实际的右标记区间，归一化指数 $1.5a+b+j-1\le-e$， $\rho_0+j-1\le-0.4625$。第二类先分离区间。对两个因子的长度指数 $u_0\ge v_0>b$，以 $u_0+v_0=\rho_0$ 计算，取

```math
w=\begin{cases}
u_0+j&u_0+j\le1-a-e,\\ u_0&u_0+j>1-a-e .
\end{cases}
```

倍比端点的 $O(1/L)$ 误差最后统一吸收。令 $h=a+\rho_0+j-1$，则

```math
\rho_0/2+j\le w,\quad a+w-1\le-e,\quad
2h-w\le-1/40,\quad 2h+\rho_0+j-w/2-a\le-2e.
```

所以取平滑损失参数 $\eta$ 充分小于 $e$，各项均有固定幂次节省。按第 47 轮合并比较项后，右除数仍取完整截断，受限莫比乌斯和消去主项，得到 (1)。

## 任意右除数权的中心化估计

下面转向配对。在第 48 轮式 (2) 中取 $z=n$， $Q\le n^{0.501}$， $n^{0.065}\le T\le n^{0.067}$， $M=n/T$。素数 $q\sim Q$ 仍满足 $q>X$ 和 $q\nmid n$。允许 $j\le U$ 上任意模长至多一、只支于与 $n$ 互素的平方自由数的权 $\lambda_j$。令 $|\gamma_q|,|\beta_t|\le1$， $t\sim T$ 平方自由，记

```math
D(m)=\sum_{q,j,t}\gamma_q\lambda_j\beta_t\,
\mathbf1_{mt\ne n}\mathbf1_{mt\equiv n\bmod j}
\left(\mathbf1_{mt\equiv n\bmod q}-\frac1q\right).
```

对某个固定 $c>0$，有

```math
\sum_{m\in\mathbb Z}\Psi(m/M)|D(m)|^2\ll MT^2 n^{-c}.
\qquad (3)
```

给出从上轮论证得出 (3) 的细节。对固定 $m,t$， $mt\ne n$ 时，两项取绝对值合计仍至多 $n^{o(1)}$，因为 $j\mid mt-n$，平均项只多素数调和和。故对角和上轮五种大因子的删项计数照用。非对角恢复等号时，若 $mt=n$，该侧最多损失 $QU n^{o(1)}$，另一侧仍为 $n^{o(1)}$，因为 $mt'\ne n$。共有至多 $\tau(n)T$ 对应选择，代价远小于 $MT^2$。

固定 $t\ne t'$ 和两个短除数，令 $l=[j_1,j_2]$。两条短同余须相容，合并后为模 $l$ 的一类。当 $q_1\ne q_2$ 时，四个零频共同提出 $M\widehat\Psi(0)/l$ 后恰为

```math
\frac1{q_1q_2}-\frac1{q_1q_2}-\frac1{q_1q_2}+\frac1{q_1q_2}=0.
```

至多保留一条素数同余时，模数不超过 $U^2Q$，远小于 $M$，非零频可任意次节省。两素数相同时，两条素数同余不可能同时成立。余下三项对每个素数至多 $O(M/(lq^2))$，且 $\sum_{j_1,j_2\le U}1/[j_1,j_2]\ll L^3$，故合计也有幂次节省。

余下两素数不同、两条素数同余都保留的非零频，完全照第 48 轮。其第二次柯西外端可放 $\gamma_{q_1}\lambda_{gu}\overline{\gamma_{q_2}}$，内端保留 $\overline{\lambda_{gv}}$。这里无需莫比乌斯和。因为

```math
2(0.501)+1/16 < 1+0.065,\quad
4(0.501)+6(0.067) < 77/32,\quad
2(0.501)+6(0.067) < 47/32 ,
```

上轮指数有固定余量，得到 (3)。

## 在同一较大素数下配到幂次短距离

取任意固定的正宽闭矩形 $I\times J$，完全包含在

```math
1/2 < \alpha < 2/3,\qquad 7/16 < \rho\le0.501,\qquad
\alpha>\rho,\qquad \alpha+\rho>1
```

中。把 $\log_n q\in J$ 的右标记按比值 $1+n^{-\omega}$ 从小到大分段，末段截短，段记为 $W$。对所有充分小的固定 $\omega>0$，逐个充分大的整数 $n$ 都有

```math
\sum_{\log_n p\in I}\sum_W
\min\left(\sum_{q\in W}\max(0,Z_{pq}),\quad
          \sum_{q\in W}\max(0,-Z_{pq})\right)
\gg_{I,J} nL^{0.012}.
\qquad (4)
```

这里的配对始终固定 $p$，两种符号的右标记相对距离至多 $n^{-\omega}$。

用[第 45 轮](045-high-rows.md)的两族隔离除数 $a\in\mathcal A_{+1}(n)$， $b\in\mathcal A_\sigma(n)$， $\sigma=\pm1$，并记

```math
K_\sigma=\sum_{a,b,\ (a,b)=1}\frac1{ab}\gg L^{-2+0.012}.
```

仍选素数 $n^{0.003} < r\le n^{0.004}$，取 $t=ar$。由[第 39 轮](039-isolated-signs.md)的构造， $a,b$ 均平方自由，且 $r$ 不整除二者。记 $N^\sigma_{p,W}$ 为满足下列条件的表示数，

```math
m=pk,\qquad n/3\le mt\le2n/3,\qquad
q\in W,\quad q\nmid n,\qquad qb\mid n-mt.
```

这里 $p,q$ 为素数， $k$ 为正整数，遍历上述 $a,b,r$。则

```math
\begin{aligned}
M_{p,W}&=\frac n{3p}\sum_r\frac1r\sum_{\substack{q\in W\\q\nmid n}}\frac1q,\\ \sum_{p,W}|N^\sigma_{p,W}-K_\sigma M_{p,W}|&\ll n^{1-c'}
\end{aligned}
\qquad (5)
```

对某个 $c'>0$ 成立。确实，固定 $W$，给每个 $p$ 乘任意行相位。这是 $m$ 上的有界权，因为 $p>\sqrt n$。每个 $t$ 唯一确定 $a,r$，且可将其分到上端指数在 $[0.065,0.067]$ 内的倍比段。把中间三分之一的截点用几何和分离，应用 (3) 和柯西，计数中的模 $q$ 条件可以换成 $1/q$，每段误差 $\ll n^{1-c/2+o(1)}$。留下的模 $b$ 条件迫使 $(a,b)=1$。此时 $k$ 的数目是 $n/(3parb)+O(1)$，每个 $W$ 的端点总误差 $\ll n^{2/3+2/16+0.004+o(1)}$。选行相位并对 $O(n^\omega L)$ 段求和，取足够小的 $\omega$ 即得 (5)。没有估计单个短段内的素数数目。

将第 45 轮的坏表示数记为 $B^\sigma_{p,W}$，好表示数记为 $G^\sigma_{p,W}=N^\sigma_{p,W}-B^\sigma_{p,W}$。该轮在完整数列上作的隔离与坏点估计仍给出 $\sum_{p,W}B^\sigma_{p,W}=o(nK_\sigma)$，因为每个坏点仍至多给出一个 $p$、两个 $q$ 和 $333$ 个 $r$。置

```math
E^\sigma_{p,W}=
\frac{|N^\sigma_{p,W}-K_\sigma M_{p,W}|+B^\sigma_{p,W}}{K_\sigma}.
```

则两种误差分别合计为 $o(n)$。由 $G^\sigma_{p,W}\ge K_\sigma(M_{p,W}-E^\sigma_{p,W})$ 及非负性，

```math
\sum_{p,W}\min(G^+_{p,W},G^-_{p,W})
\ge \min(K_+,K_-)\sum_{p,W}(M_{p,W}-E^+_{p,W}-E^-_{p,W}).
```

满区间的素数倒数和给出 $\sum_{p,W}M_{p,W}\asymp n$。每个好表示属于对应符号的行， $pq>n$ 保证解唯一，好表示每行至多 $333$ 个。乘上 $\log p\log q\gg L^2$ 即得 (4)。

## 核验范围与余项

[ProductWedge.lean](../lean/ProductWedge.lean) 中 `B33.row_cutoff`、`B33.row_terms`、`B33.product_wedge` 和 `B33.wedge_endpoint` 核验 (1) 至 (2) 用的截点、分组和区域关系， `B33.high_marker_window` 核验 (3) 的参数， `B33.common_mass` 核验 (4) 最后一步的有限配对不等式。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/ProductWedge.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计仍是纸面推导。[第 44 轮](044-mixed-diagonal.md)和 (1) 可以从原题删去 $pq\le n/L^{51}$ 及 $\mathcal D_\varepsilon$ 内的行。(4) 说明在更大范围能配掉多少质量，未限制配对后剩余质量的符号。下一步检验 (3) 的方法对更长的左短变量是否适用。
