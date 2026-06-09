// Leveled log output
enum Level { Info, Warn, Error };
void Clog::Execute(Level lv, const char* fmt, ...) {
    if (lv < minLevel) return;
    fprintf(logFile, "[%s] ", levelName(lv));  // <-- structured logging
    vfprintf(logFile, fmt, args);
}
