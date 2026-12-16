# 共同整数上的有限傅里叶变换

**第 398 轮，2026-12-17。** 下面单独检验[上轮](397-dual-length.md)两端用相同正整数时的算术权。**不含** $|D_\varpi(l)|^2$，也尚未用迹公式分离谱对角。固定不等的两个允许素数 $u,p$，置 $q=up$， $m=i+j$，

```math
F(l)=P^*_{u,j}(nl\bar M)\overline{P^*_{p,i}(nl\bar M)},\qquad
\widehat F(h)=\sum_{l\bmod q} F(l)e_q(-hl).
```

由三个求和单位同时变号， $\overline{K(t)}=K(-t)$。因此 $F(-l)=(-1)^mF(l)$，且第二处共轭可改为乘 $(-1)^i$。

## 频率的准确系数

定义 $S_u(b)=\sum_{a\ne0\bmod u}e_u(a+b/a)$ 及

```math
C_{u,j}(b)=\frac{S_u(b)+(-1)^j S_u(-b)}2-\frac{1_{j=0}}{u-1}.
```

若 $(h,q)>1$，有 $\widehat F(h)=0$。若 $(h,q)=1$，则

```math
\boxed{\widehat F(h)=(-1)^i
 C_{u,j}\left(\frac{np}{Mh}\right)
 C_{p,i}\left(\frac{nu}{Mh}\right).}
\qquad (1)
```

分数各按本处素数解释。确实，先算 $P^*_{u,j}(c l)$ 的模 $u$ 变换， $c=n/M$。在非零频率 $k$，展开 $K(c l)$ 并先求 $l$，强制两单位之积为 $c/k$，所得 $u S_u(c/k)$ 被归一化中的 $u$ 除掉。再取奇偶投影。偶投影删去 $l=0$ 给 $-1/u$，其余单位上常数修正给 $-1/(u(u-1))$。两项正好合成上式的减项。零频为零，由[原特征投影](395-dual-packet.md)也可直接看出。中国剩余定理使两处频率分别为 $h\bar p,h\bar u$，即得 (1)。

## 长段的消去

对任意固定紧支光滑 $\eta$，支集在正半轴。写

```math
g(l)=V_j(l/D_u;x,T)\overline{V_i(l/D_p;\bar x,T)} .
```

任取 $Z\ge qB^{0.14}$， $\eta(l/Z)$ 限制的和满足

```math
\sum_{l\ge1}F(l)g(l)\eta(l/Z)\ll_A B^{-A}
```

对任意固定 $A$ 成立。证明时可取 [第 384 轮](384-disc-power.md)允许的充分小 $\delta$，也可直接使用下述导数界。上轮移线取固定实部，高阶对数导数的额外损失至多为 $(1+|x|)^b$，因为 $w=s-1-x$， $\widehat f(s)$ 在虚部快速衰减。取小指标线和大指标线分别控制，故片上缩放后的 $b$ 阶导数至多 $O_b(B^{C+b\delta/4})$， $C$ 与 $b$ 无关，且 $Z>D_u+D_p$ 时可多留 $(Z/(D_u+D_p))^{-2}$。这里取 $0 < \delta < 0.2$，判别式阶数相应加大。按模 $q$ 泊松，零频不存在，用平凡界 $|\widehat F(h)|\ll q$，非零频率分部每次获得 $B^{-0.14+\delta/4}$。任选次数即得结论。因 $D_u/q,D_p/q\gg B^{0.2894}$，两个主段均包括在内。

然而 (1) 中的两个参数与[原来的长元细分](353-fine-weyl.md)相同，符号按投影组合。还必须处理 $l$ 接近零的端点，那里不能无代价地反复分部。下一步用周期 Dirichlet 级数检验两列极点配对后的消去。

[DualGram.lean](../lean/DualGram.lean) 的 `B33.dg_center`、`B33.dg_crt`、`B33.dg_kl`、`B33.dg_sign`、`B33.dg_margin`、`B33.dg_odd` 核验均值修正、剩余类分解、模逆方向、奇偶及长度间隔。按[第 1 轮环境](001-signed-overlap.md)执行

```sh
lake env lean -DwarningAsError=true -DautoImplicit=false -DrelaxedAutoImplicit=false lean/DualGram.lean
```

公理限于 `propext`、`Classical.choice`、`Quot.sound`。解析推导未形式化，完整命题未证。
