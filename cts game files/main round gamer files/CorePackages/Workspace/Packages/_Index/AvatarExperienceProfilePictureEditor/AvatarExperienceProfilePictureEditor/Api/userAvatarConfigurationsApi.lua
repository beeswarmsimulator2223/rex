-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Api.userAvatarConfigurationsApi
-- Decompile time: 2.11 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local Http = require(Parent.Http)
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local u13 = {"ProfileFrame", "ThumbnailCustomizations"}

local function appendSelectionTypeQueryParams(a1, a2) -- Line: 12; types: a1: table
    if typeof(a2) == "string" then
        table.insert(a1, (("selectionTypes=%*"):format(a2)))
        return
    end

    for i, j in a2 do
        table.insert(a1, (("selectionTypes=%*"):format(j)))
    end
end

local function buildUserAvatarConfigurationsUrl(a1, a2)
    -- Line: 23
    -- upvalues: u13 (val), Http (val)
    -- types: a1: string
    local v1 = a2 or u13
    local v2 = {}

    if typeof(v1) ~= "string" then
        for i, j in v1 do
            table.insert(v2, (("selectionTypes=%*"):format(j)))
        end
    else
        table.insert(v2, (("selectionTypes=%*"):format(v1)))
    end

    return (("%*v4/avatar/users/%*?%*"):format(Http.Url.AVATAR_URL, a1, (table.concat(v2, "&"))))
end

return {
    DEFAULT_SELECTION_TYPES = u13,
    buildUserAvatarConfigurationsUrl = buildUserAvatarConfigurationsUrl,
    fetchUserAvatarConfigurations = function(a1, a2, a3)
        -- Line: 30
        -- upvalues: buildUserAvatarConfigurationsUrl (val), Enums (val)
        -- types: a1: function, a2: string
        return a1(buildUserAvatarConfigurationsUrl(a2, a3), Enums.RequestMethods.GET)
    end,
}