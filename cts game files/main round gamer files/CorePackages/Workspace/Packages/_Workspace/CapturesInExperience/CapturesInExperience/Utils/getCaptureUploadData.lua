-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getCaptureUploadData
-- Decompile time: 1.31 ms

local Parent = script.Parent.Parent
local CaptureService = game:GetService("CaptureService")
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)

return function(a1) -- Line: 9; upvalues: FFlagUseRbxstorageInGallery (val), CaptureType (val), CaptureService (val)
    if FFlagUseRbxstorageInGallery and a1.type == CaptureType.Video then
        return nil
    end

    local success, err = pcall(function() -- Line: 14; upvalues: CaptureService (upval), a1 (val)
        return CaptureService:GetCaptureUploadDataAsync(a1.filePath)
    end)

    if not success then
        return nil
    end

    return err
end