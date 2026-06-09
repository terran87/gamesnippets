// Leveled log output
// CPU-side — pseudo HLSL comment form
// enum Level { Info, Warn, Error };
// void log(Level lv, const char* fmt, ...) {
//     if (lv < minLevel) return;
//     fprintf(logFile, "[%s] ", levelName(lv));  // <-- structured logging
//     vfprintf(logFile, fmt, args);
// }
