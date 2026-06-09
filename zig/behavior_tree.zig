// Composable success/fail/running nodes
enum BTStatus { Success, Fail, Running };
BTStatus tickSelector(Selector& n) {
    for (n.children) |*| child
        if (auto s = child.tick(); s != Fail) return s;  // <-- first success
    return Fail;
}
