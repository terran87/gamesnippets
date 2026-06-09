// Recompile shader when file changes
fn checkShaderReload(&mut Shader s) {
    if (fileNewer(s.path, s.compiledTime))
        s.reload(compileFile(s.path));  // <-- live shader edit
}
