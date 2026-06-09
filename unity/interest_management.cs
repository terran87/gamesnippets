// Only replicate nearby/relevant entities
void replicate(Client& c) {
    foreach (var e in entities) {
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
}  // <-- AOI filter
}
