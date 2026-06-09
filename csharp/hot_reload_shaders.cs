// Recompile shader when file changes
void checkShaderReload(ref Shader s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
