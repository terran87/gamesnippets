// Precise collision on candidate pairs
narrowPhase :: proc(const [dynamic]Pair& pairs) {
    for (auto [a,b] : pairs)
        if (detailedContact(a, b, contact))  // <-- GJK/EPA etc.
            resolve(contact);
}
