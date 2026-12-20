-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.TvRemoteUtils
-- Decompile time: 9.26 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local UserInputService = require(Parent.MockableProxyServices).UserInputService
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local ButtonCenter = if not game:GetEngineFeature("EnableMicroGamepadKeycodes") then
    Enum.KeyCode.Return
else
    Enum.KeyCode.ButtonCenter

return {
    isTvRemoteDevice = function()
        -- Line: 15
        -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (val), UserInputService (val), ButtonCenter (val)
        local v1 = FFlagLuaSupportMicroGamepadPreferredInput
            and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad

        if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad and not v1 then
            return false
        end

        for i, j in UserInputService:GetConnectedGamepads() do
            if UserInputService:GamepadSupports(j, ButtonCenter) then
                return true
            end
        end

        return false
    end,
    isRealGamepadConnected = function() -- Line: 30; upvalues: UserInputService (val), ButtonCenter (val)
        for i, j in UserInputService:GetConnectedGamepads() do
            if not UserInputService:GamepadSupports(j, ButtonCenter) then
                return true
            end
        end

        return false
    end,
}