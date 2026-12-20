-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.SaveCapturesToExternalStorage
-- Decompile time: 4.80 ms

local Parent = script.Parent.Parent
local CaptureService = require(Parent.Services.CaptureService)
local CaptureType = require(Parent.Enums.CaptureType)
local CapturesToastType = require(Parent.Enums.CapturesToastType)
local ToastTriggered = require(Parent.Actions.ToastTriggered)

require(Parent.Types)

local FFlagCapturesVideoBulkManagerStopGap = require(Parent.Flags.FFlagCapturesVideoBulkManagerStopGap)
local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesInExpMomentsToastDownloadButton = require(Parent.Flags.FFlagCapturesInExpMomentsToastDownloadButton)

return function(a1)
    -- Line: 18
    -- upvalues: FFlagCapturesInExpMomentsToastDownloadButton (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: FFlagCapturesVideoBulkManagerStopGap (val), CaptureService (val), FFlagUseRbxstorageInGallery (val)
    -- upvalues: CaptureType (val), ToastTriggered (val), CapturesToastType (val)
    -- types: a1: table
    local u61 = {}

    for i, v in ipairs(a1) do
        if not FFlagCapturesInExpMomentsToastDownloadButton or FFlagEnableCapturesGalleryRetrievalCoreScript then
            if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                if not FFlagUseRbxstorageInGallery then
                    if v.type == CaptureType.Screenshot then
                        table.insert(u61, v.filePath)
                    end
                elseif v.type == CaptureType.Video then
                    table.insert(u61, (CaptureService:PreVideoCaptureShared(v.videoCapture)))
                elseif v.type == CaptureType.Screenshot then
                    table.insert(u61, v.filePath)
                end
            elseif not FFlagCapturesVideoBulkManagerStopGap then
                table.insert(u61, v)
            else
                table.insert(u61, (CaptureService:PreCaptureShared(v)))
            end
        elseif typeof(v) ~= "table" then
            table.insert(u61, v)
        elseif not FFlagEnableCapturesGalleryRetrievalCoreScript then
            if not FFlagUseRbxstorageInGallery then
                if v.type == CaptureType.Screenshot then
                    table.insert(u61, v.filePath)
                end
            elseif v.type == CaptureType.Video then
                table.insert(u61, (CaptureService:PreVideoCaptureShared(v.videoCapture)))
            elseif v.type == CaptureType.Screenshot then
                table.insert(u61, v.filePath)
            end
        elseif not FFlagCapturesVideoBulkManagerStopGap then
            table.insert(u61, v)
        else
            table.insert(u61, (CaptureService:PreCaptureShared(v)))
        end
    end

    return function(a1_2)
        -- Line: 47
        -- upvalues: CaptureService (upval), u61 (val), ToastTriggered (upval), CapturesToastType (upval), a1 (val)
        CaptureService:SaveCapturesToExternalStorageAsync(u61)

        a1_2:dispatch(
            (ToastTriggered(
                CapturesToastType.CaptureSavedToDevice,
                {captureInfo = a1[1]}
            ))
        )
    end
end