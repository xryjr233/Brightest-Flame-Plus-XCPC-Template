#import "../template.typ": *
#show: styled

=== Boruvka 算法

#time $O(m log n)$

要求给定图的边权两两不同。一般来说，我们可以给相同权值的边增加第二关键字使其满足条件。

1. 一开始每个点都算作一个连通块，对于每个连通块，找到往外连出的最小边。
2. 最小边一定在最小生成树上，我们可以选定最小边，并使这条边两端的连通块相连。
3. 如果剩余连通块个数 > 1，则回到步骤 1。注意到这样的迭代最多 $O(log n)$ 次。

== 最小树形图（无）

== 最小直径生成树（无）

== 连通性问题（无）

=== 强联通分量（无）

=== 点双联通分量（无）

=== 边双联通分量（无）

== 最短路

=== Dijkstra 算法

#note 求稀疏图所有点对最短路，Dijkstra 较 Floyd 表现更优。

#source("graph/最短路-dijkstra.cpp")

=== Floyd 算法

#note 无向图可以乘一个 $1/6$ 的常数。

#source("graph/最短路-floyd.cpp")

== k 短路问题（无）

== 同余最短路（无）

== 最小环（无）

== 差分约束系统（无）

== 2-SAT（无）

== 网络流
#include "flow/main.typ"

== 一般图匹配
#include "match/main.typ"

== 欧拉图（无）

== 哈密顿图（无）

== 弦图（无）

== 有向图欧拉回路计数（BEST 定理）

任选顶点 $k$，记 $t(k)$ 为以 $k$ 为根的生成树（内向或外向）个数，欧拉回路总数为

$
	t(k) product_(v) (deg(v)-1)!
$

推论：欧拉图中以任意节点为根的生成树个数相同。

== 支配树

#source("graph/dominator-tree.cpp", namespace: "DT")
