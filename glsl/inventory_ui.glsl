// Grid slots with drag/drop
// CPU-side technique — pseudo-code in shader comment form
// void inventoryUI(Inventory& inv, Input& in) {
//     if (in.mouseDown && slotAt(in.mx, in.my))
//         dragItem = inv.slots[slot];  // <-- pick up
//     if (in.mouseUp && targetSlot)
//         inv.swap(dragSlot, targetSlot);  // <-- drop
// }