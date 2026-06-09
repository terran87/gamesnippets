// Swap read/write buffers each frame
void swap(ref TransformBuffer b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
