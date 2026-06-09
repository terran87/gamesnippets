// Only replicate nearby/relevant entities
fn replicate(Client& c) {
    for (entities) |*const| e {
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
}  // <-- AOI filter
}
