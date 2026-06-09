// Screen-space ortho UI layer (CryEngine)
void DrawUI() {
    gEnv->pRenderer->Set2DMode(true, screenW, screenH);
    for (auto& w : widgets)
        gEnv->pRenderer->Draw2dImage(w.texture, w.bounds);  // <-- HUD on top
}
