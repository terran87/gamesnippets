// Overlap fires events, no physical response
// CPU-side technique — pseudo-code in shader comment form
// void checkTriggers(Player& p) {
//     for (auto& t : triggers) {
//         if (contains(t.bounds, p.pos) && !t.wasInside)
//             dispatch("OnEnter", t.id);
// }  // <-- event only
// }