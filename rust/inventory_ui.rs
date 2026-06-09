// Grid slots with drag/drop
fn inventoryUI(&mut Inventory inv, &mut Input in) {
    if (in.mouseDown && slotAt(in.mx, in.my))
        dragItem = inv.slots[slot];  // <-- pick up
    if (in.mouseUp && targetSlot)
        inv.swap(dragSlot, targetSlot);  // <-- drop
}
