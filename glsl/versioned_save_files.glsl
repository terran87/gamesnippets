// Migrate old save formats
// CPU-side technique — pseudo-code in shader comment form
// SaveData loadSave(Reader& r) {
//     int ver = r.readInt();
//     if (ver == 1) return loadV1(r);
//     if (ver == 2) return migrateV1toV2(loadV1(r));  // <-- backward compat
//     throw unsupportedVersion(ver);
// }