// Swap read/write buffers each frame
fn swap(&mut TransformBuffer b) {
    std::swap(b.read, b.write);  // <-- sim writes one, render reads other
}
