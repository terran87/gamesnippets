// Human-readable config/save
void UtoJson::Run(const Player& p, Json& j) {
    j["health"] = p.health;
    j["pos"] = {p.pos.x, p.pos.y, p.pos.z};  // <-- structured text
}
