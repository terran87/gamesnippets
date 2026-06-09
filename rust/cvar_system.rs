// Runtime console variables
struct CVar { f32 value; };
CVar r_exposure{"r_exposure", 1.0f};
fn execConsole(const &mut char cmd) {
    if (startsWith(cmd, "r_exposure "))
        r_exposure.value = parseFloat(cmd);  // <-- live tuning
}
