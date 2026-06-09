// Finite state machine for enemy AI
// CPU-side technique — pseudo-code in shader comment form
// enum State { Idle, Chase, Attack };
// void updateAI(Enemy& e, float dt) {
//     switch (e.state) {
//         case Idle:   if (seePlayer(e)) e.state = Chase; break;
//         case Chase:  moveToward(e, player.pos); if (inRange(e)) e.state = Attack; break;  // <-- FSM
//         case Attack: attack(e); if (!inRange(e)) e.state = Chase; break;
//     }
// }