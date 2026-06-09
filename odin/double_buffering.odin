// Swap read/write buffers each frame
swap :: proc(TransformBuffer& b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
