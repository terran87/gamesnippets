// Push/pop UI screens
void UopenPauseMenu::Run() { uiStack.push(&pauseScreen); }
void UcloseTop::Run() { uiStack.pop(); }
void UdrawMenus::Run() {
    for (auto* m : uiStack) m->draw();  // <-- layered menus
}
