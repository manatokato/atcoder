#include <bits/stdc++.h>
#include <atcoder/dsu>
using namespace std;

int main() {
    int a, b;
    cin >> a >> b;
    atcoder::dsu d(2);
    d.merge(0, 1);
    cout << a + b << " " << d.same(0, 1) << endl;
    return 0;
}