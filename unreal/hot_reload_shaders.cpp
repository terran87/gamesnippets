// Recompile shader when file changes
void UcheckShaderReload::Run(Shader& s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
