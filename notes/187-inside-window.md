# 正段在每个充分大偶数上的对数指数

**第 187 轮，2026-12-16。** [第 183 轮](183-negative-mass.md)的下界只针对负段。现在直接对上段中要求素数整除的计数给出下界。用[第 180 轮](180-smooth-balance.md)的两份非负和以及[第 181 轮](181-tilted-moment.md)的 $\delta=1-b+b\log b$， $b=1/\log2$。存在固定 $C$，使得每个充分大的偶数都满足

```math
\boxed{nL^{1-\delta}\lambda^{-C}\ll N_\pm\ll nL^{1-\delta}\lambda^C},
\qquad L=\log(2n),\quad \lambda=\log L .
\qquad (1)
```

这里 $1-\delta=0.913928\ldots$。只需证明 $N_+$ 的下界。以下还对上段中固定的合数列同时给出两种符号的下界。取整个较远区，不对 $\Omega$ 再作额外裁剪。

## 选取带内位置

沿用第 183 轮的参数盒，写 $[x]=\log_n x$。取左标记 $p=zG$，右标记 $q=rR$，其中 $z,G,r,R,V$ 均为素数，

```math
\begin{aligned}
0.5739\le[p]\le0.5741,\qquad &0.079\le[G]\le0.080,\\  0.36695\le[r]\le0.36705,\qquad &0.14295\le[R]\le0.14305,\\  0.0609\le[V]\le0.0611 .
\end{aligned}
```

这里 $G$ 是一枚素数。由 $0.4939\le[z]\le0.4951$，左列 $C$ 的 $ZG$ 构型系数为 $1/4$，右行 $ZX$ 的 $c_q=1$。仍要求 $m=pVt < n$， $P^-(t)>n^{0.0355}$。取 $a=1$， $s=s_y(n-m)$， $y=n^{1/\lambda^3}$， $U=\lfloor n^{1/16}\rfloor$。令 $\mathcal S$ 为下文给出的光滑整数族。对两个符号分别计算

```math
B_\pm=\sum_{\rm box}\frac{(\log p)(\log q)}4\,\mathbf1_{s\in\mathcal S}
 \sum_{\substack{W\ {\rm prime}\\qW\mid n-m\\n^{0.057525} < W\le U}}
 \max(\pm C_{U/W}(s),0),\qquad
 C_X(s)=\sum_{g\mid s,\ g\le X}\mu(g).
\qquad (2)
```

所以 $B_+\le N_+$。 $B_-$ 仍是同一个**上段**和同一个合数列，不能把它认成 $N_-$。

取[第 182 轮](182-isolated-cut.md)的构造，保持 $K=\lambda^4$，把格数 $k$ 改为满足 $K2^k\le(\log n)/\lambda^{20}$ 的最大整数。则 $k=b\lambda+O(\log\lambda)$， $s\in\mathcal S$ 蕴含 $1 < s\le n^{2/\lambda^{19}} < y$。每格倒数和、循环平移及近邻概率估计都不变。孤立除数两边的区间仍在上段内，差分上界只减小。故用实际素数倒数和

```math
A_\pm(s)=\sum_{n^{0.057525} < W\le U,\ W\ {\rm prime}}
\frac{\max(\pm C_{U/W}(s),0)}W,\qquad
\sum_{s\in\mathcal S}\frac{\min(A_+(s),A_-(s))}s
\gg L^{1-\delta}\lambda^{-O(1)} .
\qquad (3)
```

非零权要求 $U/s < W\le U$，因为 $s>1$。所以 $0\le e=1/16-[W]\le0.0001$ 对充分大的 $n$ 成立。置 $d=1/16-[V]$， $G_0=1.0855-[pq]$。盒内有

```math
0.1381+d+e+(G_0+d)/3 < [R] < 0.14805-G_0-\max(d,e).
```

这正是[第 159 轮](159-projected-bands.md)的右侧合并带。若只用右标记和两枚除数检查，不能凭带外估计删除这里的计数。

## 另取一枚左标记素因子

