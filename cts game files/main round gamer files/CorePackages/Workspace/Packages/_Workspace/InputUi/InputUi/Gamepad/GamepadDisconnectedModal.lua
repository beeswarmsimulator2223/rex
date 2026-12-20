-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.Gamepad.GamepadDisconnectedModal
-- Decompile time: 3.58 ms

local Parent = (script:FindFirstAncestor("InputUi")).Parent
local React = require(Parent.React)
local Players = game:GetService("Players")
local u14 = nil

pcall(function() -- Line: 6; upvalues: u14 (ref)
    u14 = game:GetService("ThirdPartyUserService")
end)

local GamepadDisconnectedModalView = require(script.Parent.GamepadDisconnectedModalView)

local function getPlatformOrRobloxUsername() -- Line: 11; upvalues: u14 (ref), Players (val)
    local v1 = ""

    if u14 then
        v1 = u14:GetUserPlatformName()
    end

    if v1 == "" or v1 == nil then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            v1 = LocalPlayer.DisplayName or LocalPlayer.Name
        end
    end

    return v1 or ""
end

return function(a1) -- Line: 25; upvalues: u14 (ref), Players (val), React (val), GamepadDisconnectedModalView (val)
    local v1 = ""

    if u14 then
        v1 = u14:GetUserPlatformName()
    end

    if v1 == "" or v1 == nil then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer then
            v1 = LocalPlayer.DisplayName or LocalPlayer.Name
        end
    end

    return React.createElement(
        GamepadDisconnectedModalView,
        {username = v1 or ""}
    )
end