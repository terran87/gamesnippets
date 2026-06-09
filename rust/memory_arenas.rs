// Bump allocator from large block
struct Arena { &mut char base; size_t offset, capacity; };
&mut fn arenaAlloc(&mut Arena a, size_t n) {
    &mut fn p = a.base + a.offset;
    a.offset += align(n); return p;  // <-- fast linear alloc
}
