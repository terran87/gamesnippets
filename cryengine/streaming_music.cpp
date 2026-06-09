// Decode audio file incrementally
void CstreamMusic::Execute(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk -> ring buffer -> playback
}
