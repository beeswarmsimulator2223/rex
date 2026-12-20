-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useEditProfileImageNavigation
-- Decompile time: 2.06 ms

local AvatarExperienceProfilePictureEditor = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor")
local Parent = AvatarExperienceProfilePictureEditor.Parent
local React = require(Parent.React)
local FFlagEditProfileFramesEnabled = require(Parent.SharedFlags).FFlagEditProfileFramesEnabled
local Enums = require(AvatarExperienceProfilePictureEditor.Common.Enums)
local editProfileImageHelpers = require(AvatarExperienceProfilePictureEditor.Utils.editProfileImageHelpers)

return function(a1)
    -- Line: 27
    -- upvalues: React (val), editProfileImageHelpers (val), FFlagEditProfileFramesEnabled (val), Enums (val)
    -- types: a1: table
    local v1, u8 = React.useState((editProfileImageHelpers.getInitialActiveView(a1.mode)))
    local v2 = editProfileImageHelpers.hasOnTitleBack(v1, a1.mode)
    local v3 = FFlagEditProfileFramesEnabled

    if v3 then
        v3 = false

        if v1 == "frames" then
            v3 = a1.mode == Enums.EditProfileImageMode.FramesOnly
        end
    end

    local v4 = React.useCallback(
        function() -- Line: 35; upvalues: u8 (val)
            u8("emotes")
        end,
        {}
    )
    local v5 = React.useCallback(
        function() -- Line: 38; upvalues: u8 (val)
            u8("frames")
        end,
        {}
    )
    local v6 = React.useCallback(
        function() -- Line: 41; upvalues: u8 (val)
            u8("combined")
        end,
        {}
    )

    return {
        activeView = v1,
        isFramesOnlyEntry = v3,
        titleBackAvailable = v2,
        onExpandEmotes = v4,
        onExpandFrames = v5,
        onReturnToCombined = v6,
        onTitleBack = if not v2 then nil else v6,
    }
end