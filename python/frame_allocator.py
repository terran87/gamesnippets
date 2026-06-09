# Per-frame temp memory, reset each tick
def frame_alloc(size_t n):  # -> void*
    def bump_alloc(&frameArena, n):  # -> return
    def end_frame():
        frameArena.offset = 0  # <-- wipe all frame temps at once
