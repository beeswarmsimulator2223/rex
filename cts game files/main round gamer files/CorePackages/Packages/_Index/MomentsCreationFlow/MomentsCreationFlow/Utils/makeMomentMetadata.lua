-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Utils.makeMomentMetadata
-- Decompile time: 1.31 ms

local Parent = (script:FindFirstAncestor("MomentsCreationFlow")).Parent
local MomentsCommon = require(Parent.MomentsCommon)

return function(a1, a2, a3) -- Line: 9; upvalues: MomentsCommon (val); types: a1: userdata, a2: string?
    local v1 = {}
    local ScreenshotMusicDuration = if a1.CaptureType ~= Enum.CaptureType.Screenshot then
        a1.TimeLength
    else
        MomentsCommon.Constants.ScreenshotMusicDuration
    v1.assetTotalDuration = ScreenshotMusicDuration
    v1.captureType = a1.CaptureType
    v1.description = a2
    v1.universeId = a1.SourceUniverseId
    v1.placeId = a1.SourcePlaceId
    v1.edits = a3

    return v1
end