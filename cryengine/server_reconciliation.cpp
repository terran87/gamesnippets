// Rewind and replay after server correction
void ConServerState::Execute(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for (auto& inp : unackedInputs) {
    simulateInput(inp);
}  // <-- replay
    }
}
