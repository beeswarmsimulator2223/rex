-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Drawer.Drawer.Components.DrawerContainer
-- Decompile time: 1.55 ms

local Drawer_2 = script:FindFirstAncestor("Drawer")
local CoreGui = game:GetService("CoreGui")
local Parent = Drawer_2.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local Drawer = require(script.Parent.Drawer)

require(script.Parent.Parent.Types)

local FFlagFixOverlayTopInsetForDeviceSafeInsets = (require(Parent.SharedFlags)).FFlagFixOverlayTopInsetForDeviceSafeInsets

return React.memo(function(a1)
    -- Line: 11
    -- upvalues: ReactRoblox (val), React (val), FFlagFixOverlayTopInsetForDeviceSafeInsets (val), Drawer (val)
    -- upvalues: CoreGui (val)
    local createPortal = ReactRoblox.createPortal
    local v1 = {}
    local createElement = React.createElement
    local v2 = {
        ClipToDeviceSafeArea = false,
        IgnoreGuiInset = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        DisplayOrder = a1.displayOrder,
    }
    v2.ScreenInsets = if not FFlagFixOverlayTopInsetForDeviceSafeInsets then
        Enum.ScreenInsets.None
    else
        if not a1.deviceSafeInsets then
            Enum.ScreenInsets.None
        else
            Enum.ScreenInsets.DeviceSafeInsets
    v1.Drawer = createElement(
        "ScreenGui",
        v2,
        {DrawerContent = React.createElement(Drawer, a1)}
    )

    return createPortal(v1, CoreGui)
end)