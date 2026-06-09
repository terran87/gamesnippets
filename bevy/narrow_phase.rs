// Precise collision on candidate pairs
fn narrowPhase(const Vec<Pair>& pairs) {
    for (auto [a,b] : pairs)
        if (detailedContact(a, b, contact))  // <-- GJK/EPA etc.
            resolve(contact);
}
