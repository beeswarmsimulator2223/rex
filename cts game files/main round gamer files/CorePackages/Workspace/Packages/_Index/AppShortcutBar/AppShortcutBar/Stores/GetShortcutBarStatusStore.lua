-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Stores.GetShortcutBarStatusStore
-- Decompile time: 0.42 ms

local Parent = script:FindFirstAncestor("AppShortcutBar").Parent
local Signals = require(Parent.Signals)
local createShortcutBarStatusStore = require(script.createShortcutBarStatusStore)

if require(Parent.SharedFlags).FFlagEnableStickyShortcutBarOnAllPlatforms then
    return require(Parent.AppShortcutBarStore).GetShortcutBarStatusStore
end

return Signals.createComputed(createShortcutBarStatusStore)