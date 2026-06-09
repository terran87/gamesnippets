# Grid slots with drag/drop
func inventory_ui(Inventory& inv, Input& in) -> void:
	if (in.mouseDown && slotAt(in.mx, in.my))
	dragItem = inv.slots[slot]  # <-- pick up
	if (in.mouseUp && targetSlot)
	inv.swap(dragSlot, targetSlot)  # <-- drop
