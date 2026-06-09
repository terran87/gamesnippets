// Precise collision on candidate pairs
function narrowPhase(const Array<Pair>& pairs) {
    for (auto [a,b] : pairs)
        if (detailedContact(a, b, contact))  // <-- GJK/EPA etc.
            resolve(contact);
}
