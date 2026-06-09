// Precise collision on candidate pairs
// CPU-side — pseudo HLSL comment form
// void narrowPhase(const std::vector<Pair>& pairs) {
//     for (auto [a,b] : pairs)
//         if (detailedContact(a, b, contact))  // <-- GJK/EPA etc.
//             resolve(contact);
// }
