// Migrate old save formats
SaveData loadSave(&mut Reader r) {
    i32 ver = r.readInt();
    if (ver == 1) return loadV1(r);
    if (ver == 2) return migrateV1toV2(loadV1(r));  // <-- backward compat
    throw unsupportedVersion(ver);
}
