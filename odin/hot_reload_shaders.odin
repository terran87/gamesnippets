// Recompile shader when file changes
checkShaderReload :: proc(Shader& s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
