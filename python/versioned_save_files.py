# Migrate old save formats
def load_save(Reader& r):  # -> SaveData
    int ver = r.readInt()
    if ver == 1:
        return loadV1(r)
    if ver == 2:  # <-- backward compat
        return migrateV1toV2(loadV1(r))
    def unsupported_version(ver):  # -> throw
