// Per-frame temp memory, reset each tick
void* frameAlloc(size_t n) {
    return bumpAlloc(&frameArena, n);
}
void endFrame() {
    frameArena.offset = 0;  // <-- wipe all frame temps at once
}
