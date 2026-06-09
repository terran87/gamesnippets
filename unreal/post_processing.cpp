// Fullscreen pass chain after main render
void UpostProcess::Run(Texture sceneColor) {
    Texture bloom = extractBright(sceneColor);
    bloom = blur(bloom, 5);
    sceneColor = composite(sceneColor, bloom);  // <-- bloom pass
    sceneColor = tonemap(sceneColor);
    blitToScreen(sceneColor);
}
