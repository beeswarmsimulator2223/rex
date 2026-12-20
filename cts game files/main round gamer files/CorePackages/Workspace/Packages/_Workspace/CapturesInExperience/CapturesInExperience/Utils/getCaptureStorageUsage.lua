-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getCaptureStorageUsage
-- Decompile time: 2.65 ms

local CaptureService = game:GetService("CaptureService")
local Parent = script.Parent.Parent
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)

function formatBytes(a1) -- Line: 12; types: a1: number
    local v1 = {"Bytes", "KB", "MB", "GB", "TB"}
    local v2 = math.floor((math.log(a1)) / 6.931471805599453)
    local v3 = a1 / math.pow(1024, v2)
    local v4 = "%.2f%s"

    if v2 <= 2 then
        v3 = math.round(v3)
        v4 = "%d%s"
    end

    if not v1[v2 + 1] then
        return ""
    end

    return string.format(v4, v3, v1[v2 + 1])
end

return function(a1)
    -- Line: 31
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), FFlagUseRbxstorageInGallery (val)
    -- upvalues: CaptureType (val), CaptureService (val)
    -- types: a1: table
    local err

    if #a1 == 0 then
        return
    end

    local u2 = {}

    if not FFlagEnableCapturesGalleryRetrievalCoreScript then
        for i, v in ipairs(a1) do
            if not FFlagUseRbxstorageInGallery or v.type ~= CaptureType.Video then
                table.insert(u2, v.filePath)
            end
        end
    end

    _, err = pcall(function() -- Line: 47; upvalues: CaptureService (upval), u2 (val)
        return CaptureService:GetCaptureStorageSizeAsync(u2)
    end)

    return formatBytes(err)
end