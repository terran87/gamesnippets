// Runtime console variables
struct CVar { Float value; };
CVar r_exposure{"r_exposure", 1.0f};
function execConsole(const char* cmd) {
    if (startsWith(cmd, "r_exposure "))
        r_exposure.value = parseFloat(cmd);  // <-- live tuning
}
