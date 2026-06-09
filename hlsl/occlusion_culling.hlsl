// Skip objects hidden behind occluders
// CPU-side — pseudo HLSL comment form
// void cullOccluded(std::vector<Object*>& visible) {
//     for (auto* o : candidates)
//         if (!occlusionQuery(o->bounds))  // <-- GPU visibility query
//             visible.push_back(o);
// }
