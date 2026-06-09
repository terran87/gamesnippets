# String rewriting for branching structures
def expand(std::string axiom, Rules& r, int iter):  # -> std::string
    for (int i = 0; i < iter; ++i)
    std::string next
    for (char c : axiom) next += r.apply(c)  # <-- F -> F[+F][-F]...
    axiom = next
return axiom
