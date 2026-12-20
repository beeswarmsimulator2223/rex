-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Thunks.DeleteCaptures
-- Decompile time: 2.44 ms

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local CaptureType = require(Parent.Enums.CaptureType)
local RetrieveCaptures = require(Parent.Thunks.RetrieveCaptures)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

return function(a1)
    -- Line: 14
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), FFlagUseRbxstorageInGallery (val)
    -- upvalues: CaptureType (val), CaptureService (val), RetrieveCaptures (val)
    -- types: a1: table
    local u34 = {}

    for i, v in ipairs(a1) do
        if FFlagEnableCapturesGalleryRetrievalCoreScript then
            table.insert(u34, v)
        elseif not FFlagUseRbxstorageInGallery then
            if v.type == CaptureType.Screenshot then
                table.insert(u34, v.filePath)
            end
        elseif v.type == CaptureType.Video then
            table.insert(u34, v.videoCapture)
        elseif v.type == CaptureType.Screenshot then
            table.insert(u34, v.filePath)
        end
    end

    return function(a1) -- Line: 26; upvalues: CaptureService (upval), u34 (val), RetrieveCaptures (upval)
        CaptureService:DeleteCapturesAsync(u34)
        a1:dispatch((RetrieveCaptures()))
    end
end