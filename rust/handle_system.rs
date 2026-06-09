// Safe indirect references (no dangling pointers)
type Handle = u32;
struct Slot { u32 gen; &mut Mesh ptr; };
&mut Mesh resolve(Handle h) {
    &mut auto s = slots[index(h)];
    if (s.gen != generation(h)) return null;  // <-- generational handle
    return s.ptr;
}
