// Rewind and replay after server correction
void onServerState(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for (auto& inp : unackedInputs) {
    simulateInput(inp);
}  // <-- replay
    }
}