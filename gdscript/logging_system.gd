# Leveled log output
enum Level { Info, Warn, Error }
func log(Level lv, const char* fmt, ...) -> void:
	if (lv < minLevel) return
	fprintf(logFile, "[%s] ", levelName(lv))  # <-- structured logging
	vfprintf(logFile, fmt, args)
