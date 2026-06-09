// Only replicate nearby/relevant entities
void Ureplicate::Run(Client& c) {
    for (auto& e : entities) {
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
}  // <-- AOI filter
}
