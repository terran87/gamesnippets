# Human-readable config/save
def to_json(const Player& p, Json& j):
    j["health"] = p.health
    j["pos"] =  # <-- structured text
        p.pos.x, p.pos.y, p.pos.z
