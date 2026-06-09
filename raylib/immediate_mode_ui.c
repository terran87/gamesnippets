// Screen-space ortho UI layer (raylib)
void DrawUI(void) {
    rlSetMatrixProjection(MatrixOrtho(0, screenW, screenH, 0, -1, 1));
    for (int i = 0; i < widgetCount; i++)
        DrawRectangleRec(widgets[i].bounds, widgets[i].color);  // <-- HUD on top
}
