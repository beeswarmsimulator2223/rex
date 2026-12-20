-- Script path: game:GetService("CoreGui").RobloxGui.Modules.EmotesMenu.Utility.MaybeSendEmoteFailureAnalyticsFromPlayer
-- Decompile time: 1.87 ms

local Parent = script.Parent.Parent
local Constants = require(Parent.Constants)

return function(a1, a2) -- Line: 16; upvalues: Constants (val)
    local Character = a1.Character

    if not Character then
        a2(Constants.ErrorTypes.TemporarilyUnavailable)
        return true
    end

    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid") or nil

    if not Humanoid then
        a2(Constants.ErrorTypes.TemporarilyUnavailable)
        return true
    end

    if Humanoid and Humanoid.RigType ~= Enum.HumanoidRigType.R15 then
        a2(Constants.ErrorTypes.SwitchToR15)
        return true
    end

    local Animate = Character and Character:FindFirstChild("Animate") or nil
    local HumanoidDescription = Humanoid and Humanoid:FindFirstChildOfClass("HumanoidDescription") or nil

    if Animate and HumanoidDescription then
        local PlayEmote = Animate and Animate:FindFirstChild("PlayEmote") or nil

        if PlayEmote and PlayEmote:IsA("BindableFunction") then
            return false
        end

        a2(Constants.ErrorTypes.NotSupported)

        return true
    end

    a2(Constants.ErrorTypes.NotSupported)

    return true
end