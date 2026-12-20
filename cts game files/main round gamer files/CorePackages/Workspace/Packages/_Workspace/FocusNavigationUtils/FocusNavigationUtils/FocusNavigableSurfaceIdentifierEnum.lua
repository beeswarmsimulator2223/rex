-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
-- Decompile time: 0.59 ms

local Parent = (script:FindFirstAncestor("FocusNavigationUtils")).Parent
return {
    ModerationOverlay = "ModerationOverlay",
    CentralOverlay = "CentralOverlay",
    NavBar = "NavBar",
    RouterView = "RouterView",
    SubRouterView = "SubRouterView",
    SearchBar = "SearchBar",
    ContextualMenu = "ContextualMenu",
    PopUp = "PopUp",
    PeekView = "PeekView",
    Auxiliary = "Auxiliary",
    Drawer = "Drawer",
    HeaderView = if not require(Parent.SharedFlags).FFlagAppIaHomeSubTab then nil else "HeaderView",
}