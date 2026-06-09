// Only replicate nearby/relevant entities
void Creplicate::Execute(Client& c) {
    for (auto& e : entities) {
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
}  // <-- AOI filter
}
