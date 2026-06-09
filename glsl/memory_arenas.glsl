// Bump allocator from large block
// CPU-side technique — pseudo-code in shader comment form
// struct Arena { char* base; size_t offset, capacity; };
// void* arenaAlloc(Arena& a, size_t n) {
//     void* p = a.base + a.offset;
//     a.offset += align(n); return p;  // <-- fast linear alloc
// }