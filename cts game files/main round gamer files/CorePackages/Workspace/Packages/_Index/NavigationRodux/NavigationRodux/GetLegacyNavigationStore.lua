-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NavigationRodux.NavigationRodux.GetLegacyNavigationStore
-- Decompile time: 0.83 ms

local NavigationRodux = script:FindFirstAncestor("NavigationRodux")
local Parent = NavigationRodux.Parent
local Signals = require(Parent.Signals)
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local createLegacyNavigationStore = require(NavigationRodux.createLegacyNavigationStore)

return Signals.createComputed(function()
    -- Line: 8
    -- upvalues: createLegacyNavigationStore (val), RobloxAppNavigation (val)
    return createLegacyNavigationStore(RobloxAppNavigation.AppNavigationRegistry.get())
end)