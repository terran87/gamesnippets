// Leveled log output
enum Level { Info, Warn, Error };
function log(Level lv, const char* fmt, ...) {
    if (lv < minLevel) return;
    fprintf(logFile, "[%s] ", levelName(lv));  // <-- structured logging
    vfprintf(logFile, fmt, args);
}
