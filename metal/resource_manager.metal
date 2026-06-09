// Central asset load/cache
// CPU-side — pseudo Metal comment form
// Texture* ResourceMgr::getTexture(const char* path) {
// if (auto it = cache.find(path); it != cache.end()) return it->second;
// auto* t = loadTextureFromDisk(path);
// cache[path] = t; return t;  // <-- reference counted cache
// }
