// Composable success/fail/running nodes
// CPU-side technique — pseudo-code in shader comment form
// enum BTStatus { Success, Fail, Running };
// BTStatus tickSelector(Selector& n) {
//     for (auto* child : n.children)
//         if (auto s = child->tick(); s != Fail) return s;  // <-- first success
//     return Fail;
// }