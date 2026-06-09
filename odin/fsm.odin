// Finite state machine for enemy AI
enum State { Idle, Chase, Attack };
updateAI :: proc(Enemy& e, f32 dt) {
    switch (e.state) {
        case Idle:   if (seePlayer(e)) e.state = Chase; break;
        case Chase:  moveToward(e, player.pos); if (inRange(e)) e.state = Attack; break;  // <-- FSM
        case Attack: attack(e); if (!inRange(e)) e.state = Chase; break;
    }
}
