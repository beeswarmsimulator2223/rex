-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppStartup.AppStartup.Components.StartupMessage.StartupMessageContainer
-- Decompile time: 1.18 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script:FindFirstAncestor("AppStartup").Parent
local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local useStartupMessageProps = require(script.Parent.useStartupMessageProps)
local StartupMessage = require(script.Parent.StartupMessage)

return React.memo(function()
    -- Line: 9
    -- upvalues: useStartupMessageProps (val), ReactRoblox (val), React (val), StartupMessage (val), CoreGui (val)
    local v1 = useStartupMessageProps()
    local createPortal = ReactRoblox.createPortal
    local v2 = {}
    local createElement = React.createElement
    local v3 = {
        Enabled = true,
        IgnoreGuiInset = true,
        AutoLocalize = false,
        DisplayOrder = 100,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }
    local v4 = {}
    local displayStartupMessage = v1.displayStartupMessage
        and React.createElement(StartupMessage, v1)
    v4.StartupMessage = displayStartupMessage
    v2[1] = createElement("ScreenGui", v3, v4)

    return createPortal(v2, CoreGui)
end)