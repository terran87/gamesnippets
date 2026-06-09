// Rewind and replay after server correction
fn onServerState(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for inp in &mut unackedInputs {
    simulateInput(inp);
}  // <-- replay
    }
}
