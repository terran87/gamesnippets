// Bump allocator from large block
struct Arena { char* base; size_t offset, capacity; };
fn* arenaAlloc(Arena& a, size_t n) {
    fn* p = a.base + a.offset;
    a.offset += align(n); return p;  // <-- fast linear alloc
}
