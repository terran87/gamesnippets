// Recompile shader when file changes
function checkShaderReload(Shader& s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
