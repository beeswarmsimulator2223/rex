-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.FacialAnimationStreamingDecisions
-- Decompile time: 1.01 ms

local CorePackages = game:GetService("CorePackages")
local Enums = (require(CorePackages.Workspace.Packages.CallProtocol)).Enums

return {
    isStreamingEligible = function(a1, a2) -- Line: 14
        local v1 = a1:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserAudioEligible)
            or a1:IsEnabled(a2, Enum.AvatarChatServiceFeature.UserVideoEligible)

        if v1 and a1:IsPlaceEnabled() then
            return true
        end

        return false
    end,
    getTrackerErrorPrompt = function(a1, a2) -- Line: 20
        if a1 == Enum.TrackerError.VideoNoPermission then
            return a2.VideoNoPermission
        end

        if a1 == Enum.TrackerError.VideoUnsupported then
            return a2.VideoUnsupported
        end

        if a1 == Enum.TrackerError.UnsupportedDevice then
            return a2.UnsupportedDevice
        end

        return a2.NotAvailable
    end,
    shouldEnableAudioAnimation = function(a1, a2, a3) -- Line: 33; types: a1: boolean, a2: boolean, a3: boolean
        if a3 then
            return a1 and a2
        end

        return a1
    end,
    getInitialVideoEnabled = function(a1) -- Line: 46; upvalues: Enums (val)
        if a1.status ~= Enums.CallStatus.Idle.rawValue()
            and a1.status ~= Enums.CallStatus.Ringing.rawValue() then
            return a1.camEnabled
        end

        return false
    end,
}