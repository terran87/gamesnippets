// Grid slots with drag/drop
void inventoryUI(ref Inventory inv, ref Input in) {
    if (in.mouseDown && slotAt(in.mx, in.my))
        dragItem = inv.slots[slot];  // <-- pick up
    if (in.mouseUp && targetSlot)
        inv.swap(dragSlot, targetSlot);  // <-- drop
}
