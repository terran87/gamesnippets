# Recompile shader when file changes
func check_shader_reload(Shader& s) -> void:
	if (fileNewer(s.path, s.compiledTime))
	s.reload(compileFile(s.path))  # <-- live shader edit
