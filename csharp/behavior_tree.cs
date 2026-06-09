// Composable success/fail/running nodes
enum BTStatus { Success, Fail, Running };
BTStatus tickSelector(ref Selector n) {
    foreach (var child in n.children)
        if (auto s = child.tick(); s != Fail) return s;  // <-- first success
    return Fail;
}
