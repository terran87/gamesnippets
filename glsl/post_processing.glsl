// Fullscreen pass chain after main render
// CPU-side technique — pseudo-code in shader comment form
// void postProcess(Texture sceneColor) {
//     Texture bloom = extractBright(sceneColor);
//     bloom = blur(bloom, 5);
//     sceneColor = composite(sceneColor, bloom);  // <-- bloom pass
//     sceneColor = tonemap(sceneColor);
//     blitToScreen(sceneColor);
// }