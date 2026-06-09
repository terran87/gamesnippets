// Overlay health, ammo, minimap
drawHUD :: proc(Player& p) {
    drawBar(10, 10, p.health / p.maxHealth);
    drawText(10, 40, std::to_string(p.ammo).c_str());
    drawMinimap(p.pos, world);  // <-- screen-space overlay
}
