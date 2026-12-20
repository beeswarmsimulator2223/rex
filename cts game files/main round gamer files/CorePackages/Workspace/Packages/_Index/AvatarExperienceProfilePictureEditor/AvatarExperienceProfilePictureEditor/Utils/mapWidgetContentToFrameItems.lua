-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.mapWidgetContentToFrameItems
-- Decompile time: 2.52 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local UserLib = require(Parent.UserLib)

require(AvatarExperienceProfilePictureEditor.Api.profileFramesWidgetsApi)

local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants = UserLib.Utils.Constants

local function buildHydratedAssetLookup(a1) -- Line: 35
    local id
    local v1 = {}

    if a1 == nil then
        return v1
    end

    local hydratedContent = a1.hydratedContent

    if hydratedContent == nil then
        return v1
    end

    for i, j in hydratedContent do
        if j.type == "Asset" then
            id = j.id
            v1[tostring(id)] = j
        end
    end

    return v1
end

return {
    FRAME_PICKER_THUMB_SIZE = 150,
    FRAME_PREVIEW_THUMB_SIZE = 420,
    getProfileFramePickerImage = function(a1) -- Line: 27; upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val); types: a1: string
        return getRbxthumbWithTypeSizeAndOptions(a1, Constants.RbxthumbTypes.Asset, 150)
    end,
    getProfileFramePreviewImage = function(a1) -- Line: 31; upvalues: getRbxthumbWithTypeSizeAndOptions (val), Constants (val); types: a1: string
        return getRbxthumbWithTypeSizeAndOptions(a1, Constants.RbxthumbTypes.Asset, 420)
    end,
    mapWidgetContentToFrameItems = function(a1, a2)
        -- Line: 55
        -- upvalues: buildHydratedAssetLookup (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val)
        -- types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = buildHydratedAssetLookup(a2)
        local v5 = nil
        local v6 = nil

        for i, j in a1, v5, v6 do
            if j.type == "Asset" then
                v2 = tostring(j.id)
                v1 = v4[v2]

                table.insert(
                    v3,
                    {
                        id = v2,
                        label = if not v1 then nil else if not v1.name then nil else v1.name,
                        image = getRbxthumbWithTypeSizeAndOptions(v2, Constants.RbxthumbTypes.Asset, 150),
                        previewImage = getRbxthumbWithTypeSizeAndOptions(v2, Constants.RbxthumbTypes.Asset, 420),
                    }
                )
            end
        end

        return v3
    end,
}