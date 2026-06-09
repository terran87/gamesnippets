// Rewind and replay after server correction
// CPU-side — pseudo HLSL comment form
// void onServerState(State authoritative) {
//     if (authoritative.pos != predicted.pos) {
//         player = authoritative;
//         for (auto& inp : unackedInputs) simulateInput(inp);  // <-- replay
//     }
// }
