# 用混合四次矩排除共用分母的大值聚集

**第 221 轮，2026-12-16。** 在[上一轮](220-large-grid.md)的平移网格上，若标记是素数，且商中一段可以光滑求和，则该轮式 (1) 的必要下界不能成立。下面给出纸面证明。关键在同一分母上分开两种公因子，并对特别大的短除数和另用高次矩。

## 结论

沿用 $P,\theta,Q,J,L,V,R$ 和 $\lesssim$。存在充分小的固定 $\eta>0$，对

```math
 A(\alpha)=\sum_{q,j,\ell} b_q u_j \psi(\ell/L_1)\,
 \mathrm e(qj\ell\alpha),\qquad Q=N^{2/3},\quad J=N^{1/16},\quad L=N^{13/48}
```

有上一轮集合 $S$ 的界

```math
 \boxed{\displaystyle |S| < L^2N^{-\eta}.}
 \qquad (1)
```

即只数 $|A((i+\theta)/P)|\ge QJN^{-\eta}$ 且 $1\le d\le R=N^{0.30}$ 时均有 $\Vert d(i+\theta)\Vert_P>2R$ 的点。这里 $q$ 限素数， $q,j$ 分别在尺度 $Q_1,J_1$ 的倍比段中， $|b_q|,|u_j|\le N^{o(1)}$。三个尺度各自与 $Q,J,L$ 的比在 $[N^{-\eta/4},N^{\eta/4}]$。函数 $\psi$ 光滑，支于 $[1/2,3]$，各固定阶导数为 $N^{o(1)}$。系数和光滑函数的界须一致。合并 $v=j\ell$ 时只有约数级表示数，故满足上一轮假设。

## 先约分，再按分母计数

假定 (1) 失败，取上一轮的 $D,M_d$。对 $\Vert di\Vert_P\le D$，将最近分子与分母的公因子记为 $h$，取 $d=hk$， $B=D/h$。则

```math
 |ki-Pa|\le B,\quad (a,k)=1,\quad k\le B,\quad B>R.
```

最后一条由加入 $k\theta$ 后仍须避开小弧得到。令 $M(k,B)$ 计有这种既约逼近的 $i\in S$。在 $K\le k < 2K$、 $k\le B$ 中任取集合 $\mathcal K$，下文证明

```math
 (QJ)^2\sum_{k\in\mathcal K} M(k,B)
 \lesssim N^{-0.0004}Q^2 J^2 L\sqrt{B|\mathcal K|}.
 \qquad (2)
```

把 $M(k,B)$ 再按大小分层，在每个非空层上平方后约去一份层大小，就有 $\sum_{k\le B}M(k,B)^2\lesssim N^{-0.0008}L^2B$。对每个 $d$ 先在 $h\mid d$ 上用柯西，再按 $h$ 求和，得到

```math
 \sum_{d\le D}M_d^2\lesssim N^{-0.0008}L^2\sum_{h\le D}D/h
 \lesssim N^{-0.0008}L^2D.
```

因此固定小量取得充分小时便与上一轮矛盾。以下所有小损失均为 $N^{O(\eta)+o(1)}$。外部估计中的任意小幂次也按 $\eta$ 选取。

## 保留每个分子附近的全部样本

固定 $k,a$，写 $\alpha=a/k+\beta$， $T=B/K\ge1$， $M=Q_1J_1L_1$。令 $\xi=M\beta$。所计样本满足 $|\xi|\lesssim T$，间距为 $M/P$。分子按模 $k$ 合并，圆周跨端点时移到同一实区间。用半径 $\min(1,M/(3P))$ 的不交小区间上的函数和一阶导数平方积分控制中心值平方，损失至多 $N^{O(\eta)}$。导数只多出常数乘 $qj\ell/M$，可拆到三个系数上。

在 $K < N^{0.28}$ 时， $k\le R$，避弧条件还给出 $|\xi|\gg (M/P)R/k\gg N^{0.019}$。对两种积分都用[第 6 轮式 (2)](006-large-denominators.md)的梅林分离。在 $x=qj\ell/M$ 的范围补固定光滑截断，核的相位是 $2\pi\xi x-t\log x$。在上述区间上可截到

```math
 \mathcal I=\{|t|\le T N^{4\eta}\},
 \qquad K < N^{0.28}\ \text{时另限}\ |t|\ge N^{0.01}.
```

两处截去的尾项均由任意次分部积分控制，因相位导数在支集上远离零。截后将 $\xi$ 的积分放宽到实线，分别在 $x$ 与 $\log x$ 上用 Plancherel。于是固定分子的样本平方和至多为

```math
 \lesssim \int_{\mathcal I}
 \left|\sum_{q,j,\ell} b_q u_j\psi(\ell/L_1)
  \mathrm e(aqj\ell/k)(qj\ell)^{it}\right|^2dt
```

与导数同类项之和，另有任意小尾项。因而不必再乘每个分子附近的网格点数。

## 高斯和与两种公因子

置 $a_1=(j,k)$， $a_2=(\ell,k/a_1)$， $e=a_1a_2$， $r=k/e$。写 $j=a_1 u$、 $\ell=a_2 w$，故 $(u,a_2r)=1$， $(w,r)=1$。标记素数 $q>k$。在模 $r$ 的单位群上展开加性相位。记导子为 $f\mid r$ 的本原特征为 $\chi$。定义

```math
 \begin{aligned}
 P_\chi(t)&=\sum_q b_q\chi(q)q^{it},\\ J_\chi(t)&=\sum_{(u,a_2r)=1}u_{a_1u}\chi(u)u^{it},\\ W_\chi(t)&=\sum_{(w,r)=1}\psi(w/W)\chi(w)w^{it},\qquad
 U=J_1/a_1,\quad W=L_1/a_2 .
 \end{aligned}
```

