// Reuse instead of allocate/free
// CPU-side — pseudo HLSL comment form
// template<typename T>
// T* Pool<T>::acquire() {
//     if (free.empty()) free.push_back(new T());
//     T* obj = free.back(); free.pop_back();
//     active.push_back(obj); return obj;  // <-- recycle instances
// }
