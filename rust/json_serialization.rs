// Human-readable config/save
fn toJson(const &mut Player p, &mut Json j) {
    j["health"] = p.health;
    j["pos"] = {p.pos.x, p.pos.y, p.pos.z};  // <-- structured text
}
