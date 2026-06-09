// Render a grid of tiles from a tileset atlas
Int tileAt(Int col, Int row) { return tiles[row * width + col]; }
function drawTilemap() {
    for (Int y = 0; y < height; ++y)
        for (Int x = 0; x < width; ++x) {
            Int id = tileAt(x, y);
            drawTile(id, x * tileSize, y * tileSize);  // <-- atlas lookup + blit
        }
}
