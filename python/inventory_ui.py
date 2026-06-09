# Grid slots with drag/drop
def inventory_ui(Inventory& inv, Input& in):
    if in.mouseDown  and  slotAt(in.mx, in.my):
        dragItem = inv.slots[slot]  # <-- pick up
        if in.mouseUp  and  targetSlot:
            inv.swap(dragSlot, targetSlot)  # <-- drop
