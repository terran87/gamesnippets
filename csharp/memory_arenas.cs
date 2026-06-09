// Bump allocator from large block
struct Arena { char base; size_t offset, capacity; };
void arenaAlloc(ref Arena a, size_t n) {
    void p = a.base + a.offset;
    a.offset += align(n); return p;  // <-- fast linear alloc
}
