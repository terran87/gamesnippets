// Runtime console variables
struct CVar { float value; };
CVar r_exposure{"r_exposure", 1.0f};
void UexecConsole::Run(const char* cmd) {
    if (startsWith(cmd, "r_exposure "))
        r_exposure.value = parseFloat(cmd);  // <-- live tuning
}
