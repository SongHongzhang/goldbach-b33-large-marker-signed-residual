# 光滑反演后仍可用两侧标记的全部子积

**第 190 轮，2026-12-16。** [上一轮](189-marker-grouping.md)中造成大负部的盒有一个共同特征。左侧的一枚小素数与右侧的一枚素数相乘，指数恰在可估计的窗口里。下面在选列后、合并同一加数前删除这类长短差。

## 两种带

沿用[第 185 轮式 (2)](185-upper-layers.md)的上段、任意格权 $|z(a,s)|\le1$ 和四个右行。记 $[x]=\log_n x$， $B=1/16$， $e=B-[W]$， $d=B-[V]$， $G=1.0855-[pq]$， $J=G+d$。用 $\mathcal B(t)$ 表示[第 167 轮](167-joint-bands.md)的全部子积检验。即两个标记的任意非空位置子集，指数和须落入下列区间之一。

```math
\begin{aligned}
 &(0.05255,0.08555-G),\qquad (0.2631+J/3,\infty),\\   &(0.1381+d+t+J/3+\eta,\ 0.14805-G-\max(d,t)),\\   &(0.2006+\max(d,t)+J/3+\eta,\ 0.21055-G-d-t).
\end{aligned}
```

其中只取右标记位置时 $\eta=0.000004$，其余取零。设 $\mathcal A$ 是 $\mathcal B(e)$、 $\mathcal B(0)$ 或两者之间的集合，要求由固定个有理幂乘积比较给出，只涉及标记各位置和 $V,W$。将 $N_R^H-M_R^H$ 限在 $\mathcal A$，写作 $\Delta_R(\mathcal A;z)$。对每行、每个 $R=P,C$ 有

```math
\Delta_R({\rm all};z)-\Delta_R(\mathcal A;z)=O_K(nL^{-K}).
\qquad (1)
```

误差对格权一致。每行可独立选择 $0\le z\le1$，于是逐个充分大的偶数有

```math
\boxed{S_1=\sum_{\rm rows}
 \big(\Delta_C(\mathcal A;z)-\Delta_P(\mathcal A;1-z)\big)+o(n).}
\qquad (2)
```

先在完整区域用 $P+C$ 的长短差换列，才对每一列用 (1)。若先把含左位置的检验施加到合数列，就不能直接套用原来的换列证明。

## 用截到上端的指数选择内组

在补集上按[第 184 轮](184-smooth-projection.md)反演。记 $E=n^{1/\lambda}$， $\lambda=\log L$， $L=\log(2n)$。去掉光滑尾后 $g\mid j$， $j\le E$， $agW\le U$，实际短因子为 $b'=aj$。固定 $b'$，分解 $a,j$ 唯一，来自 $g$ 的截点按[第 163 轮](163-smooth-switch.md)分离，权只损失约数幂。

用[第 161 轮](161-short-modulus.md)的共同截距证明重展左粗数商，令左短除数为 $r\le T$。这里用[撤带后的长度核对](180-smooth-balance.md)， $[V]>0.0582357$， $[W]>0.0574$， $b'W\le UE$。新增比较在两支共用同一频率，小模密度逐项抵消，大模尾和短支同余误差照旧。以下只看长支的计数减密度。

先按下列指数作选择，写 $\alpha=[p],\rho=[q]$。

```math
\begin{gathered}
 b_0=\min([b'],e),\quad \delta=[b']-b_0,\quad
 D=[rV],\quad I=b_0+[W],\quad m=\min(D,I),\\   h=\alpha+D+\rho+I-1,\quad v=\alpha+D-\rho-I,\quad
 w=0.2105-h=J+e-[r]-b_0 .
\end{gathered}
```

$0\le\delta\le[j/g]\le10^{-6}$ 对充分大 $n$ 成立。 $b_0$ 只用于算长度。每当选择中用了 $b_0$，实际内组放入整个 $b'$，否则全部留在外组。这样不必把任意格权分给 $j$ 的不同因子。

