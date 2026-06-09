# Runtime console variables
class CVar { float value; }:
	CVar r_exposure{"r_exposure", 1.0f}
	func exec_console(const char* cmd) -> void:
		if (startsWith(cmd, "r_exposure "))
		r_exposure.value = parseFloat(cmd)  # <-- live tuning
