// Per-frame temp memory, reset each tick
void* frameAlloc(size_t n) {
    return bumpAlloc(&frameArena, n);
}
void CendFrame::Execute() {
    frameArena.offset = 0;  // <-- wipe all frame temps at once
}
