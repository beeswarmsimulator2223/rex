-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.makeMomentMetadata
-- Decompile time: 0.89 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent

require(Parent.MomentsTypes)

local Constants = require(MomentsCreation.Constants)

return function(a1, a2, a3, a4, a5)
    -- Line: 27
    -- upvalues: Constants (val)
    -- types: a2: string?, a4: number?, a5: boolean?
    return {
        assetTotalDuration = if a1.CaptureType ~= Enum.CaptureType.Screenshot then
            if a4 == nil then a1.TimeLength else if not (a4 > 0) then a1.TimeLength else a4
        else
            Constants.ScreenshotMusicDuration,
        captureType = a1.CaptureType,
        description = a2,
        universeId = a1.SourceUniverseId,
        placeId = a1.SourcePlaceId,
        edits = a3,
        commentsEnabled = a5,
    }
end