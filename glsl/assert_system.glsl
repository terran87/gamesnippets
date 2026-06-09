// Debug-only invariant checks
// CPU-side technique — pseudo-code in shader comment form
// #define ASSERT(cond) do { if (!(cond)) { logFatal(#cond, __FILE__, __LINE__); debugBreak(); } } while(0)
// void update() { ASSERT(player.health >= 0); }  // <-- catch bugs early