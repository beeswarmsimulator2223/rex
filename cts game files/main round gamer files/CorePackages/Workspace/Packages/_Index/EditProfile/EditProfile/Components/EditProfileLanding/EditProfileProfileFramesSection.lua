-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Components.EditProfileLanding.EditProfileProfileFramesSection
-- Decompile time: 4.35 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local BadgeShape = Foundation.Enums.BadgeShape
local BadgeVariant = Foundation.Enums.BadgeVariant
local Badge = Foundation.Badge
local List = Foundation.List
local View = Foundation.View
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local AvatarExperienceProfilePictureEditor = require(Parent.AvatarExperienceProfilePictureEditor)
local ProfileFramePreviewThumbnail = AvatarExperienceProfilePictureEditor.ProfileFramePreviewThumbnail
local useUserAvatarConfigurations = AvatarExperienceProfilePictureEditor.useUserAvatarConfigurations
local useProfileFramesNewLabel = require(EditProfile.Hooks.useProfileFramesNewLabel)
local TextKeys = require(EditProfile.Common.TextKeys)
local FFlagProfileFramesNewLabelEnabled = require(EditProfile.Flags.FFlagProfileFramesNewLabelEnabled)
local u41 = {isContained = true, hasDivider = {hasDivider = true, isInset = false}}

return function(a1)
    -- Line: 36
    -- upvalues: useLocalization (val), TextKeys (val), useUserAvatarConfigurations (val)
    -- upvalues: useProfileFramesNewLabel (val), FFlagProfileFramesNewLabelEnabled (val), React (val), List (val)
    -- upvalues: u41 (val), View (val), Badge (val), BadgeVariant (val), BadgeShape (val)
    -- upvalues: ProfileFramePreviewThumbnail (val)
    -- types: a1: table
    local v1, v2
    local v3 = useLocalization({ProfileFrameLabel = TextKeys.ProfileFrame, NewLabel = TextKeys.New})
    _, v1, v2 = useUserAvatarConfigurations(a1.userId)
    local v4, u15 = useProfileFramesNewLabel()

    local function v5() -- Line: 45; upvalues: FFlagProfileFramesNewLabelEnabled (upval), u15 (val), a1 (val)
        if FFlagProfileFramesNewLabelEnabled then
            u15()
        end

        a1.onActivated()
    end

    local createElement = React.createElement
    local Root = List.Root
    local v6 = {
        testId = "ProfileFramesList",
        LayoutOrder = a1.layoutOrder,
        isContained = u41.isContained,
        hasDivider = u41.hasDivider,
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local Item = List.Item
    local v8 = {testId = "ProfileFramesRow", LayoutOrder = 1, title = v3.ProfileFrameLabel}
    local createElement_3 = React.createElement
    local v9 = {
        NewLabel = if not FFlagProfileFramesNewLabelEnabled or not v4 then
            nil
        else
            React.createElement(
                Badge,
                {
                    text = v3.NewLabel,
                    variant = BadgeVariant.Contrast,
                    shape = BadgeShape.Box,
                }
            ),
    }
    v9.ProfileFramePreview = if not FFlagProfileFramesNewLabelEnabled or not v4 then
        React.createElement(
            ProfileFramePreviewThumbnail,
            {frameAssetId = v1, isLoading = v2 == true}
        )
    else
        nil
    v8.trailing = createElement_3(
        View,
        {tag = "row align-y-center gap-small auto-xy"},
        v9
    )
    v8.onActivated = if not v2 then {onActivated = v5} else nil
    v7.ProfileFramesRow = createElement_2(Item, v8)

    return createElement(Root, v6, v7)
end