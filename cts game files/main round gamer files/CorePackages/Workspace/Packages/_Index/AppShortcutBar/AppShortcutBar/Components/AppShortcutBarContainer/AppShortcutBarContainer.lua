-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Components.AppShortcutBarContainer.AppShortcutBarContainer
-- Decompile time: 1.69 ms

local AppShortcutBar_2 = script:FindFirstAncestor("AppShortcutBar")
local Parent = AppShortcutBar_2.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local AppShortcutBar = require(AppShortcutBar_2.Components.AppShortcutBar)
local AppStickyShortcutBar = require(AppShortcutBar_2.Components.AppStickyShortcutBar)
local useAppShortcutBarProps = require(script.Parent.useAppShortcutBarProps)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local FFlagEnableStickyShortcutBarOnAllPlatforms = (require(Parent.SharedFlags)).FFlagEnableStickyShortcutBarOnAllPlatforms

function AppShortcutBarContainer(a1)
    -- Line: 18
    -- upvalues: useAppShortcutBarProps (val), useAppPolicy (val), FFlagEnableStickyShortcutBarOnAllPlatforms (val)
    -- upvalues: React (val), AppStickyShortcutBar (val), Cryo (val), AppShortcutBar (val)
    -- types: a1: table
    local v1 = useAppShortcutBarProps()

    if not useAppPolicy(function(a1) -- Line: 21
            return a1.getStickyShortcutBarEnabled()
        end)
        and not FFlagEnableStickyShortcutBarOnAllPlatforms then
        return React.createElement(AppShortcutBar, v1)
    end

    return React.createElement(
        AppStickyShortcutBar,
        if not FFlagEnableStickyShortcutBarOnAllPlatforms then
            v1
        else
            Cryo.Dictionary.join(
                v1,
                {isLeftNavVisible = a1.isLeftNavVisible, currentPage = a1.currentPage}
            )
    )
end

return AppShortcutBarContainer