// Rewind and replay after server correction
onServerState :: proc(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for &inp in unackedInputs {
    simulateInput(inp);
}  // <-- replay
    }
}
