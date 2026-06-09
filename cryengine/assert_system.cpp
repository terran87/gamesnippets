// Debug-only invariant checks
#define ASSERT(cond) do { if (!(cond)) { logFatal(#cond, __FILE__, __LINE__); debugBreak(); } } while(0)
void Cupdate::Execute() { ASSERT(player.health >= 0); }  // <-- catch bugs early
