-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.isPlayableVideoMoment
-- Decompile time: 0.98 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
require(Parent.DataHydration.MomentsStoreTypes)

return function(a1) -- Line: 11
    if a1.metadata.isMomentScene == true then
        return false
    end

    return a1.metadata.captureType == Enum.CaptureType.Video
end