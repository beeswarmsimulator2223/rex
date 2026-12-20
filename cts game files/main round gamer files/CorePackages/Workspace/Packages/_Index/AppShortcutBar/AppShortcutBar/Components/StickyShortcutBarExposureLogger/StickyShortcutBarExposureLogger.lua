-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.StickyShortcutBarExposureLogger.StickyShortcutBarExposureLogger
-- Decompile time: 0.81 ms

local AppShortcutBar = script:FindFirstAncestor("AppShortcutBar")
local useIsStickyShortcutBarEnabled = require(AppShortcutBar.Hooks.useIsStickyShortcutBarEnabled)
local useStickyShortcutBarExposureLogging = require(AppShortcutBar.Hooks.useStickyShortcutBarExposureLogging)

return function(a1)
    -- Line: 10
    -- upvalues: useIsStickyShortcutBarEnabled (val), useStickyShortcutBarExposureLogging (val)
    -- types: a1: table
    useStickyShortcutBarExposureLogging((useIsStickyShortcutBarEnabled(a1.currentPage)))
    return nil
end