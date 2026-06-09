// Per-frame temp memory, reset each tick
&mut fn frameAlloc(size_t n) {
    return bumpAlloc(&frameArena, n);
}
fn endFrame() {
    frameArena.offset = 0;  // <-- wipe all frame temps at once
}
