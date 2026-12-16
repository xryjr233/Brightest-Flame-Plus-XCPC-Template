int solve(int u, int n, int p = 0) {
    int s = 1;
    for (int v : g[u]) if (v != p && !vis[v]) s += solve(v, n, u);
    if (s <= n / 2) return sz[u] = s;
    vis[u] = true;
    calc(u);
    for (int v : g[u]) if (!vis[v]) solve(v, v == p ? n - s : sz[v]);
    return 0;
}