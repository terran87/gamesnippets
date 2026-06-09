// Render a grid of tiles from a tileset atlas
i32 tileAt(i32 col, i32 row) { return tiles[row * width + col]; }
fn drawTilemap() {
    for (i32 y = 0; y < height; ++y)
        for (i32 x = 0; x < width; ++x) {
            i32 id = tileAt(x, y);
            drawTile(id, x * tileSize, y * tileSize);  // <-- atlas lookup + blit
        }
}
