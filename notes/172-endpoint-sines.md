# 把两个精确分母的相关写成两端的正弦和

**第 172 轮，2026-12-16。** [上一轮](171-denom-localization.md)将两个分母限制在各自的上端。这里先在每个公共素数处分开两侧，再把短区间上的相关换成两份模逆正弦和。两份的符号相同，频率只需取到两分母乘积除以 $n$ 再乘对数幂。

## 在公共素数处分配

沿用上一轮的外层求和及权。令 $s=pD,t=qJ,g=(s,t)$， $R_d$ 表示 Ramanujan 和。先取 $x=s/g,y=t/g,f=1$，系数 $\lambda=1$。对每枚素数 $\ell\mid g$ 按下表任取一列，把它乘入该列所指的变量，并用表内因子乘 $\lambda$。零系数忽略。

| 条件 | 乘入 $x$ | 乘入 $y$ | 乘入 $f$ |
| --- | --- | --- | --- |
| $\ell\mid n$ | $\ell-2$ | $0$ | $\ell-1$ |
| $\ell\nmid n$ | $-1$ | $-1$ | $-1$ |

记分配的合计为 $\sum_{\mathcal A}$。对任意整数 $m$，有

```math
R_s(m)R_t(n-m)=\sum_{\mathcal A}\lambda R_x(m)R_y(n-m),
\quad (x,y)=1,\quad M=xy=\frac{st}{gf}.
```

这是因为 $R_\ell(m)=\ell\mathbf1_{\ell\mid m}-1$。当 $\ell\mid n$ 时两个局部因子相等，平方化为常数项与一次项。当 $\ell\nmid n$ 时，两个整除指示不能同时为一，乘积为 $-1-R_\ell(m)-R_\ell(n-m)$。特别是 $2\mid g$ 且 $n$ 偶时，二只能分到 $f$。原两分母均平方自由，故逐素数相乘即可。这里 $M$ 是原最小公倍数除以 $f$，不一定等于原最小公倍数。

## 频率公式

写 $L=\log n$， $b=\lfloor n/L^{100}\rfloor$， $j=\lceil L\rceil$， $e(u)=\exp(2\pi\mathrm i u)$，置

```math
\Phi(u)=\frac1{2b+1}\sum_{a=-b}^{b}e(au).
```

它是实偶函数。在上一轮的公式中，把内和 $\sum_{0 < m < n}R_s(m)R_t(n-m)/(st)$ 换成

```math
\boxed{\displaystyle
\sum_{\mathcal A}\frac{\lambda}{\pi gf}
\sum_{\substack{1\le k\le M L^{102}/n\\(k,M)=1}}
\frac{\Phi(k/M)^j}{k}
\left(
\sin\frac{2\pi nk\bar y}{x}+
\sin\frac{2\pi nk\bar x}{y}
\right).}
```

$\bar y$ 为模 $x$ 的逆元， $\bar x$ 为模 $y$ 的逆元。误差在乘原权合计后为 $o(n)$。由上一轮， $M\le n^{1.2105}$，故 $k\le n^{0.2105}L^{102}$。两个模数都保留了各自标记的全部素数，零频不会出现。

## 端点如何处理

先在未分配的乘积上做平滑。把对 $0 < m < n$ 的求和改为对 $0\le m < n$ 求和，再将自变量 $m$ 平移一个随机整数。平移量是一枚在 $0,1$ 上均匀的变量与 $j$ 枚在 $[-b,b]$ 中均匀取整数的变量之和，各自独立。两因子同时使用平移后的同一个 $m$。

新旧权都在零与一之间，只在两端各 $O(nL^{-99})$ 个整数上可能不同。对 $m\ne0,n$，由上一轮的 $H$ 界，带原权的总绝对值为

```math
\ll L^6\tau(|m|)\tau(|n-m|).
```

这里沿用每一分母的表示数有界、两个标记对数和两个 $A_U$ 各至多 $O(L)$。即使 $m$ 落在原窗以外，两个绝对值也都不超过 $2n$。由柯西及 $\sum_{v\le2n}\tau(v)^4\ll nL^{15}$，端段总误差为 $O(nL^{6+15/2-99/2})$。两个例外点上，用 $|R_d(0)|/d\le1$ 及另一边的 $H(n)$，合计至多 $n^{0.641+o(1)}$。

## 合并两个原始频率

分配后，取 $a\bmod x,c\bmod y$ 两个单位类，按

```math
k\equiv ay-cx\pmod M
```

合并。因 $(x,y)=1$，这是到模 $M$ 单位类的双射， $a\equiv k\bar y\pmod x$， $c\equiv-k\bar x\pmod y$。取 $-M/2 < k\le M/2$。对充分大的 $n$ 有 $M>2$，所以可以两两配对。

令 $z=e(k/M)$。平移给出 $(1+z)\Phi(k/M)^j/2$。再乘 $e(nc/y)$ 并合计几何级数，除去 $\Phi(k/M)^j$ 后得到

```math
\frac{1+z}{2(z-1)}
\left(e(nk\bar y/x)-e(-nk\bar x/y)\right).
```

因 $(1+z)/(z-1)=-\mathrm i\cot(\pi k/M)$，配上 $-k$ 后恰好得到两份正弦之和乘 $\cot(\pi k/M)$。这里的半权端点避免了另一个余弦差。

当 $|k|> ML^{102}/n$，几何和界给出 $|\Phi(k/M)|\ll M/(b|k|)\ll L^{-2}$。取 $j$ 次方可省任意固定幂次。其余变量数、权和余切都至多为多项式大小，因此可删去这段。

在保留的正频率上， $\cot(\pi k/M)=M/(\pi k)+O(1)$。分配后 $\sum_{\mathcal A}|\lambda|\le 2^{\omega(g)}g=n^{o(1)}$，这里用了上一轮对 $g$ 的截断。原分母表示数有界，且 $\sum_{s,t\le n}1/(st)\ll L^2$，故用 $O(1)$ 估余项的总误差至多 $n^{0.2105+o(1)}$。以 $M/(st)=1/(gf)$ 代入即得公式。

## 核验范围

[EndpointSines.lean](../lean/EndpointSines.lean) 核验公共素数规则、偶数的二因子、系数与分母、频率同余、几何和及两个符号的复指数合并。按[第 1 轮环境](001-signed-overlap.md)在仓库根目录执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/EndpointSines.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。[小参数检验](../scripts/endpoint_sines.py)用 `python -B scripts/endpoint_sines.py` 运行。两互素初始因子取 $2,3,5,7,11$ 中不同的两枚，公因子取 $1,2,3,5,6,10,15$ 中与两者互素的数， $2\le n\le21$， $b=1,j=2$。共 1480 组的局部分配整数等式全部相符，未截频的余切公式最大绝对误差小于 $10^{-12}$。这是浮点对照。平滑、截频和完整解析归约未形式化。仍缺正弦和的带符号估计，完整冻结命题未证。