在 $a_1,a_2$ 的约数种选择上用柯西，再对既约 $a$ 正交。各特征的高斯因子平方至多为 $\varphi(k)f/\varphi(r)^2\lesssim ef/r$，见第 6 轮。由大值门槛，(2) 左侧至多为下列两项乘积的平方根乘允许的小损失，

```math
 \mathcal P=\sum\frac{f}{re}\int_{\mathcal I}|P_\chi(t)|^4dt,\qquad
 \mathcal W=\sum\frac{fe^3}{r}\int_{\mathcal I}|J_\chi(t)W_\chi(t)|^4dt .
```

求和遍历 $k\in\mathcal K$、 $a_1a_2 r=k$、 $f\mid r$ 和本原 $\chi$。导数项另作一次相同估计。由于 $P_\chi$ 只取决于本原特征，写 $r=fb$ 后第一项的重数权为 $1/(a_1a_2b)$，可以调和求和。对 $P_\chi^2$ 用第 6 轮式 (3) 的混合大筛，乘积系数有约数界，得

```math
 \mathcal P\lesssim Q^2(Q^2+K^2T)\lesssim Q^4,
```

因为 $K^2T\le B^2\le D^2\lesssim N^{13/12}$。该大筛的短区间证明同样适用于合乘得到的整数系数。

## 光滑商的四次矩和极点

第二项只需固定 $k,a_1,a_2,f$。令 $Y=fT$。对 $W_\chi$ 作梅林反演，将积分移到实部 $1/2$，把留数分开，记临界线部分为 $W_\chi^0$。则

```math
 \sum_\chi^*\int_{\mathcal I}|W_\chi^0(t)|^4dt\lesssim W^2Y,\qquad
 |W_\chi^0(t)|^4\lesssim W^2Y^{2/3}.
 \qquad (3)
```

确实被积函数含 $W^s\widehat\psi(s)L(s-it,\chi)$，另有 $r$ 上去掉欧拉因子的有限乘积，临界线上大小为约数级。梅林变换在该线上一范数为 $N^{o(1)}$，可截到高度 $N^\eta$。对积分用带权 Hölder 后，第一式用 [Montgomery 混合四次矩，见 Bui 与 Heath-Brown 第 1 页](https://arxiv.org/pdf/0903.4008#page=1)，导子一用 [Ingham 四次矩](https://arxiv.org/pdf/0709.2345#page=2)。第二式用 [Petrow 与 Young 定理 1.1](https://arxiv.org/pdf/1908.10346#page=1) 的 $1/6$ 界。负高度由共轭处理。

只有 $f=1$ 时有留数，大小为 $O_A(WN^{o(1)}(1+|t|)^{-A})$。若 $K < N^{0.28}$，它在 $\mathcal I$ 上可略去。否则用 $|J_\chi|\lesssim U$，留数对固定组的加权四次矩至多

```math
 \lesssim e^3 U^4 W^4/r\lesssim J^4L^4/k
 \lesssim N^{-0.038}J^4L^2 B .
```

最后一步用 $k\ge N^{0.28}$ 和 $B>N^{0.30}$。不能把主特征直接当成整函数移线。

## 短除数和超过门槛的部分

以 $J^4L^2 B$ 为固定组的预算。由 (3) 第一式及短除数的平凡界，代价至多

```math
 \frac{fe^3}{r} U^4 W^2 fT
 \lesssim J^4L^2 B\,a_1^{-2}(f/r)^2.
 \qquad (4)
```

若 $a_1$ 或 $r/f$ 至少为 $N^{0.002}$，已有节省。其余情形由 $a_2\ll L_1$ 得

```math
 Y\ge N^{0.025},\qquad Y\le 2B\lesssim N^{13/24},\qquad U^{10}>Y .
```

这里用 $Y\asymp B/(a_1a_2(r/f))$ 和 $0.30-13/48-0.004>0.025$。

当 $|J_\chi|\le U N^{-0.0002}$，(4) 另省 $N^{0.0008}$。在其余部分，先证所占的特征计数乘时间测度至多 $N^{0.004}$ 乘小损失。对 $J_\chi^{10}$ 的系数用约数界。固定模 $f$ 的混合二次矩对长 $H$ 的倍比段给出 $O((fT+H)N^{O(\eta)+o(1)})$ 乘系数平方和。确实放宽到全部特征，用正交后每行只需对相距 $mf$ 的项求和，时间积分至多为 $O(H/(|m|f))$，对角另计。取 $H=U^{10}$，故二十次矩至多 $\lesssim U^{20}$，门槛即给上述测度。

在这一小部分改用 (3) 第二式及 $|J_\chi|\lesssim U$。相对 (4) 多出的因子至多为 $N^{0.004}Y^{-1/3}\le N^{-0.004}$。合并各组，得到

```math
 \mathcal W\lesssim N^{-0.0008}|\mathcal K| J^4 L^2 B.
```

与 $\mathcal P$ 合并即得 (2)，从而证明 (1)。这里的数字是吸收小损失前的预算。下一步须从光滑商恢复原来的移动截点，并在删掉的小分母弧上保留分子相位。

## 核验范围

[DenominatorMoments.lean](../lean/DenominatorMoments.lean) 核验柯西权重、两公因子的化简、极点、导子和大值门槛以及分层代数。解析估计未形式化，完整冻结命题未证。

按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DenominatorMoments.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。
