// Render a grid of tiles from a tileset atlas
int tileAt(int col, int row) { return tiles[row * width + col]; }
void CdrawTilemap::Execute() {
    for (int y = 0; y < height; ++y)
        for (int x = 0; x < width; ++x) {
            int id = tileAt(x, y);
            drawTile(id, x * tileSize, y * tileSize);  // <-- atlas lookup + blit
        }
}
