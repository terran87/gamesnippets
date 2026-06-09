# Leveled log output
class Level(Enum):
    def log(Level lv, const char* fmt, ...):
        if lv < minLevel:
            fprintf(logFile, "[%s] ", levelName(lv))  # <-- structured logging
            vfprintf(logFile, fmt, args)
