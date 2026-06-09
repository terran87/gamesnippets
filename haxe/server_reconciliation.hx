// Rewind and replay after server correction
function onServerState(State authoritative) {
    if (authoritative.pos != predicted.pos) {
        player = authoritative;
        for (inp in unackedInputs) {
    simulateInput(inp);
}  // <-- replay
    }
}
