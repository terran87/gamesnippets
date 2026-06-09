// Runtime console variables
struct CVar { f32 value; };
CVar r_exposure{"r_exposure", 1.0f};
execConsole :: proc(const char* cmd) {
    if (startsWith(cmd, "r_exposure "))
        r_exposure.value = parseFloat(cmd);  // <-- live tuning
}
