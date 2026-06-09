# Precise collision on candidate pairs
def narrow_phase(const std::vector<Pair>& pairs):
    for (auto [a,b] : pairs)
    if detailedContact(a, b, contact):  # <-- GJK/EPA etc.
        resolve(contact)
