// Central asset load/cache
&mut Texture ResourceMgr::getTexture(const &mut char path) {
    if (auto it = cache.find(path); it != cache.end()) return it.second;
    &mut auto t = loadTextureFromDisk(path);
    cache[path] = t; return t;  // <-- reference counted cache
}
