# Bump allocator from large block
class Arena:
    def arena_alloc(Arena& a, size_t n):  # -> void*
        void* p = a.base + a.offset
        a.offset += align(n); return p  # <-- fast linear alloc
