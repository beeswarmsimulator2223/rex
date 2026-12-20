-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Hooks.usePortraitOrientationWhileOpen
-- Decompile time: 3.28 ms

local Players = game:GetService("Players")
local Parent_3 = script.Parent.Parent.Parent
local React = require(Parent_3.React)
local Portrait = Enum.ScreenOrientation.Portrait
local Sensor = Enum.ScreenOrientation.Sensor

return function(a1, a2)
    -- Line: 37
    -- upvalues: React (val), Players (val), Portrait (val), Sensor (val)
    -- types: a1: boolean, a2: userdata?
    local v1 = {a1, a2}
    React.useEffect(
        function() -- Line: 38; upvalues: a1 (val), Players (upval), a2 (val), Portrait (upval), Sensor (upval)
            if not a1 then
                return
            end

            local LocalPlayer = Players.LocalPlayer
            local PlayerGui = a2

            if not PlayerGui then
                PlayerGui = if not LocalPlayer then nil else LocalPlayer:FindFirstChildOfClass("PlayerGui")
            end

            if PlayerGui == nil then
                return
            end

            local ScreenOrientation = PlayerGui.ScreenOrientation
            local u16 = nil

            if PlayerGui.CurrentScreenOrientation == Portrait
                and ScreenOrientation ~= Portrait
                and ScreenOrientation ~= Sensor then
                u16 = ScreenOrientation
                ScreenOrientation = Portrait
            end

            local u18 = false
            local u19 = 0
            local u20 = 0
            local u31 = (PlayerGui:GetPropertyChangedSignal("ScreenOrientation")):Connect(function()
                -- Line: 67
                -- upvalues: PlayerGui (val), u18 (ref), Portrait (upval), u16 (ref), ScreenOrientation (ref), u20 (ref)
                -- upvalues: u19 (ref)
                local ScreenOrientation_2 = PlayerGui.ScreenOrientation

                if not u18 and ScreenOrientation_2 ~= Portrait then
                    if ScreenOrientation_2 ~= u16 then
                        ScreenOrientation = ScreenOrientation_2
                        u16 = nil
                    end

                    local v1 = os.clock()

                    if 1 < v1 - u20 then
                        u20 = v1
                        u19 = 0
                    end

                    if u19 >= 3 then
                        u18 = true
                        return
                    end

                    u19 = u19 + 1
                    PlayerGui.ScreenOrientation = Portrait
                end
            end)
            PlayerGui.ScreenOrientation = Portrait

            return function()
                -- Line: 95
                -- upvalues: u31 (val), u18 (ref), PlayerGui (val), Portrait (upval), ScreenOrientation (ref)
                u31:Disconnect()

                if not u18 and PlayerGui.ScreenOrientation == Portrait then
                    PlayerGui.ScreenOrientation = ScreenOrientation
                end
            end
        end,
        v1
    )
end