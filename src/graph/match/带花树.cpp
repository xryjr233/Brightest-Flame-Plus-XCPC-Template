int n;
vector<int> m, l, r;
vector<vector<int>> g;

void flip(int x, int y) {
    int z = exchange(m[x], y);
    if (m[z] == x) flip(l[x], r[x]), flip(r[x], l[x]);
}

bool aug(int s) {
    vector<int> b(n + 1), q{0, s};
    b[s] = 1;
    for (int i = 1; i < (int)q.size(); ++i) {
        int x = q[i];
        for (int y : g[x]) while (b[y] ? b[x] != b[y] : !b[m[y]]) {
            int k = b[y] ? max(b[x], b[y]) : 0;
            int u = k ? q[k] : y, z = m[u];
            if (!z) return flip(x, y), m[y] = x, true;
            l[z] = x, r[z] = y, b[z] = k ? k : q.size();
            q.push_back(z);
            if (k) replace(b.begin(), b.end(), k, b[l[u]]);
        }
    }
    return false;
}