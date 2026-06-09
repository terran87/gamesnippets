# Recompile shader when file changes
def check_shader_reload(Shader& s):
    if fileNewer(s.path, s.compiledTime):
        s.reload(compileFile(s.path))  # <-- live shader edit
