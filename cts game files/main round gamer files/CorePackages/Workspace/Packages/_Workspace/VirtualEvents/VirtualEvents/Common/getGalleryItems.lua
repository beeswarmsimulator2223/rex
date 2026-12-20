-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getGalleryItems
-- Decompile time: 7.30 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

local constants = require(VirtualEvents.constants)
require(VirtualEvents.Parent.AppBlox)

local FFlagLuaAppLimitEventThumbnailToOne = require(VirtualEvents.Flags.FFlagLuaAppLimitEventThumbnailToOne)

return function(a1)
    -- Line: 21
    -- upvalues: FFlagLuaAppLimitEventThumbnailToOne (val), constants (val)
    -- types: a1: table?
    local v1 = {}

    if a1 then
        for i, j in a1 do
            if j.assetType == "Image" and j.imageId then
                table.insert(
                    v1,
                    {isYouTubeVideo = false, imageId = ("rbxassetid://%s"):format(j.imageId)}
                )
            end
        end
    end

    if not (#v1 > 0) then
        return {{isYouTubeVideo = false, imageId = constants.DEFAULT_EVENT_THUMBNAIL}}
    end

    if FFlagLuaAppLimitEventThumbnailToOne then
        return {v1[1]}
    end

    return v1
end