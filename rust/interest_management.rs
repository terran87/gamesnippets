// Only replicate nearby/relevant entities
fn replicate(&mut Client c) {
    for e in &mut entities {
        if (dist(c.pos, e.pos) < c.interestRadius)
            c.sendUpdate(e);
}  // <-- AOI filter
}
