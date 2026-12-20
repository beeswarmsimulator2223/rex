-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useLayoutMode
-- Decompile time: 1.31 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local React = require(Parent.React)
local useEventConnection = (require(Parent.ReactUtils)).useEventConnection

local function resolveLayoutMode(a1) -- Line: 20; types: a1: userdata
    if a1.PreferredInput == Enum.PreferredInput.Gamepad then
        return "FlyOut"
    end

    if a1.TouchEnabled and not a1.MouseEnabled then
        return "Tray"
    end

    return "FlyOut"
end

return function(a1)
    -- Line: 30
    -- upvalues: UserInputService (val), React (val), useEventConnection (val)
    -- types: a1: userdata?
    local u2 = a1

    if not u2 then
        u2 = UserInputService
    end

    local v1, u8 = React.useState(function() -- Line: 32; upvalues: u2 (val)
        if u2.PreferredInput == Enum.PreferredInput.Gamepad then
            return "FlyOut"
        end

        if u2.TouchEnabled and not u2.MouseEnabled then
            return "Tray"
        end

        return "FlyOut"
    end)
    local v2 = {u2}
    local v3 = React.useCallback(
        function() -- Line: 38; upvalues: u8 (val), u2 (val)
            u8(if u2.PreferredInput ~= Enum.PreferredInput.Gamepad then if not u2.TouchEnabled then "FlyOut" else if u2.MouseEnabled then "FlyOut" else "Tray" else "FlyOut")
        end,
        v2
    )

    useEventConnection(u2:GetPropertyChangedSignal("PreferredInput"), v3)

    return v1
end