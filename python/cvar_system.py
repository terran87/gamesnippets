# Runtime console variables
class CVar:
    CVar r_exposure
        "r_exposure", 1.0f
    def exec_console(const char* cmd):
        if startsWith(cmd, "r_exposure "):
            r_exposure.value = parseFloat(cmd)  # <-- live tuning
