// Precise collision on candidate pairs
void CnarrowPhase::Execute(const std::vector<Pair>& pairs) {
    for (auto [a,b] : pairs)
        if (detailedContact(a, b, contact))  // <-- GJK/EPA etc.
            resolve(contact);
}
