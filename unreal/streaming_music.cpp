// Decode audio file incrementally
void UstreamMusic::Run(Stream& s) {
    if (s.bufferLow())
        s.decodeNext(chunkSize);  // <-- disk -> ring buffer -> playback
}
