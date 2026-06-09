// Rewind and replay after server correction
void onServerState(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        foreach (var inp in unackedInputs) {
    simulateInput(inp);
}  // <-- replay
    }
}
