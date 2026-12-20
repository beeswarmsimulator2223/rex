-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Hooks
-- Decompile time: 0.50 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
return {
    useAppShortcutBarHeight = require(script.useAppShortcutBarHeight),
    useIsStickyShortcutBarEnabled = require(script.useIsStickyShortcutBarEnabled),
    useShortcutBarVisible = (require(AppShortcutBar.Stores.GetShortcutBarStatusStore)(false)).useShortcutBarVisible,
}