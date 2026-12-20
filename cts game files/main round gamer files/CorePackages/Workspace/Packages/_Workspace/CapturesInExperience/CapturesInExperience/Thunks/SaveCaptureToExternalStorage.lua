-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.SaveCaptureToExternalStorage
-- Decompile time: 3.81 ms

local Parent = script.Parent.Parent
local CaptureService = require(Parent.Services.CaptureService)
local CaptureType = require(Parent.Enums.CaptureType)
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local ToastTriggered = require(Parent.Actions.ToastTriggered)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1)
    -- Line: 15
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureService (val)
    -- upvalues: FFlagUseRbxstorageInGallery (val), CaptureType (val), ToastTriggered (val), CapturesToastType (val)
    return function(a1_2)
        -- Line: 16
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureService (upval), a1 (val)
        -- upvalues: FFlagUseRbxstorageInGallery (upval), CaptureType (upval), ToastTriggered (upval)
        -- upvalues: CapturesToastType (upval)
        if FFlagEnableCapturesGalleryRetrievalCoreScript then
            CaptureService:SaveCapturesToExternalStorageAsync({a1})
        elseif not FFlagUseRbxstorageInGallery or a1.type ~= CaptureType.Video then
            CaptureService:SaveCaptureToExternalStorage(a1.filePath)
        else
            CaptureService:SaveVideoCaptureToExternalStorage(a1.videoCapture)
        end

        a1_2:dispatch(
            (ToastTriggered(
                CapturesToastType.CaptureSavedToDevice,
                {captureInfo = a1}
            ))
        )
    end
end