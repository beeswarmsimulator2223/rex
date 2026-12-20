-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.getCaptureMetadata
-- Decompile time: 3.03 ms

local Parent = script.Parent.Parent
local CaptureType = require(Parent.Enums.CaptureType)

require(Parent.Types)

local FFlagUseRbxstorageInGallery = require(Parent.Flags.FFlagUseRbxstorageInGallery)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local u23 = game:DefineFastFlag("DontAssertOnUserIDInCaptureMetadata", false)

return function(a1)
    -- Line: 11
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), FFlagUseRbxstorageInGallery (val)
    -- upvalues: CaptureType (val), u23 (val)
    if FFlagEnableCapturesGalleryRetrievalCoreScript and a1.CaptureTime ~= nil then
        return {
            userId = 0,
            placeId = a1.SourcePlaceId,
            unixTimestamp = a1.CaptureTime.UnixTimestampMillis,
        }
    end

    if FFlagUseRbxstorageInGallery and a1.type == CaptureType.Video then
        local v1 = tonumber(a1.userId)

        if not u23 then
            assert(v1 ~= nil, "userId should not be nil")
        end

        return {userId = v1 or 0, placeId = a1.placeId, unixTimestamp = a1.creationTimestamp}
    end

    if FFlagUseRbxstorageInGallery and a1.type ~= CaptureType.Screenshot then
        return nil
    end

    local v2, v3, v4 = string.match(a1.filePath, "(%d+)_(%d+)_(%d+)%.?%w*$")

    if v2 ~= nil and v3 ~= nil and v4 ~= nil then
        local v5 = tonumber(v2)
        local v6 = tonumber(v3)
        local v7 = tonumber(v4)

        if not u23 then
            assert(v5 ~= nil, "userId should not be nil")
        end

        assert(v6 ~= nil, "placeId should not be nil")
        assert(v7 ~= nil, "unixTimestamp should not be nil")

        return {userId = v5 or 0, placeId = v6, unixTimestamp = v7}
    end

    return nil
end