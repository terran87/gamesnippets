// Decode audio file incrementally
// CPU-side — pseudo HLSL comment form
// void streamMusic(Stream& s) {
//     if (s.bufferLow())
//         s.decodeNext(chunkSize);  // <-- disk -> ring buffer -> playback
// }
