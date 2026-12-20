-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.DeleteCapture
-- Decompile time: 1.52 ms

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local RetrieveCaptures = require(Parent.Thunks.RetrieveCaptures)
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagCapturesVideoDeleteAsync = require(Parent.Flags.FFlagCapturesVideoDeleteAsync)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1)
    -- Line: 15
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureService (val)
    -- upvalues: FFlagUseRbxstorageInGallery (val), CaptureType (val), FFlagCapturesVideoDeleteAsync (val)
    -- upvalues: RetrieveCaptures (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), a1 (val), CaptureService (upval)
        -- upvalues: FFlagUseRbxstorageInGallery (upval), CaptureType (upval), FFlagCapturesVideoDeleteAsync (upval)
        -- upvalues: RetrieveCaptures (upval)
        if FFlagEnableCapturesGalleryRetrievalCoreScript then
            CaptureService:DeleteCapturesAsync({a1})
        elseif not FFlagUseRbxstorageInGallery or a1.type ~= CaptureType.Video then
            CaptureService:DeleteCapture(a1.filePath)
        elseif not FFlagCapturesVideoDeleteAsync then
            CaptureService:DeleteVideoCapture(a1.videoCapture)
        else
            CaptureService:DeleteVideoCaptureAsync(a1.videoCapture)
        end

        a1_2:dispatch((RetrieveCaptures()))
    end
end