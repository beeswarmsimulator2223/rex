-- Script path: game:GetService("CoreGui").RobloxGui.Modules.SelfieView.Utils.getSelfieViewAvailability
-- Decompile time: 0.60 ms

require(script.Parent.FaceChatUtils)
return function(a1) -- Line: 19; types: a1: table
    if not a1.ignoreCoreGui and not a1.coreGuiEnabled then
        return "unavailable"
    end

    if a1.isUnsupportedInCloudPlay then
        return "available"
    end

    local permissions = a1.permissions

    if not permissions then
        return "unavailable"
    end

    local placeCamEnabled = permissions.placeCamEnabled or permissions.placeMicEnabled
    local userCamEligible = permissions.userCamEligible or permissions.userMicEligible

    if placeCamEnabled and userCamEligible then
        return "available"
    end

    return "unavailable"
end