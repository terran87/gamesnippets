# Composable success/fail/running nodes
class BTStatus(Enum):
    def tick_selector(Selector& n):  # -> BTStatus
        for child in n.children:
            if auto s = child->tick(); s != Fail:  # <-- first success
                return s
            return Fail
