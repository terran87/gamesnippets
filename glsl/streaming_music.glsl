// Decode audio file incrementally
// CPU-side technique — pseudo-code in shader comment form
// void streamMusic(Stream& s) {
//     if (s.bufferLow())
//         s.decodeNext(chunkSize);  // <-- disk -> ring buffer -> playback
// }