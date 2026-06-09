# Safe indirect references (no dangling pointers)
# using Handle = uint32_t
class Slot:
    def resolve(Handle h):  # -> Mesh*
        auto& s = slots[index(h)]
        if s.gen != generation(h):  # <-- generational handle
            return nullptr
        return s.ptr
