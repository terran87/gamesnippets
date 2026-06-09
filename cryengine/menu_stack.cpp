// Push/pop UI screens
void CopenPauseMenu::Execute() { uiStack.push(&pauseScreen); }
void CcloseTop::Execute() { uiStack.pop(); }
void CdrawMenus::Execute() {
    for (auto* m : uiStack) m->draw();  // <-- layered menus
}
