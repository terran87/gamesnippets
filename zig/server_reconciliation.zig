// Rewind and replay after server correction
fn onServerState(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for (unackedInputs) |*const| inp {
    simulateInput(inp);
}  // <-- replay
    }
}