证明两种 $B_\pm$ 都可将 $\mathbf1_{qW\mid n-m}$ 换成 $1/(qW)$，误差 $O_J(nL^{-J})$，任意 $J>0$。关键是新构型中能把 $G$ 和 $R$ 合选。

先对 $\mathbf1_{s\in\mathcal S}\max(\pm C_{U/W}(s),0)$ 作[第 184 轮](184-smooth-projection.md)的光滑反演。长支用 $s_y((n-m)/(qW))=s$。对反演变量 $j$，系数不超过 $\tau(j)^2$，截点只来自 $Wg\le U$ 且 $g\mid j$。 $j>E=n^{1/\lambda}$ 的两支照旧用光滑尾。余下实际长模数为 $qWj$，短模数为 $j$， $Wj\le UE$。可先将两支都限于 $0\le e\le0.0001$。

按[第 163 轮](163-smooth-switch.md)放宽右模数后的共同截距证明，把左粗数商重展为 $t=dk'$ 上的短截断和，这里另用 $d$ 表示不超过 $\exp(\lambda^2)$ 的左短除数。此步允许任意约数级左标记权。长短两支使用共同频率，密度和短模同余误差照[第 161 轮](161-short-modulus.md)处理。在长支的计数减密度中，两个模数为 $pVd,qWj$，指数依次记作 $x,w$。有 $0.507 < w < x < 0.65$， $h=x+w-1\le0.210501$。取内组指数

```math
u=[G]+[R]\in[0.22195,0.22305].
```

于是 $h+0.00005\le u\le17/64$， $3u+h < 0.99985$， $u < 0.24995+(x-w)/4$。 $G,R$ 各在原侧， $Wj$ 整体在外，左右外组均超过 $0.24$。这满足[第 114 轮](114-retained-root.md)的全部要求。区间端点依赖 $j$ 时用第 163 轮的分离，合并 $Wj$ 时表示数至多为约数级。故得到所需长短差估计。这里利用的是两侧标记的子积。该盒在[第 167 轮](167-joint-bands.md)的更强检验中已经可以删除。

## 计算两份短支

替换后可先求和于 $W$，得到 $A_\pm(s)/q$。固定 $G$，把 $z$ 分成使 $zG$ 落在盒内的完整倍比段 $(X,2X]$，共 $\gg L$ 段。固定 $G,X,V$，只取

```math
n/(4XGV) < t\le n/(3XGV),\qquad t\ {\rm prime}.
```

有 $n/4 < m\le2n/3$。这些 $t$ 满足粗数要求且至少有常数倍的 $n/(XGVL)$ 个。固定 $G,V,t$ 后在 $z$ 上用第 183 轮的精确光滑部分下筛。 $GVt$ 与全部小模数互素， $s\in\mathcal S$ 的大小和素因子个数均满足原证明。素数段下端有 $X\ge n^{0.4939}$，仍足以支付模平均误差。由于 $\log p\ge\log z$，由该轮式 (2) 的证明和 (3)，每段对每个 $t$ 的左标记和至少为

```math
\gg \frac X L\sum_{s\in\mathcal S}\frac{A_\pm(s)}s .
```

这里省略的任意对数次误差已由 (3) 吸收。再计入 $t$ 的个数、 $\sum_q(\log q)/q\gg L$ 及倍比段数，得到 $n/(GV)$ 乘同一调和和。对 $G,V$ 的倒数和各有固定正下界。扣除最初的长短差误差，故

```math
\boxed{\displaystyle B_\pm\gg n\sum_{s\in\mathcal S}
 \frac{A_\pm(s)}s\gg nL^{1-\delta}\lambda^{-O(1)}.}
\qquad (4)
```

这证明了 (1)。在 (4) 中仍按 $W$ 区分正负。对同一商把所有 $a,W$ 合并再取正负时，还须排除另一个非零项抵消当前一项的可能。下一步利用 $s$ 的缩短来计数这种重合。

## 核验范围

[InsideWindow.lean](../lean/InsideWindow.lean) 核验参数盒、联合带、内组余量、标记与左加数范围、截点排序、尺度和正负分解。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/InsideWindow.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析估计未形式化，完整冻结命题未证。
