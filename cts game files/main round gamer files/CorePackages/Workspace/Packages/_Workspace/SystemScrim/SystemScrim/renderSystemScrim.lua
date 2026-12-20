-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SystemScrim.SystemScrim.renderSystemScrim
-- Decompile time: 2.05 ms

local CoreGui = game:GetService("CoreGui")
local SystemScrim_2 = script:FindFirstAncestor("SystemScrim")
local Parent = SystemScrim_2.Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local SystemScrim = require(SystemScrim_2.SystemScrim)
local SystemScrimSignalStore = require(SystemScrim_2["data-model"].SystemScrimSignalStore)

return function()
    -- Line: 13
    -- upvalues: SystemScrimSignalStore (val), CoreGui (val), React (val), SystemScrim (val), ReactRoblox (val)
    local v1 = SystemScrimSignalStore(false)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = "SystemScrim"
    ScreenGui.DisplayOrder = -2147483648
    ScreenGui.IgnoreGuiInset = true
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.ClipToDeviceSafeArea = false
    ScreenGui.ScreenInsets = Enum.ScreenInsets.None
    ScreenGui.SafeAreaCompatibility = Enum.SafeAreaCompatibility.None
    ScreenGui.Parent = CoreGui
    local v2 = React.createElement(
        SystemScrim,
        {store = v1}
    )
    local v3 = ReactRoblox.createRoot(ScreenGui)

    v3:render(v2)

    return {root = v3, store = v1}
end