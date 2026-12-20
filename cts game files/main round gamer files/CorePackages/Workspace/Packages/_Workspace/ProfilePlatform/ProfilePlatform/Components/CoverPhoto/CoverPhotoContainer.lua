-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CoverPhoto.CoverPhotoContainer
-- Decompile time: 12.56 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Constants = require(Parent.UserLib).Utils.Constants
local Enums = require(ProfilePlatform.Common.Enums)
local useProfileFormFactor = require(ProfilePlatform.Hooks.useProfileFormFactor)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileScrollContext = require(ProfilePlatform.Contexts.ProfileScrollContext.useProfileScrollContext)
local CoverPhoto = require(ProfilePlatform.Components.CoverPhoto.CoverPhoto)

return function(a1)
    -- Line: 22
    -- upvalues: useProfileJsonComponent (val), Enums (val), useProfileFormFactor (val), useProfileScrollContext (val)
    -- upvalues: Constants (val), React (val), CoverPhoto (val)
    -- types: a1: table
    local v1 = useProfileJsonComponent(Enums.Components.CoverPhoto) or {}
    local v2 = useProfileFormFactor()
    local v3 = useProfileScrollContext()
    local v4 = v3.scrollY / 2

    if v1.coverPhotoId == nil then
        return nil
    end

    return React.createElement(
        CoverPhoto,
        {
            layoutOrder = a1.layoutOrder,
            coverPhotoThumbnail = string.format("rbxthumb://type=%s&id=%s&w=%d&h=%d", Constants.RbxthumbTypes.Asset, v1.coverPhotoId, 1440, 456),
            profileFormFactorInfo = v2,
            parallaxOffset = v4,
            peekViewOpenPercent = v3.peekViewOpenPercent,
        }
    )
end