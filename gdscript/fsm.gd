# Finite state machine for enemy AI
enum State { Idle, Chase, Attack }
func update_ai(Enemy& e, float dt) -> void:
	switch (e.state)
	case Idle:   if (seePlayer(e)) e.state = Chase; break
	case Chase:  moveToward(e, player.pos); if (inRange(e)) e.state = Attack; break  # <-- FSM
	case Attack: attack(e); if (!inRange(e)) e.state = Chase; break
