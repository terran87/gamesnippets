// String rewriting for branching structures
// CPU-side technique — pseudo-code in shader comment form
// std::string expand(std::string axiom, Rules& r, int iter) {
//     for (int i = 0; i < iter; ++i) {
//         std::string next;
//         for (char c : axiom) next += r.apply(c);  // <-- F -> F[+F][-F]...
//         axiom = next;
//     }
//     return axiom;
// }