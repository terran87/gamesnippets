// Reuse instead of allocate/free

&mut T Pool<T>::acquire() {
    if (free.empty()) free.push_back(new T());
    &mut T obj = free.back(); free.pop_back();
    active.push_back(obj); return obj;  // <-- recycle instances
}