第一步按[第 146 轮](146-joint-lengths.md)用右余因子和两个完整除数，窗口为

```math
[0.21055-w,\ T_1],\qquad
 T_1=\min(0.26560,(0.99985-h)/3,0.24995+v/4).
```

因为 $D,I\le B$ 且 $v\ge m+0.00005$，原来的未命中推论 $m>T_1-0.21055+w$ 仍成立。上端取第一项时 $m>0.05505+w$，从而 $w<0.00745$。三种情况都给

```math
 m>0.05255+4w/3,\qquad w<0.0074625.
```

第二步用[第 159 轮](159-projected-bands.md)的窗口，上端改为 $0.263105+w/3$，低于 $0.26560$ 和 $0.24996+v/4$。现在允许按位置拆开 $r,V,b_0,W$。这两个窗口的命中指数 $u$ 都满足

```math
 h+0.00005\le u\le0.26560,\quad
 3u+h\le0.99985,\quad u\le0.24996+v/4 .
```

## 实际模数的余量

实际 $h'=h+\delta$， $v'=v-\delta$， $u'=u$ 或 $u+\delta$。有

```math
\begin{gathered}
 h'\le0.210501,\quad v'>0.05823,\quad
 h'+0.000049\le u'\le0.265601<17/64,\\   3u'+h'\le0.999854,\qquad u'\le0.24996125+v'/4 .
\end{gathered}
```

这里复用[第 114 轮的证明](114-retained-root.md)，需重算其最后两项。模数指数仍在 $(0.507,0.65)$，两外组均超过 $0.24$。按[第 93 轮](093-square-windows.md)提出小平方因子，取指数损失至多 $0.00001$，余下内组总指数 $u''$ 仍超过 $h'+0.00003$。在 $u''=1/4$ 处分两段代入得

```math
\begin{aligned}
 (h'-1)/2+1.5u''+(1/4-u'')_+&\le-0.000073,\\   2u''-1/2-v'/2+(1/4-u'')_+&\le-0.0000775 .
\end{aligned}
```

大公因子分界、补零、短差值及碰撞仍满足原预算。故可按首个命中者求和。选组中的最小值可分成两种比较，反演权始终随整块 $b'$，每个位置均在原侧。

若均未命中，则第 167 轮的推导适用。对低端的比较， $[r]+b_0$ 从两边消去。对高端用 $b_0\le e$ 和 $[r]\le0.000003$，有 $0.263105+w/3\ge0.2631+J/3+0.000004$。所以必在 $\mathcal B(e)$ 内，与所取补集矛盾。这证明了 (1)。例如第 187、189 轮的指定盒有跨侧指数和在 $[0.22195,0.22790]$，连 $\mathcal B(0)$ 都不能通过。

## 先固定在零点的带

取 $\mathcal A=\mathcal B(0)$，按列把[第 186 轮](186-rough-derivative.md)的 $H_R$ 限到这条带，记为 $H_R^0$。该限制不涉及 $a,s,W$。固定其余位置后，左长素数仍只受有界个区间限制，故短模平均及 $|H_R^0|\ll nL$ 成立。第 185 轮的逐格上界和第 186 轮的导数公式都原样成立，后者只需将 $H_R$ 改为 $H_R^0$。每行取

```math
 z(a,s)=\begin{cases}
 H_P^0/(H_P^0+H_C^0),&s=1,\quad a\le y^{24\log\lambda},\\   1,&\text{其它}.
 \end{cases}
```

分母为零时首行取零。于是 (2) 中可删两份短支的合计。此处两列各按自己的实际位置检验，不对 $P$ 虚加任何合数位置。

对于 $\mathcal B(e)$，(1) 和 (2) 已经成立，但上面的短支分离会遇到随位置移动的截点。下一步直接估计两种带所差的短支。仍保留 $S_0$ 和其它区域。

## 核验范围

[BandTransfer.lean](../lean/BandTransfer.lean) 核验截断指数、两步窗口、实际模数余量、平方损失后的两项谱预算、指定盒与换列代数。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/BandTransfer.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
