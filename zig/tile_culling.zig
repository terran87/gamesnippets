// Draw only tiles intersecting camera rect
fn drawVisibleTiles(Camera cam) {
    Rect view = cam.visibleRect();
    for (i32 y = view.y0; y <= view.y1; ++y)
        for (i32 x = view.x0; x <= view.x1; ++x)
            drawTile(x, y);  // <-- screen bounds cull
}
