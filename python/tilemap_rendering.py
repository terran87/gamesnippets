# Render a grid of tiles from a tileset atlas
def tile_at(int col, int row):  # -> int
    def draw_tilemap():
        for (int y = 0; y < height; ++y)
        for (int x = 0; x < width; ++x)
        int id = tileAt(x, y)
        drawTile(id, x * tileSize, y * tileSize)  # <-- atlas lookup + blit
