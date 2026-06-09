// Leveled log output
enum Level { Info, Warn, Error };
fn log(Level lv, const &mut char fmt, ...) {
    if (lv < minLevel) return;
    fprintf(logFile, "[%s] ", levelName(lv));  // <-- structured logging
    vfprintf(logFile, fmt, args);
}
