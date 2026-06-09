// String rewriting for branching structures
std::string expand(std::string axiom, &mut Rules r, i32 iter) {
    for (i32 i = 0; i < iter; ++i) {
        std::string next;
        for (char c : axiom) next += r.apply(c);  // <-- F . F[+F][-F]...
        axiom = next;
    }
    return axiom;
}
