// Recompile shader when file changes
void CcheckShaderReload::Execute(Shader& s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
