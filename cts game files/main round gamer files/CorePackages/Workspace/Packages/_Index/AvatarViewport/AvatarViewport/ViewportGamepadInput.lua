-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarViewport.AvatarViewport.ViewportGamepadInput
-- Decompile time: 3.59 ms

local AvatarViewport = script:FindFirstAncestor("AvatarViewport")
local Constants = require(AvatarViewport.Constants)
local GetFIntAvatarViewportGamepadYawDegreesPerSecond = require(AvatarViewport.Flags.GetFIntAvatarViewportGamepadYawDegreesPerSecond)
local GetFIntAvatarViewportGamepadZoomGestureSpeedPerSecond = require(AvatarViewport.Flags.GetFIntAvatarViewportGamepadZoomGestureSpeedPerSecond)

return {
    getThumbstickAxis = function(a1, a2) -- Line: 9; types: a1: userdata, a2: number
        if a1.Magnitude < a2 then
            return 0
        end

        local v1 = math.abs((math.cos((math.atan2(a1.Y, a1.X)))) * a2)

        return (math.max(math.abs(a1.X) - v1, 0)) / (1 - v1)
            * math.sign(a1.X)
    end,
    getThumbstickAxisY = function(a1, a2) -- Line: 23; types: a1: userdata, a2: number
        if a1.Magnitude < a2 then
            return 0
        end

        local v1 = math.abs((math.sin((math.atan2(a1.Y, a1.X)))) * a2)

        return (math.max(math.abs(a1.Y) - v1, 0)) / (1 - v1)
            * math.sign(a1.Y)
    end,
    computeYawDeltaDegrees = function(a1, a2, a3, a4) -- Line: 36; types: a1: userdata, a2: number, a3: number, a4: number
        local v1

        if not (a1.Magnitude < a4) then
            local v2 = math.abs((math.cos((math.atan2(a1.Y, a1.X)))) * a4)
            v1 = (math.max(math.abs(a1.X) - v2, 0)) / (1 - v2)
                * math.sign(a1.X)
        else
            v1 = 0
        end

        if v1 == 0 then
            return 0
        end

        return -v1 * a3 * a2
    end,
    computeZoomGestureDelta = function(a1, a2, a3, a4, a5) -- Line: 55; types: a1: userdata, a2: number, a3: number, a4: number, a5: number
        local v1

        if not (a1.Magnitude < a4) then
            local v2 = math.abs((math.sin((math.atan2(a1.Y, a1.X)))) * a4)
            v1 = (math.max(math.abs(a1.Y) - v2, 0)) / (1 - v2)
                * math.sign(a1.Y)
        else
            v1 = 0
        end

        if math.abs(v1) < a5 then
            return 0
        end

        return v1 * a3 * a2
    end,
    isRotating = function(a1, a2) -- Line: 51; types: a1: userdata, a2: number
        local v1

        if not (a1.Magnitude < a2) then
            local v2 = math.abs((math.cos((math.atan2(a1.Y, a1.X)))) * a2)
            v1 = (math.max(math.abs(a1.X) - v2, 0)) / (1 - v2)
                * math.sign(a1.X)
        else
            v1 = 0
        end

        return v1 ~= 0
    end,
    defaultDeadzone = Constants.GamepadThumbstickDeadzone,
    getDefaultYawSpeedDegPerSecond = GetFIntAvatarViewportGamepadYawDegreesPerSecond,
    getDefaultZoomGestureSpeedPerSecond = GetFIntAvatarViewportGamepadZoomGestureSpeedPerSecond,
    defaultZoomAxisThreshold = Constants.GamepadZoomAxisThreshold,
}