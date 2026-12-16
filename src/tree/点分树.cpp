int solve(int u, int n, int f = -1, int p = 0) {
    int s = 1;
    for (int v : g[u]) if (v != p && !fa[v]) s += solve(v, n, f, u);
    if (s <= n / 2) return sz[u] = s;
    fa[u] = f;
    calc(u, n);
    for (int v : g[u]) if (!fa[v]) solve(v, v == p ? n - s : sz[v], u);
    return 0;
}