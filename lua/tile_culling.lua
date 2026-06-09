-- Draw only tiles intersecting camera rect
function drawVisibleTiles(Camera cam) 
    Rect view = cam.visibleRect();
    for (int y = view.y0; y <= view.y1; ++y)
        for (int x = view.x0; x <= view.x1; ++x)
            drawTile(x, y);  -- <-- screen bounds cull
