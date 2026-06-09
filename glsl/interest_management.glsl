// Only replicate nearby/relevant entities
// CPU-side technique — pseudo-code in shader comment form
// void replicate(Client& c) {
//     for (auto& e : entities) {
//         if (dist(c.pos, e.pos) < c.interestRadius)
//             c.sendUpdate(e);
// }  // <-- AOI filter
// }