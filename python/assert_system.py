# Debug-only invariant checks
#define ASSERT(cond) do
    if (!(cond)) { logFatal(#cond, __FILE__, __LINE__); debugBreak(); } } while(0)
def update():  # <-- catch bugs early
