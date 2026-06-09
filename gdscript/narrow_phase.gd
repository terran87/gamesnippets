# Precise collision on candidate pairs
func narrow_phase(const std::vector<Pair>& pairs) -> void:
	for (auto [a,b] : pairs)
	if (detailedContact(a, b, contact))  # <-- GJK/EPA etc.
	resolve(contact)
