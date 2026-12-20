-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.TabNavigation.shouldNavigateTabs
-- Decompile time: 0.36 ms

return function(a1) -- Line: 21; types: a1: table
    if a1.isTabBarVisible and not (a1.tabCount <= 1) then
        return a1.isChatFocused
    end

    return false
end