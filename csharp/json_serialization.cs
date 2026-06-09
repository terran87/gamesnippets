// Human-readable config/save
void toJson(const ref Player p, ref Json j) {
    j["health"] = p.health;
    j["pos"] = {p.pos.x, p.pos.y, p.pos.z};  // <-- structured text
}
