-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.RoactUtils.RoactUtils.Hooks.useIsTvRemoteDevice
-- Decompile time: 8.93 ms

local Parent = script:FindFirstAncestor("RoactUtils").Parent
local UserInputService = require(Parent.MockableProxyServices).UserInputService
local React = require(Parent.React)
local u18 = game:DefineFastFlag("FixIsTvRemoteDeviceOnDisconnect", false)
local FFlagLuaSupportMicroGamepadPreferredInput = require(Parent.SharedFlags).FFlagLuaSupportMicroGamepadPreferredInput
local ButtonCenter = if not game:GetEngineFeature("EnableMicroGamepadKeycodes") then
    Enum.KeyCode.Return
else
    Enum.KeyCode.ButtonCenter

return function()
    -- Line: 30
    -- upvalues: React (val), FFlagLuaSupportMicroGamepadPreferredInput (val), UserInputService (val)
    -- upvalues: ButtonCenter (val), u18 (val)
    local u4 = React.useCallback(
        function()
            -- Line: 31
            -- upvalues: FFlagLuaSupportMicroGamepadPreferredInput (upval), UserInputService (upval)
            -- upvalues: ButtonCenter (upval)
            local v1 = FFlagLuaSupportMicroGamepadPreferredInput
                and UserInputService.PreferredInput == Enum.PreferredInput.MicroGamepad

            if UserInputService.PreferredInput ~= Enum.PreferredInput.Gamepad and not v1 then
                return false
            end

            for i, v in ipairs(UserInputService:GetConnectedGamepads()) do
                if UserInputService:GamepadSupports(v, ButtonCenter) then
                    return true
                end
            end

            return false
        end,
        {}
    )
    local v1, u9 = React.useState(function() -- Line: 47; upvalues: u4 (val)
        return u4()
    end)
    local v2 = {u4}

    React.useEffect(
        function() -- Line: 51; upvalues: UserInputService (upval), u9 (val), u4 (val), u18 (upval)
            local u5 = UserInputService.GamepadConnected:Connect(function()
                -- Line: 52
                -- upvalues: u9 (upval), u4 (upval)
                u9(u4())
            end)
            local u14 = nil

            if u18 then
                u14 = UserInputService.GamepadDisconnected:Connect(function()
                    -- Line: 58
                    -- upvalues: u9 (upval), u4 (upval)
                    u9(u4())
                end)
            end

            local u23 = (UserInputService:GetPropertyChangedSignal("PreferredInput")):Connect(function()
                -- Line: 63
                -- upvalues: u9 (upval), u4 (upval)
                u9(u4())
            end)
            u9(u4())

            return function() -- Line: 69; upvalues: u5 (val), u18 (upval), u14 (ref), u23 (val)
                u5:Disconnect()

                if u18 then
                    u14:Disconnect()
                end

                u23:Disconnect()
            end
        end,
        v2
    )

    return v1
end