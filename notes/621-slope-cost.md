# 变化斜率的代价与完整相位的四次矩

**第 621 轮，2026-12-19。** 把[上轮](620-fibre-windows.md)用于同时变化的行斜率。先看调制如何在一段内共用，再检验[第 517 轮](517-integer-row.md)真实第二列的相位，最后把小模数放回去。以下均保持原参数窗。完整相位矩阵的四次矩给出一个不同的检验方法。

## 用区间端点控制连续变化

固定上轮的 $`\xi,c_w`$，令 $`D_\theta(I,J;\rho)=R-M`$。设预定的频率集 $`\Theta`$ 可用 $`P`$ 个半径 $`1/H`$ 的圆弧覆盖。则

```math
 \sum_{\rho\ne0}\sup_{\theta\in\Theta}\max_{I,J}
 |D_\theta(I,J;\rho)|^2\ll_\circ P H\sum_w |c_w|^2. \qquad (1)
```

对每个弧心 $`\theta_0`$，把原和与主项的差写成按行求和。由上轮的主项公式，换到 $`\theta`$ 时每行只多一个因子 $`e((\theta-\theta_0)h)`$。这个因子在行盒内总变差至多 $`O_\circ(1)`$。分部求和后用弧心处的区间最大值，平方再对弧心求和即可。此处即使余类决定所用的弧心及弧内位置也成立。对 $`|c_w|\le1`$，通过[第 618 轮](618-incidence-tail.md)的一种充分条件是 $`P B^{2\delta}\le B^{0.6}`$，以便把误差超过 $`R_q(\rho)B^{-\delta}`$ 的部分移出。

## 真实斜率的覆盖代价

固定小模数对。大素数上的第二列字符为 $`e_q(c/(hw))`$，其中 $`c`$ 为单位。因 $`\rho=h^2w`$，它等于 $`e_q(ch/\rho)`$，所以斜率为 $`(c/\rho\bmod q)/q`$。取 $`a=c_{\rm par}=\gamma=0`$ 的中心满盒，$`H=B^{51},K=B^{40},Q=B^{85}`$，这里 $`c_{\rm par}`$ 指长度损失参数。对任何满足第 618 轮式 (1) 的删除集合，按柯西，损失的行列坐标数至多

```math
 O_\circ\big(\sqrt{Q H K B^{0.6}}\big)\ll_\circ HK B^{-2.69}.
```

可把偏离主值的余类也加进去。保留的每个原像大小至多 $`O_\circ(HK/Q)`$，故仍有 $`Q B^{-o(1)}`$ 量级的不同余类。斜率互异，每个弧至多容纳 $`O(1+q/H)`$ 个。覆盖它们至少要 $`H B^{-o(1)}`$ 个弧。**按整段行宽逐弧支付 (1) 的办法超支。** 这个计数没有给变化斜率的实际方差下界。

## 完整的第二列不能预先用低秩表代替

令 $`m=qv`$，$`v\asymp L`$ 为第二列小模数，$`C`$ 为模 $`m`$ 的任意单位。定义矩阵

```math
 T_{h,w}={\bf1}_{(hw,m)=1}\,e_m(C/(hw)),\qquad
 \mathcal A V=\frac1{QL}\sum_{q,v} V_{qv}.
```

非单位位置直接置零。这里的 $`q`$ 仍是素数，$`v`$ 可放宽到整个整数段。用 $`\|T\|_4^4=\mathrm{tr}((T^*T)^2)`$ 表示四次奇异值和。得到

```math
 \boxed{\mathcal A\sup_C\|T\|_4^4\ll_\circ K H^2.} \qquad (2)
```

对长度 $`D=H,K`$ 的有符号盒，记 $`E_D(m)`$ 为四个单位的倒数两两相加同余的解数。按[第 563 轮](563-two-divisors.md)的整除方法，

```math
 \mathcal A E_D(m)\ll_\circ D^2+D^4/(QL).
```

有理等式时，各素数最高赋值至少重复两次，最小公倍数至多 $`O_\circ(D^2)`$，每种只有约数级种拆法。有理差非零时，固定四项后，清分母所得整数同时限制 $`q,v`$，仍只有约数级种选择。这里 $`K^2\ll Q`$，$`H^2/(QL)>B^{0.87}`$。

展开 $`\|T\|_4^4`$，按 $`f=\bar w-\bar w'\bmod m`$ 求和，重数为 $`n(f)`$。对重数和内和的平方用柯西，再用 $`C`$ 是单位及完整正交，得

```math
 \|T\|_4^4
 =\sum_f n(f)\left|\sum_h^{*}e_m(C f/h)\right|^2
 \le\sqrt{E_K(m)\,m E_H(m)} .
```

右侧与单位无关。对 $`q,v`$ 再用柯西即得 (2)。任意删行删列或两侧乘对角收缩仍成立。不能随元素任意删点。

若 $`A_{qv}`$ 秩至多 $`r`$，投影到其像空间的正交投影记为 $`P_A`$。由投影最佳逼近和迹柯西，

```math
 \|T\|_{\rm HS}^2-\|T-A_{qv}\|_{\rm HS}^2
 \le \|P_A T\|_{\rm HS}^2\le\sqrt r\,\|T\|_4^2.
```

因此平均可回收的平方质量至多 $`O_\circ(H\sqrt{rK})`$。满盒按所有 $`v`$ 平均时总平方质量为 $`HK B^{-o(1)}`$ 量级，因两列只需去掉非单位，按容斥和素数数目即可。故 $`r\le K B^{-\eta}`$ 对任何固定 $`\eta>0`$ 都不够回收固定比例。即使选择依赖 $`q,v,C`$ 也受此限。这里排除的是先在全表上作低秩均方逼近。只逼近若干投影或直接估带符号和仍可行。

在 112 组小模数和单位上核对了完整四次矩比较，正交等式的最大相对误差低于 $`2\cdot10^{-15}`$。另查 24160 次行斜率代入。这些只验证有限恒等式。

下一步保留 (2) 的算子范数后果，回到未删余类的整个平方。在乘法特征展开中，一个特征固定后两列相位表可直接相乘，检验能否同时移出一批预定特征。

[SlopeCostB.lean](../lean/SlopeCostB.lean) 的 `B33.bslcost_shift`、`B33.bslcost_abel`、`B33.bslcost_delta`、`B33.bslcost_cover`、`B33.bslcost_rank`、`B33.bslcost_window`、`B33.bfullrank_energy`、`B33.bfullrank_trace`、`B33.bfullrank_sizes` 核验斜率换元、分部求和、覆盖与质量比较、低秩误差、中心窗与全窗能量预算。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/SlopeCostB.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
