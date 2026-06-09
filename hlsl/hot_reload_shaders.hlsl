// Recompile shader when file changes
// CPU-side — pseudo HLSL comment form
// void checkShaderReload(Shader& s) {
//     if (fileNewer(s.path, s.compiledTime))
//         s.reload(compileFile(s.path));  // <-- live shader edit
// }
