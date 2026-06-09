// Fullscreen pass chain after main render
// CPU-side — pseudo HLSL comment form
// void postProcess(Texture sceneColor) {
//     Texture bloom = extractBright(sceneColor);
//     bloom = blur(bloom, 5);
//     sceneColor = composite(sceneColor, bloom);  // <-- bloom pass
//     sceneColor = tonemap(sceneColor);
//     blitToScreen(sceneColor);
// }
